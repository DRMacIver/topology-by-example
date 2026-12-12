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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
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
Generated witness proof shard 11 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp2 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp6 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp7 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp8 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp9 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp17 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp24 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp29 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp31 := (TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp34 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp35 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp37 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp39 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp40 := (ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp41 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp45 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp46 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp50 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp52 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp54 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp55 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp58 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp64 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp67 := (ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp68 := (ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp69 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (ℝ × ℝ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp34) :=
  propLogic15 _ _ _ Shared01.fact477 Shared01.fact784 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp34)) :=
  propLogic6 _ _ _ Shared01.fact790 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic6 _ _ _ Shared01.fact776 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp34)) :=
  propLogic6 _ _ _ Shared01.fact791 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp34) :=
  propLogic15 _ _ _ Shared01.fact463 Shared01.fact773 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic6 _ _ _ Shared01.fact792 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic6 _ _ _ Shared01.fact782 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic15 _ _ _ Shared01.fact458 Shared01.fact771 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : LocallyCompactSpace (sp34) :=
  propLogic15 _ _ _ Shared01.fact469 Shared01.fact777 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic6 _ _ _ Shared01.fact766 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp34)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : ¬(Countable (sp34)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp34)) :=
  propLogic6 _ _ _ Shared01.fact775 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp34)) :=
  propLogic6 _ _ _ Shared01.fact781 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp34)) :=
  propLogic6 _ _ _ Shared01.fact764 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp34) :=
  propLogic15 _ _ _ Shared01.fact479 Shared01.fact785 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1058 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact25 : ¬(T1Space (sp63)) :=
  propLogic5 _ _ _ Shared00.fact243 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic5 _ _ _ Shared00.fact237 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact27 : ¬(T2Space (sp63)) :=
  propLogic5 _ _ _ Shared00.fact244 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact28 : TopologyByExample.DSpace (sp63) :=
  propLogic14 _ _ _ Shared01.fact463 Shared02.fact67 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1055 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1056 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact31 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic10 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1017 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1016 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1028 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact36 : ¬(CompactSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact37 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1029 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact38 : ¬(PrespectralSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1030 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact39 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic14 _ _ _ Shared01.fact454 Shared02.fact49 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1044 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic5 _ _ _ Shared00.fact246 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact42 : ¬(Finite (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1040 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact43 : ¬(Countable (sp63)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact44 : ¬(FirstCountableTopology (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1011 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact45 : ¬(SecondCountableTopology (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1015 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact46 : ¬(BaireSpace (sp63)) :=
  propLogic5 _ _ _ Shared03.fact1019 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact47 : T0Space (sp63) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact1060 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic7 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition49 : Nonempty ℝ := by
  have h102 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nonempty (ℝ × ℝ) := by
  have h103 : Nonempty ℝ := condition49
  let : Nonempty ℝ := h103
  have h104 : Nonempty ℝ := condition49
  let : Nonempty ℝ := h104
  have h101 : Nonempty (ℝ × ℝ) := inferInstance
  exact h101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition51 : Nonempty (sp63) := by
  have h105 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h105
  have h100 : Nonempty (sp63) := inferInstance
  exact h100
private theorem fact52 : ¬(T1Space (sp38)) :=
  have _h106 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact53 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h109 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact54 : ¬(T2Space (sp38)) :=
  have _h112 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact55 : TopologyByExample.DSpace (sp38) :=
  propLogic16 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic7 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact57 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic7 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact58 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic7 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact59 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic7 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic7 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic7 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact62 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic7 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact63 : CompactSpace (sp38) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact64 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic7 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact65 : ¬(PrespectralSpace (sp38)) :=
  propLogic7 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact66 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic16 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact67 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic7 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h141 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact69 : ¬(Finite (sp38)) :=
  propLogic7 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact70 : ¬(Countable (sp38)) :=
  propLogic7 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact71 : ¬(FirstCountableTopology (sp38)) :=
  propLogic7 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact72 : ¬(SecondCountableTopology (sp38)) :=
  propLogic7 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact73 : ¬(BaireSpace (sp38)) :=
  propLogic7 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact74 : T0Space (sp38) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact75 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic6 _ _ _ Shared00.fact822 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact76 : ¬(T1Space (sp40)) :=
  propLogic6 _ _ _ Shared00.fact824 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic6 _ _ _ Shared00.fact816 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(T2Space (sp40)) :=
  propLogic6 _ _ _ Shared00.fact825 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic6 _ _ _ Shared00.fact813 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic6 _ _ _ Shared00.fact826 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic6 _ _ _ Shared00.fact821 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact83 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact84 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic15 _ _ _ Shared01.fact458 Shared00.fact811 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact87 : ¬(CompactSpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact88 : LocallyCompactSpace (sp40) :=
  propLogic15 _ _ _ Shared01.fact469 Shared00.fact817 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : ¬(PrespectralSpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact90 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic15 _ _ _ Shared01.fact454 Shared00.fact808 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact91 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact93 : ¬(Finite (sp40)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact94 : ¬(Countable (sp40)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : ¬(FirstCountableTopology (sp40)) :=
  propLogic6 _ _ _ Shared00.fact815 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : ¬(SecondCountableTopology (sp40)) :=
  propLogic6 _ _ _ Shared00.fact820 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact97 : ¬(BaireSpace (sp40)) :=
  propLogic6 _ _ _ Shared00.fact805 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : T0Space (sp40) :=
  propLogic15 _ _ _ Shared01.fact479 Shared00.fact823 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact99 : TopologyByExample.TDSpace (sp54) :=
  propLogic15 _ _ _ Shared01.fact477 Shared01.fact670 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : ¬(T1Space (sp54)) :=
  propLogic6 _ _ _ Shared01.fact674 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic6 _ _ _ Shared01.fact661 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(T2Space (sp54)) :=
  propLogic6 _ _ _ Shared01.fact676 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic6 _ _ _ Shared01.fact655 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic6 _ _ _ Shared01.fact677 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic6 _ _ _ Shared01.fact667 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic15 _ _ _ Shared01.fact458 Shared01.fact649 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(CompactSpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : LocallyCompactSpace (sp54) :=
  propLogic15 _ _ _ Shared01.fact469 Shared01.fact662 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(PrespectralSpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic15 _ _ _ Shared01.fact454 Shared01.fact637 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(Finite (sp54)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(Countable (sp54)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(FirstCountableTopology (sp54)) :=
  propLogic6 _ _ _ Shared01.fact659 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(SecondCountableTopology (sp54)) :=
  propLogic6 _ _ _ Shared01.fact666 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(BaireSpace (sp54)) :=
  propLogic6 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : T0Space (sp54) :=
  propLogic15 _ _ _ Shared01.fact479 Shared01.fact672 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic6 _ _ _ Shared00.fact749 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact124 : ¬(T1Space (sp53)) :=
  propLogic6 _ _ _ Shared00.fact753 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic6 _ _ _ Shared00.fact740 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact126 : ¬(T2Space (sp53)) :=
  propLogic6 _ _ _ Shared00.fact755 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact127 : TopologyByExample.DSpace (sp53) :=
  propLogic15 _ _ _ Shared01.fact463 Shared00.fact732 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic6 _ _ _ Shared00.fact756 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic6 _ _ _ Shared00.fact747 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact130 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact134 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic15 _ _ _ Shared01.fact458 Shared00.fact725 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : ¬(CompactSpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : LocallyCompactSpace (sp53) :=
  propLogic15 _ _ _ Shared01.fact469 Shared00.fact741 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(PrespectralSpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic15 _ _ _ Shared01.fact454 Shared00.fact714 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(Finite (sp53)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(Countable (sp53)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(FirstCountableTopology (sp53)) :=
  propLogic6 _ _ _ Shared00.fact738 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(SecondCountableTopology (sp53)) :=
  propLogic6 _ _ _ Shared00.fact746 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : ¬(BaireSpace (sp53)) :=
  propLogic6 _ _ _ Shared00.fact709 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : T0Space (sp53) :=
  propLogic15 _ _ _ Shared01.fact479 Shared00.fact751 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : TopologyByExample.TDSpace (sp35) :=
  propLogic14 _ _ _ Shared01.fact477 Shared00.fact370 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact148 : ¬(T1Space (sp35)) :=
  propLogic5 _ _ _ Shared00.fact372 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact364 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact150 : ¬(T2Space (sp35)) :=
  propLogic5 _ _ _ Shared00.fact373 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact151 : TopologyByExample.DSpace (sp35) :=
  propLogic14 _ _ _ Shared01.fact463 Shared00.fact360 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact152 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact374 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact153 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact368 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact154 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic5 _ _ _ Shared00.fact348 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact155 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact366 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact156 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact349 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact157 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact352 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact158 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic14 _ _ _ Shared01.fact458 Shared00.fact357 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact159 : ¬(CompactSpace (sp35)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact160 : LocallyCompactSpace (sp35) :=
  propLogic14 _ _ _ Shared01.fact469 Shared00.fact365 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact161 : ¬(PrespectralSpace (sp35)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact162 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic14 _ _ _ Shared01.fact454 Shared00.fact355 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact163 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact375 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact165 : ¬(Finite (sp35)) :=
  propLogic5 _ _ _ Shared00.fact362 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact166 : ¬(Countable (sp35)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact167 : ¬(FirstCountableTopology (sp35)) :=
  propLogic5 _ _ _ Shared00.fact363 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact168 : ¬(SecondCountableTopology (sp35)) :=
  propLogic5 _ _ _ Shared00.fact367 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact169 : ¬(BaireSpace (sp35)) :=
  propLogic5 _ _ _ Shared00.fact351 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact170 : T0Space (sp35) :=
  propLogic14 _ _ _ Shared01.fact479 Shared00.fact371 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : TopologyByExample.TDSpace (sp32) :=
  propLogic15 _ _ _ Shared01.fact477 Shared02.fact656 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(T1Space (sp32)) :=
  propLogic6 _ _ _ Shared02.fact659 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic6 _ _ _ Shared02.fact647 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : ¬(T2Space (sp32)) :=
  propLogic6 _ _ _ Shared02.fact661 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic6 _ _ _ Shared02.fact637 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic6 _ _ _ Shared02.fact662 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic6 _ _ _ Shared02.fact653 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic15 _ _ _ Shared01.fact458 Shared02.fact632 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : ¬(CompactSpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : LocallyCompactSpace (sp32) :=
  propLogic15 _ _ _ Shared01.fact469 Shared02.fact648 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : ¬(PrespectralSpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic15 _ _ _ Shared01.fact454 Shared02.fact623 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : ¬(Finite (sp32)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(Countable (sp32)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : FirstCountableTopology (sp32) :=
  propLogic15 _ _ _ Shared01.fact468 Shared02.fact643 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(SecondCountableTopology (sp32)) :=
  propLogic6 _ _ _ Shared02.fact651 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(BaireSpace (sp32)) :=
  propLogic6 _ _ _ Shared02.fact617 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : T0Space (sp32) :=
  propLogic15 _ _ _ Shared01.fact479 Shared02.fact657 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic1 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(T1Space (sp14)) :=
  propLogic1 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact197 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic1 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : ¬(T2Space (sp14)) :=
  propLogic1 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact199 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic6 _ _ _ Shared02.fact637 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic6 _ _ _ Shared02.fact662 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic6 _ _ _ Shared02.fact653 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact202 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic1 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact203 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic6 _ _ _ Shared02.fact649 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact204 : TopologyByExample.BSpace (sp14) :=
  propLogic15 _ _ _ Shared02.fact1062 Shared02.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : TopologyByExample.CSpace (sp14) :=
  propLogic15 _ _ _ Shared02.fact1064 Shared02.fact620 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic15 _ _ _ Shared02.fact1072 Shared02.fact632 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : CompactSpace (sp14) :=
  propLogic15 _ _ _ Shared00.fact511 Shared02.fact626 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : LocallyCompactSpace (sp14) :=
  propLogic15 _ _ _ Shared02.fact1071 Shared02.fact648 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : PrespectralSpace (sp14) :=
  propLogic15 _ _ _ Shared02.fact1069 Shared02.fact629 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact210 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic15 _ _ _ Shared02.fact1066 Shared02.fact623 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic1 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic1 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(Finite (sp14)) :=
  propLogic1 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact214 : ¬(Countable (sp14)) :=
  propLogic1 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : FirstCountableTopology (sp14) :=
  propLogic15 _ _ _ Shared02.fact1076 Shared02.fact643 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact216 : ¬(SecondCountableTopology (sp14)) :=
  propLogic6 _ _ _ Shared02.fact651 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact217 : ¬(BaireSpace (sp14)) :=
  propLogic6 _ _ _ Shared02.fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact218 : T0Space (sp14) :=
  propLogic15 _ _ _ Shared02.fact1057 Shared02.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact219 : TopologyByExample.TDSpace (sp39) :=
  propLogic15 _ _ _ Shared01.fact477 Shared03.fact785 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact220 : ¬(T1Space (sp39)) :=
  propLogic6 _ _ _ Shared03.fact788 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic6 _ _ _ Shared03.fact775 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact222 : ¬(T2Space (sp39)) :=
  propLogic6 _ _ _ Shared03.fact790 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact223 : TopologyByExample.DSpace (sp39) :=
  propLogic15 _ _ _ Shared01.fact463 Shared03.fact767 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact224 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic6 _ _ _ Shared03.fact791 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact225 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic6 _ _ _ Shared03.fact782 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact226 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact228 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact230 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic15 _ _ _ Shared01.fact458 Shared03.fact763 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact231 : ¬(CompactSpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact232 : LocallyCompactSpace (sp39) :=
  propLogic15 _ _ _ Shared01.fact469 Shared03.fact776 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact233 : ¬(PrespectralSpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact234 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic6 _ _ _ Shared03.fact757 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact235 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact237 : ¬(Finite (sp39)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact238 : ¬(Countable (sp39)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact239 : FirstCountableTopology (sp39) :=
  propLogic15 _ _ _ Shared01.fact468 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact240 : SecondCountableTopology (sp39) :=
  propLogic15 _ _ _ Shared01.fact474 Shared03.fact781 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact241 : ¬(BaireSpace (sp39)) :=
  propLogic6 _ _ _ Shared03.fact754 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact242 : T0Space (sp39) :=
  propLogic15 _ _ _ Shared01.fact479 Shared03.fact786 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact243 : TopologyByExample.TDSpace (sp45) :=
  propLogic15 _ _ _ Shared01.fact477 Shared02.fact490 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : T1Space (sp45) :=
  propLogic15 _ _ _ Shared01.fact480 Shared01.fact614 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic6 _ _ _ Shared01.fact602 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(T2Space (sp45)) :=
  propLogic6 _ _ _ Shared01.fact616 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : TopologyByExample.DSpace (sp45) :=
  propLogic15 _ _ _ Shared01.fact463 Shared02.fact474 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic6 _ _ _ Shared02.fact496 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic6 _ _ _ Shared02.fact488 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact253 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic15 _ _ _ Shared01.fact458 Shared01.fact591 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : ¬(CompactSpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : LocallyCompactSpace (sp45) :=
  propLogic15 _ _ _ Shared01.fact469 Shared01.fact603 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : ¬(PrespectralSpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic6 _ _ _ Shared02.fact470 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact259 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact261 : ¬(Finite (sp45)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact262 : ¬(Countable (sp45)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact263 : FirstCountableTopology (sp45) :=
  propLogic15 _ _ _ Shared01.fact468 Shared02.fact478 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : SecondCountableTopology (sp45) :=
  propLogic15 _ _ _ Shared01.fact474 Shared02.fact486 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(BaireSpace (sp45)) :=
  propLogic6 _ _ _ Shared02.fact466 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : T0Space (sp45) :=
  propLogic15 _ _ _ Shared01.fact479 Shared02.fact492 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition267 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h542 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition268 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h544 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h544
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h543 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h545 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic17 _ _ _ Shared02.fact1082 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact270 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic6 _ _ _ fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic17 _ _ _ fact270 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact272 : ¬(T1Space (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1139 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1126 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact274 : ¬(T2Space (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1140 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1122 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1141 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1137 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h564 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h565 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic17 _ _ _ Shared02.fact1060 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic6 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact280 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic17 _ _ _ fact279 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact281 : TopologyByExample.CSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact849 Shared02.fact1064 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact282 : TopologyByExample.DSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact853 Shared00.fact506 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact283 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic32 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp48)))
private theorem fact284 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic15 _ _ _ Shared03.fact533 fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact285 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic43 _ _ _ Shared01.fact1131 fact284 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic1 _ _ _ Shared03.fact1097 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact287 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic17 _ _ _ fact286 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact288 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic1 _ _ _ Shared03.fact1096 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact289 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic17 _ _ _ fact288 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact290 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact176 Shared02.fact1072 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact291 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic15 _ _ _ Shared03.fact1109 fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact292 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic43 _ _ _ Shared01.fact1121 fact291 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact293 : ¬(CompactSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1119 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact294 : LocallyCompactSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact175 Shared02.fact1071 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact295 : LocallyCompactSpace (sp18) :=
  propLogic15 _ _ _ Shared03.fact1108 fact294 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact296 : LocallyCompactSpace (sp2) :=
  propLogic43 _ _ _ Shared01.fact1127 fact295 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact297 : PrespectralSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact851 Shared02.fact1069 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact298 : PrespectralSpace (sp18) :=
  propLogic15 _ _ _ Shared03.fact1106 fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact299 : PrespectralSpace (sp2) :=
  propLogic43 _ _ _ Shared01.fact1120 fact298 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact300 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h610 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h611 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic49 _ _ _ _ _ Shared03.fact157 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact301 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic6 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact302 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic17 _ _ _ fact301 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact303 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1128 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact304 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1142 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact305 : ¬(Finite (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1123 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact306 : ¬(Countable (sp48)) :=
  have _h624 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h625 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic17 _ _ _ Shared02.fact1059 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact307 : ¬(Countable (sp18)) :=
  propLogic6 _ _ _ fact306 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact308 : ¬(Countable (sp2)) :=
  propLogic17 _ _ _ fact307 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact309 : FirstCountableTopology (sp48) :=
  propLogic13 _ _ _ Shared03.fact856 Shared02.fact1076 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact310 : FirstCountableTopology (sp18) :=
  propLogic15 _ _ _ Shared03.fact529 fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact311 : FirstCountableTopology (sp2) :=
  propLogic43 _ _ _ Shared01.fact1125 fact310 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact312 : SecondCountableTopology (sp48) :=
  propLogic13 _ _ _ Shared03.fact860 Shared02.fact1058 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact313 : SecondCountableTopology (sp18) :=
  propLogic15 _ _ _ Shared03.fact528 fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact314 : SecondCountableTopology (sp2) :=
  propLogic43 _ _ _ Shared01.fact1134 fact313 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact315 : ¬(BaireSpace (sp2)) :=
  propLogic4 _ _ _ Shared01.fact1118 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact316 : T0Space (sp48) :=
  propLogic13 _ _ _ Shared03.fact239 Shared02.fact1057 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact317 : T0Space (sp18) :=
  propLogic15 _ _ _ Shared03.fact543 fact316 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact318 : T0Space (sp2) :=
  propLogic43 _ _ _ Shared01.fact1138 fact317 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact319 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1083 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact320 : ¬(T1Space (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1085 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1078 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact322 : ¬(T2Space (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1086 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact323 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic17 _ _ _ Shared00.fact1130 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic17 _ _ _ Shared00.fact1137 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic17 _ _ _ Shared00.fact1135 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact326 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1061 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic17 _ _ _ Shared00.fact1133 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact328 : TopologyByExample.BSpace (sp0) :=
  propLogic43 _ _ _ Shared02.fact1063 Shared00.fact1123 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact329 : TopologyByExample.CSpace (sp0) :=
  propLogic43 _ _ _ Shared02.fact1065 Shared00.fact1125 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact330 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic43 _ _ _ Shared02.fact1073 Shared00.fact1129 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact331 : ¬(CompactSpace (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1068 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact332 : LocallyCompactSpace (sp0) :=
  propLogic43 _ _ _ Shared02.fact1079 Shared00.fact1132 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact333 : PrespectralSpace (sp0) :=
  propLogic43 _ _ _ Shared02.fact1070 Shared00.fact1128 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic17 _ _ _ Shared00.fact1126 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact335 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1080 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1087 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact337 : ¬(Finite (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1075 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact338 : ¬(Countable (sp0)) :=
  propLogic4 _ _ _ Shared02.fact1074 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact339 : FirstCountableTopology (sp0) :=
  propLogic43 _ _ _ Shared02.fact1077 Shared00.fact1131 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact340 : SecondCountableTopology (sp0) :=
  propLogic43 _ _ _ Shared02.fact1081 Shared00.fact1134 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact341 : ¬(BaireSpace (sp0)) :=
  propLogic17 _ _ _ Shared00.fact1124 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact342 : T0Space (sp0) :=
  propLogic43 _ _ _ Shared02.fact1084 Shared00.fact1136 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact343 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic5 _ _ _ fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact344 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic5 _ _ _ fact343 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact345 : ¬(T1Space (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact346 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact347 : ¬(T2Space (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact348 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact349 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic5 _ _ _ fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact350 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1163 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact351 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic5 _ _ _ fact350 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact352 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1164 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact353 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic5 _ _ _ fact352 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact354 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic5 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic5 _ _ _ fact354 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact356 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact1160 fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact357 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1125 fact356 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact358 : TopologyByExample.BSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact845 Shared02.fact1062 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact359 : TopologyByExample.BSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact1143 fact358 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact360 : TopologyByExample.BSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1104 fact359 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact361 : TopologyByExample.CSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact1147 fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact362 : TopologyByExample.CSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1123 fact361 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact363 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact187 fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact364 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1077 fact363 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact365 : ¬(CompactSpace (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact366 : LocallyCompactSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact186 fact294 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact367 : LocallyCompactSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1076 fact366 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact368 : PrespectralSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact728 fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact369 : PrespectralSpace (sp11) :=
  propLogic14 _ _ _ Shared03.fact1105 fact368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact370 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic5 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact371 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic5 _ _ _ fact370 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact372 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact373 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact374 : ¬(Finite (sp11)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact375 : ¬(Countable (sp25)) :=
  propLogic5 _ _ _ fact306 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact376 : ¬(Countable (sp11)) :=
  propLogic5 _ _ _ fact375 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact377 : FirstCountableTopology (sp25) :=
  propLogic14 _ _ _ Shared03.fact737 fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact378 : FirstCountableTopology (sp11) :=
  propLogic14 _ _ _ Shared03.fact1113 fact377 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact379 : SecondCountableTopology (sp25) :=
  propLogic14 _ _ _ Shared03.fact743 fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact380 : SecondCountableTopology (sp11) :=
  propLogic14 _ _ _ Shared03.fact1127 fact379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact381 : ¬(BaireSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact382 : ¬(BaireSpace (sp11)) :=
  propLogic5 _ _ _ fact381 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact383 : T0Space (sp25) :=
  propLogic14 _ _ _ Shared03.fact244 fact316 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact384 : T0Space (sp11) :=
  propLogic14 _ _ _ Shared03.fact1090 fact383 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact385 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic5 _ _ _ fact270 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact386 : ¬(T1Space (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1168 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact387 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact388 : ¬(T2Space (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1170 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact389 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact390 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1163 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact391 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1164 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact392 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic5 _ _ _ fact279 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact393 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact1160 fact284 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact394 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic5 _ _ _ fact286 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact395 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic5 _ _ _ fact288 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact396 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact187 fact291 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact397 : CompactSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact163 Shared00.fact511 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact398 : CompactSpace (sp18) :=
  propLogic15 _ _ _ Shared02.fact1204 fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact399 : CompactSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact170 fact398 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact400 : LocallyCompactSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact186 fact295 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact401 : PrespectralSpace (sp9) :=
  propLogic14 _ _ _ Shared03.fact728 fact298 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact402 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic5 _ _ _ fact301 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h820 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h821 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic4 _ _ _ Shared03.fact217 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact404 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic6 _ _ _ fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact405 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic5 _ _ _ fact404 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact406 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact407 : ¬(Finite (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1156 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact408 : ¬(Countable (sp9)) :=
  propLogic5 _ _ _ fact307 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact409 : FirstCountableTopology (sp9) :=
  propLogic14 _ _ _ Shared03.fact737 fact310 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact410 : SecondCountableTopology (sp9) :=
  propLogic14 _ _ _ Shared03.fact743 fact313 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact411 : ¬(BaireSpace (sp9)) :=
  propLogic10 _ _ _ Shared03.fact1145 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact412 : T0Space (sp9) :=
  propLogic14 _ _ _ Shared03.fact244 fact317 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact413 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic1 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact414 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact416 : ¬(T2Space (sp4)) :=
  propLogic1 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact417 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic6 _ _ _ Shared00.fact1130 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact418 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic6 _ _ _ Shared00.fact1137 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact419 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic6 _ _ _ Shared00.fact1135 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact420 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic1 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact421 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic6 _ _ _ Shared00.fact1133 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact422 : TopologyByExample.BSpace (sp4) :=
  propLogic15 _ _ _ Shared02.fact1062 Shared00.fact1123 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact423 : TopologyByExample.CSpace (sp4) :=
  propLogic15 _ _ _ Shared02.fact1064 Shared00.fact1125 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic15 _ _ _ Shared02.fact1072 Shared00.fact1129 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact425 : CompactSpace (sp4) :=
  propLogic15 _ _ _ Shared00.fact511 Shared00.fact1127 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact426 : LocallyCompactSpace (sp4) :=
  propLogic15 _ _ _ Shared02.fact1071 Shared00.fact1132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact427 : PrespectralSpace (sp4) :=
  propLogic15 _ _ _ Shared02.fact1069 Shared00.fact1128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact428 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic6 _ _ _ Shared00.fact1126 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic1 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic1 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact431 : ¬(Finite (sp4)) :=
  propLogic1 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact432 : ¬(Countable (sp4)) :=
  propLogic1 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact433 : FirstCountableTopology (sp4) :=
  propLogic15 _ _ _ Shared02.fact1076 Shared00.fact1131 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact434 : SecondCountableTopology (sp4) :=
  propLogic15 _ _ _ Shared02.fact1058 Shared00.fact1134 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact435 : ¬(BaireSpace (sp4)) :=
  propLogic6 _ _ _ Shared00.fact1124 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact436 : T0Space (sp4) :=
  propLogic15 _ _ _ Shared02.fact1057 Shared00.fact1136 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact437 : ¬(T1Space (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1168 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact439 : ¬(T2Space (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1170 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact440 : CompactSpace (sp25) :=
  propLogic14 _ _ _ Shared03.fact170 fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact441 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic5 _ _ _ fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact442 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact443 : ¬(Finite (sp25)) :=
  propLogic10 _ _ _ Shared03.fact1156 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact444 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic5 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact445 : ¬(T1Space (sp65)) :=
  propLogic5 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic5 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact447 : ¬(T2Space (sp65)) :=
  propLogic5 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact448 : TopologyByExample.DSpace (sp65) :=
  propLogic14 _ _ _ Shared03.fact492 Shared00.fact506 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact449 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic14 _ _ _ Shared03.fact904 Shared00.fact508 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact450 : TopologyByExample.SoberSpace (sp65) :=
  propLogic14 _ _ _ Shared03.fact479 Shared00.fact507 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic5 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact903 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact890 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact454 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact889 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact455 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact480 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact456 : ¬(CompactSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact501 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact457 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact475 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact458 : ¬(PrespectralSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact476 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact459 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic14 _ _ _ Shared03.fact896 Shared02.fact1066 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact460 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic5 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic5 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact462 : ¬(Finite (sp65)) :=
  propLogic5 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact463 : ¬(Countable (sp65)) :=
  propLogic5 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact464 : FirstCountableTopology (sp65) :=
  propLogic14 _ _ _ Shared03.fact33 Shared02.fact1076 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact465 : SecondCountableTopology (sp65) :=
  propLogic14 _ _ _ Shared03.fact34 Shared02.fact1058 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact466 : ¬(BaireSpace (sp65)) :=
  propLogic10 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact467 : T0Space (sp65) :=
  propLogic14 _ _ _ Shared03.fact512 Shared02.fact1057 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact468 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic7 _ _ fact444 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition469 : Nonempty ℚ := by
  have h953 : Nonempty ℚ := inferInstance
  exact h953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition470 : Nonempty (sp65) := by
  have h954 : Nonempty ℚ := condition469
  let : Nonempty ℚ := h954
  have h952 : Nonempty (sp65) := inferInstance
  exact h952
private theorem fact471 : ¬(T1Space (sp43)) :=
  have _h955 : Nonempty (sp65) := condition470
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h958 : Nonempty (sp65) := condition470
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact473 : ¬(T2Space (sp43)) :=
  have _h961 : Nonempty (sp65) := condition470
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact474 : TopologyByExample.DSpace (sp43) :=
  propLogic16 _ _ fact448 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact475 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic16 _ _ fact449 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact476 : TopologyByExample.SoberSpace (sp43) :=
  propLogic16 _ _ fact450 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic7 _ _ fact451 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic7 _ _ fact452 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic7 _ _ fact453 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic7 _ _ fact454 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact481 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic7 _ _ fact455 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact482 : CompactSpace (sp43) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact483 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic7 _ _ fact457 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact484 : ¬(PrespectralSpace (sp43)) :=
  propLogic7 _ _ fact458 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact485 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic16 _ _ fact459 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic7 _ _ fact460 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h990 : Nonempty (sp65) := condition470
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact488 : ¬(Finite (sp43)) :=
  propLogic7 _ _ fact462 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact489 : ¬(Countable (sp43)) :=
  propLogic7 _ _ fact463 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact490 : FirstCountableTopology (sp43) :=
  propLogic16 _ _ fact464 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact491 : SecondCountableTopology (sp43) :=
  propLogic16 _ _ fact465 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact492 : ¬(BaireSpace (sp43)) :=
  propLogic7 _ _ fact466 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact493 : T0Space (sp43) :=
  propLogic16 _ _ fact467 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic5 _ _ _ Shared03.fact918 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact495 : ¬(T1Space (sp66)) :=
  propLogic5 _ _ _ Shared03.fact919 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic5 _ _ _ Shared03.fact916 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact497 : ¬(T2Space (sp66)) :=
  propLogic5 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact498 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic5 _ _ _ Shared03.fact523 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic5 _ _ _ Shared03.fact539 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic5 _ _ _ Shared03.fact540 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact501 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic10 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact914 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact506 : ¬(CompactSpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact507 : LocallyCompactSpace (sp66) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact913 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact508 : ¬(PrespectralSpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact509 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic14 _ _ _ Shared01.fact454 Shared03.fact517 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic10 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact512 : ¬(Finite (sp66)) :=
  propLogic10 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact513 : ¬(Countable (sp66)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact514 : FirstCountableTopology (sp66) :=
  propLogic14 _ _ _ Shared01.fact468 Shared03.fact527 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact515 : SecondCountableTopology (sp66) :=
  propLogic14 _ _ _ Shared01.fact474 Shared03.fact526 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact516 : ¬(BaireSpace (sp66)) :=
  propLogic5 _ _ _ Shared03.fact910 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact517 : T0Space (sp66) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact538 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact518 : TopologyByExample.TDSpace (sp67) :=
  propLogic14 _ _ _ Shared01.fact477 Shared03.fact746 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(T1Space (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1168 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1157 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(T2Space (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1170 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(TopologyByExample.DSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1163 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1164 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic10 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic10 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic10 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic10 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact187 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : ¬(CompactSpace (sp67)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : LocallyCompactSpace (sp67) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact186 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(PrespectralSpace (sp67)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic14 _ _ _ Shared01.fact454 Shared02.fact1092 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1174 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(Finite (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1156 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : ¬(Countable (sp67)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : FirstCountableTopology (sp67) :=
  propLogic14 _ _ _ Shared01.fact468 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : SecondCountableTopology (sp67) :=
  propLogic14 _ _ _ Shared01.fact474 Shared03.fact743 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(BaireSpace (sp67)) :=
  propLogic5 _ _ _ Shared03.fact1145 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : T0Space (sp67) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact244 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic6 _ _ _ Shared02.fact695 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(T1Space (sp51)) :=
  propLogic6 _ _ _ Shared02.fact698 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic6 _ _ _ Shared02.fact690 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : ¬(T2Space (sp51)) :=
  propLogic6 _ _ _ Shared02.fact700 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : TopologyByExample.DSpace (sp51) :=
  propLogic15 _ _ _ Shared01.fact463 Shared02.fact684 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic6 _ _ _ Shared02.fact701 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic6 _ _ _ Shared02.fact694 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic15 _ _ _ Shared01.fact458 Shared02.fact681 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(CompactSpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : LocallyCompactSpace (sp51) :=
  propLogic15 _ _ _ Shared01.fact469 Shared02.fact691 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(PrespectralSpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic15 _ _ _ Shared01.fact454 Shared02.fact675 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : ¬(Finite (sp51)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(Countable (sp51)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : FirstCountableTopology (sp51) :=
  propLogic15 _ _ _ Shared01.fact468 Shared02.fact688 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : SecondCountableTopology (sp51) :=
  propLogic15 _ _ _ Shared01.fact474 Shared02.fact693 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(BaireSpace (sp51)) :=
  propLogic6 _ _ _ Shared02.fact672 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : T0Space (sp51) :=
  propLogic15 _ _ _ Shared01.fact479 Shared02.fact696 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : TopologyByExample.TDSpace (sp57) :=
  propLogic14 _ _ _ Shared01.fact477 Shared02.fact454 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact567 : ¬(T1Space (sp57)) :=
  propLogic5 _ _ _ Shared02.fact457 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact568 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact447 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact569 : ¬(T2Space (sp57)) :=
  propLogic5 _ _ _ Shared02.fact458 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact570 : TopologyByExample.DSpace (sp57) :=
  propLogic14 _ _ _ Shared01.fact463 Shared02.fact439 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact571 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact459 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact572 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact453 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact573 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic5 _ _ _ Shared02.fact415 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact574 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact451 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact575 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact422 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact576 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact429 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact577 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic14 _ _ _ Shared01.fact458 Shared02.fact437 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact578 : ¬(CompactSpace (sp57)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact579 : LocallyCompactSpace (sp57) :=
  propLogic14 _ _ _ Shared01.fact469 Shared02.fact448 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact580 : ¬(PrespectralSpace (sp57)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact581 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic14 _ _ _ Shared01.fact454 Shared02.fact432 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact583 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact460 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact584 : ¬(Finite (sp57)) :=
  propLogic5 _ _ _ Shared02.fact443 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact585 : ¬(Countable (sp57)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact586 : FirstCountableTopology (sp57) :=
  propLogic14 _ _ _ Shared01.fact468 Shared02.fact446 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact587 : SecondCountableTopology (sp57) :=
  propLogic14 _ _ _ Shared01.fact474 Shared02.fact452 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact588 : ¬(BaireSpace (sp57)) :=
  propLogic5 _ _ _ Shared02.fact428 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact589 : T0Space (sp57) :=
  propLogic14 _ _ _ Shared01.fact479 Shared02.fact456 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact590 : TopologyByExample.TDSpace (sp69) :=
  propLogic14 _ _ _ Shared01.fact477 Shared03.fact740 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact591 : T1Space (sp69) :=
  propLogic14 _ _ _ Shared01.fact480 Shared03.fact709 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact774 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact593 : ¬(T2Space (sp69)) :=
  propLogic5 _ _ _ Shared03.fact789 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact594 : TopologyByExample.DSpace (sp69) :=
  propLogic14 _ _ _ Shared01.fact463 Shared03.fact710 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact595 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact711 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact596 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact712 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact597 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic5 _ _ _ Shared03.fact706 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact598 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact741 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact599 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact714 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact600 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact713 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact601 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact731 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact602 : ¬(CompactSpace (sp69)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact603 : LocallyCompactSpace (sp69) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact730 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact604 : ¬(PrespectralSpace (sp69)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact605 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic14 _ _ _ Shared01.fact454 Shared02.fact431 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact607 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact793 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact608 : ¬(Finite (sp69)) :=
  propLogic5 _ _ _ Shared03.fact770 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : ¬(Countable (sp69)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact610 : FirstCountableTopology (sp69) :=
  propLogic14 _ _ _ Shared01.fact468 Shared03.fact736 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact611 : SecondCountableTopology (sp69) :=
  propLogic14 _ _ _ Shared01.fact474 Shared03.fact735 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : ¬(BaireSpace (sp69)) :=
  propLogic5 _ _ _ Shared03.fact719 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : T0Space (sp69) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact748 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic7 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition615 : Nonempty (sp66) := by
  have h1248 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h1248
  have h1247 : Nonempty (sp66) := inferInstance
  exact h1247
private theorem fact616 : ¬(T1Space (sp44)) :=
  have _h1249 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact617 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1252 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact618 : ¬(T2Space (sp44)) :=
  have _h1255 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact619 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic7 _ _ fact498 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact620 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic7 _ _ fact499 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact621 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic7 _ _ fact500 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact622 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic7 _ _ fact501 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact623 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic7 _ _ fact502 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact624 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic7 _ _ fact503 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact625 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic7 _ _ fact504 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact626 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic16 _ _ fact505 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact627 : CompactSpace (sp44) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact628 : LocallyCompactSpace (sp44) :=
  propLogic16 _ _ fact507 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact629 : ¬(PrespectralSpace (sp44)) :=
  propLogic7 _ _ fact508 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact630 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic16 _ _ fact509 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact631 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic7 _ _ fact510 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact632 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1284 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact633 : ¬(Finite (sp44)) :=
  propLogic7 _ _ fact512 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact634 : ¬(Countable (sp44)) :=
  propLogic7 _ _ fact513 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact635 : FirstCountableTopology (sp44) :=
  propLogic16 _ _ fact514 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact636 : SecondCountableTopology (sp44) :=
  propLogic16 _ _ fact515 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact637 : ¬(BaireSpace (sp44)) :=
  propLogic7 _ _ fact516 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact638 : T0Space (sp44) :=
  propLogic16 _ _ fact517 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact639 : TopologyByExample.TDSpace (sp59) :=
  propLogic16 _ _ fact590 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition640 : Nonempty (sp69) := by
  have h1302 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h1302
  have h1301 : Nonempty (sp69) := inferInstance
  exact h1301
private theorem fact641 : ¬(T1Space (sp59)) :=
  have _h1303 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact642 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1306 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact643 : ¬(T2Space (sp59)) :=
  have _h1309 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact644 : TopologyByExample.DSpace (sp59) :=
  propLogic16 _ _ fact594 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact645 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic7 _ _ fact595 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact646 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic7 _ _ fact596 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact647 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic7 _ _ fact597 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact648 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic7 _ _ fact598 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact649 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic7 _ _ fact599 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact650 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic7 _ _ fact600 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact651 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic16 _ _ fact601 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact652 : CompactSpace (sp59) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact653 : LocallyCompactSpace (sp59) :=
  propLogic16 _ _ fact603 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact654 : ¬(PrespectralSpace (sp59)) :=
  propLogic7 _ _ fact604 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact655 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic16 _ _ fact605 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact656 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic7 _ _ fact606 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact657 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1338 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact658 : ¬(Finite (sp59)) :=
  propLogic7 _ _ fact608 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact659 : ¬(Countable (sp59)) :=
  propLogic7 _ _ fact609 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact660 : FirstCountableTopology (sp59) :=
  propLogic16 _ _ fact610 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact661 : SecondCountableTopology (sp59) :=
  propLogic16 _ _ fact611 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact662 : ¬(BaireSpace (sp59)) :=
  propLogic7 _ _ fact612 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact663 : T0Space (sp59) :=
  propLogic16 _ _ fact613 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact664 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1083 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact665 : ¬(T1Space (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1085 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1078 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact667 : ¬(T2Space (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1086 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact668 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic17 _ _ _ Shared01.fact1205 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact669 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic17 _ _ _ Shared01.fact1219 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact670 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic17 _ _ _ Shared01.fact1213 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact671 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1061 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact672 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic43 _ _ _ Shared03.fact1125 Shared00.fact521 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact673 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic43 _ _ _ fact672 Shared01.fact1211 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact674 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic17 _ _ _ Shared01.fact1196 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact675 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic17 _ _ _ Shared01.fact1198 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact676 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic43 _ _ _ Shared02.fact1073 Shared01.fact1204 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact677 : ¬(CompactSpace (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1068 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact678 : LocallyCompactSpace (sp7) :=
  propLogic43 _ _ _ Shared02.fact1079 Shared01.fact1210 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact679 : PrespectralSpace (sp7) :=
  propLogic43 _ _ _ Shared02.fact1070 Shared01.fact1203 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact680 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic43 _ _ _ Shared02.fact1067 Shared01.fact1201 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact681 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1080 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact682 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1087 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact683 : ¬(Finite (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1075 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact684 : ¬(Countable (sp7)) :=
  propLogic4 _ _ _ Shared02.fact1074 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact685 : FirstCountableTopology (sp7) :=
  propLogic43 _ _ _ Shared02.fact1077 Shared01.fact1206 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact686 : SecondCountableTopology (sp7) :=
  propLogic43 _ _ _ Shared02.fact1081 Shared01.fact1212 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact687 : ¬(BaireSpace (sp7)) :=
  propLogic17 _ _ _ Shared01.fact1197 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact688 : T0Space (sp7) :=
  propLogic43 _ _ _ Shared02.fact1084 Shared01.fact1215 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic10 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic5 _ _ _ fact689 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact691 : ¬(T1Space (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact692 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact693 : ¬(T2Space (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact694 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic5 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact695 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic5 _ _ _ fact694 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact696 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1163 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact697 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic5 _ _ _ fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact698 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1164 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic5 _ _ _ fact698 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic10 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic5 _ _ _ fact700 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact702 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic14 _ _ _ Shared00.fact521 Shared03.fact1160 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact703 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1125 fact702 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact704 : TopologyByExample.BSpace (sp49) :=
  propLogic14 _ _ _ Shared02.fact1062 Shared03.fact1143 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact705 : TopologyByExample.BSpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1104 fact704 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact706 : TopologyByExample.CSpace (sp49) :=
  propLogic14 _ _ _ Shared02.fact1064 Shared03.fact1147 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact707 : TopologyByExample.CSpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1123 fact706 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact708 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic14 _ _ _ Shared02.fact1072 Shared03.fact187 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1077 fact708 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact710 : ¬(CompactSpace (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact711 : LocallyCompactSpace (sp49) :=
  propLogic14 _ _ _ Shared02.fact1071 Shared03.fact186 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact712 : LocallyCompactSpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1076 fact711 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact713 : PrespectralSpace (sp49) :=
  propLogic14 _ _ _ Shared02.fact1069 Shared03.fact728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact714 : PrespectralSpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1105 fact713 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact715 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic14 _ _ _ Shared02.fact1066 Shared02.fact1092 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact716 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic14 _ _ _ Shared03.fact1067 fact715 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact717 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact718 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact719 : ¬(Finite (sp24)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact720 : ¬(Countable (sp49)) :=
  propLogic10 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact721 : ¬(Countable (sp24)) :=
  propLogic5 _ _ _ fact720 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact722 : FirstCountableTopology (sp49) :=
  propLogic14 _ _ _ Shared02.fact1076 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : FirstCountableTopology (sp24) :=
  propLogic14 _ _ _ Shared03.fact1113 fact722 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact724 : SecondCountableTopology (sp49) :=
  propLogic14 _ _ _ Shared02.fact1058 Shared03.fact743 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : SecondCountableTopology (sp24) :=
  propLogic14 _ _ _ Shared03.fact1127 fact724 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact726 : ¬(BaireSpace (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1145 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : ¬(BaireSpace (sp24)) :=
  propLogic5 _ _ _ fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact728 : T0Space (sp49) :=
  propLogic14 _ _ _ Shared02.fact1057 Shared03.fact244 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact729 : T0Space (sp24) :=
  propLogic14 _ _ _ Shared03.fact1090 fact728 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact730 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic1 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact731 : ¬(T1Space (sp31)) :=
  propLogic1 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact732 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic1 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact733 : ¬(T2Space (sp31)) :=
  propLogic1 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact734 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact734 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact735 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact750 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact736 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact745 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact737 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic1 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact738 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact742 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact739 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact715 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact740 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact721 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact741 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic15 _ _ _ Shared02.fact1072 Shared03.fact732 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact742 : CompactSpace (sp31) :=
  propLogic15 _ _ _ Shared00.fact511 Shared03.fact726 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact743 : LocallyCompactSpace (sp31) :=
  propLogic15 _ _ _ Shared02.fact1071 Shared03.fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact744 : PrespectralSpace (sp31) :=
  propLogic15 _ _ _ Shared02.fact1069 Shared03.fact729 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact745 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic15 _ _ _ Shared02.fact1066 Shared03.fact724 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic1 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic1 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact748 : ¬(Finite (sp31)) :=
  propLogic1 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact749 : ¬(Countable (sp31)) :=
  propLogic1 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact750 : FirstCountableTopology (sp31) :=
  propLogic15 _ _ _ Shared02.fact1076 Shared03.fact738 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact751 : SecondCountableTopology (sp31) :=
  propLogic15 _ _ _ Shared02.fact1058 Shared03.fact744 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact752 : ¬(BaireSpace (sp31)) :=
  propLogic6 _ _ _ Shared03.fact720 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact753 : T0Space (sp31) :=
  propLogic15 _ _ _ Shared02.fact1057 Shared03.fact749 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact754 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic1 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact755 : ¬(T1Space (sp17)) :=
  propLogic1 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact756 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic1 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact757 : ¬(T2Space (sp17)) :=
  propLogic1 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact758 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic6 _ _ _ Shared01.fact1205 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic6 _ _ _ Shared01.fact1219 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact760 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic6 _ _ _ Shared01.fact1213 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact761 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic1 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact762 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic15 _ _ _ Shared00.fact521 Shared01.fact1211 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact763 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic6 _ _ _ Shared01.fact1196 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact764 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic6 _ _ _ Shared01.fact1198 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact765 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic15 _ _ _ Shared02.fact1072 Shared01.fact1204 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact766 : CompactSpace (sp17) :=
  propLogic15 _ _ _ Shared00.fact511 Shared01.fact1202 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact767 : LocallyCompactSpace (sp17) :=
  propLogic15 _ _ _ Shared02.fact1071 Shared01.fact1210 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact768 : PrespectralSpace (sp17) :=
  propLogic15 _ _ _ Shared02.fact1069 Shared01.fact1203 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact769 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic15 _ _ _ Shared02.fact1066 Shared01.fact1201 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact770 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic1 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact771 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic1 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact772 : ¬(Finite (sp17)) :=
  propLogic1 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact773 : ¬(Countable (sp17)) :=
  propLogic1 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact774 : FirstCountableTopology (sp17) :=
  propLogic15 _ _ _ Shared02.fact1076 Shared01.fact1206 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact775 : SecondCountableTopology (sp17) :=
  propLogic15 _ _ _ Shared02.fact1058 Shared01.fact1212 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact776 : ¬(BaireSpace (sp17)) :=
  propLogic6 _ _ _ Shared01.fact1197 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact777 : T0Space (sp17) :=
  propLogic15 _ _ _ Shared02.fact1057 Shared01.fact1215 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact778 : ¬(T1Space (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1168 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(T2Space (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1170 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : CompactSpace (sp49) :=
  propLogic14 _ _ _ Shared00.fact511 Shared03.fact170 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic10 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : ¬(Finite (sp49)) :=
  propLogic5 _ _ _ Shared03.fact1156 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (sp50))) :=
  propLogic5 _ _ _ Shared03.fact218 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact786 : ¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (sp50))) :=
  propLogic10 _ _ _ Shared03.fact1156 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact787 : TopologyByExample.TDSpace (sp52) :=
  propLogic14 _ _ _ Shared01.fact783 Shared03.fact746 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact788 : ¬(T1Space (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1168 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact789 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1157 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact790 : ¬(T2Space (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1170 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1163 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1164 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact793 : AlexandrovDiscrete (sp52) :=
  propLogic14 _ _ _ Shared03.fact174 Shared03.fact185 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact794 : TopologyByExample.BSpace (sp52) :=
  propLogic14 _ _ _ Shared03.fact845 Shared03.fact1143 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact795 : TopologyByExample.CSpace (sp52) :=
  propLogic14 _ _ _ Shared03.fact849 Shared03.fact1147 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact796 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic14 _ _ _ Shared03.fact176 Shared03.fact187 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact797 : CompactSpace (sp52) :=
  propLogic14 _ _ _ Shared03.fact163 Shared03.fact170 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact798 : LocallyCompactSpace (sp52) :=
  propLogic14 _ _ _ Shared03.fact175 Shared03.fact186 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact799 : PrespectralSpace (sp52) :=
  propLogic14 _ _ _ Shared03.fact851 Shared03.fact728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic10 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact802 : ¬(Finite (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1156 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact803 : FirstCountableTopology (sp52) :=
  propLogic14 _ _ _ Shared03.fact856 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact804 : SecondCountableTopology (sp52) :=
  propLogic14 _ _ _ Shared03.fact860 Shared03.fact743 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact805 : ¬(BaireSpace (sp52)) :=
  propLogic5 _ _ _ Shared03.fact1145 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact806 : TopologyByExample.TDSpace (sp46) :=
  propLogic15 _ _ _ Shared01.fact477 Shared03.fact814 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact807 : TopologyByExample.TDSpace (sp27) :=
  propLogic16 _ _ fact806 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition808 : Nonempty (sp46) := by
  have h1642 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h1642
  have h1641 : Nonempty (sp46) := inferInstance
  exact h1641
private theorem fact809 : ¬(T1Space (sp27)) :=
  have _h1643 : Nonempty (sp46) := condition808
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1646 : Nonempty (sp46) := condition808
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact811 : ¬(T2Space (sp27)) :=
  have _h1649 : Nonempty (sp46) := condition808
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact812 : TopologyByExample.DSpace (sp46) :=
  propLogic15 _ _ _ Shared01.fact463 Shared03.fact805 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact813 : TopologyByExample.DSpace (sp27) :=
  propLogic16 _ _ fact812 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic6 _ _ _ Shared03.fact818 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact815 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic7 _ _ fact814 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact816 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic6 _ _ _ Shared03.fact813 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact817 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic7 _ _ fact816 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact818 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact819 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic2 _ _ fact818 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact821 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic22 _ _ _ fact820 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact822 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact823 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic7 _ _ fact822 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact824 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact825 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic7 _ _ fact824 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact826 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic15 _ _ _ Shared01.fact458 Shared03.fact803 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact827 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic16 _ _ fact826 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact828 : ¬(CompactSpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact829 : ¬(CompactSpace (sp27)) :=
  propLogic7 _ _ fact828 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact830 : LocallyCompactSpace (sp46) :=
  propLogic15 _ _ _ Shared01.fact469 Shared03.fact809 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact831 : LocallyCompactSpace (sp27) :=
  propLogic16 _ _ fact830 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact832 : ¬(PrespectralSpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact833 : ¬(PrespectralSpace (sp27)) :=
  propLogic7 _ _ fact832 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact834 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic6 _ _ _ Shared03.fact799 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact835 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic7 _ _ fact834 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact837 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic7 _ _ fact836 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact838 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1704 : Nonempty (sp46) := condition808
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact839 : ¬(Finite (sp46)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact840 : ¬(Finite (sp27)) :=
  propLogic7 _ _ fact839 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact841 : ¬(Countable (sp46)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact842 : ¬(Countable (sp27)) :=
  propLogic7 _ _ fact841 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact843 : ¬(FirstCountableTopology (sp46)) :=
  propLogic6 _ _ _ Shared03.fact807 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact844 : ¬(FirstCountableTopology (sp27)) :=
  propLogic7 _ _ fact843 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact845 : ¬(SecondCountableTopology (sp46)) :=
  propLogic6 _ _ _ Shared03.fact812 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact846 : ¬(SecondCountableTopology (sp27)) :=
  propLogic7 _ _ fact845 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact847 : BaireSpace (sp27) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact848 : T0Space (sp46) :=
  propLogic15 _ _ _ Shared01.fact479 Shared03.fact815 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact849 : T0Space (sp27) :=
  propLogic16 _ _ fact848 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact850 : T1Space (sp46) :=
  propLogic15 _ _ _ Shared01.fact480 Shared03.fact816 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact851 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic6 _ _ _ Shared03.fact808 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact852 : ¬(T2Space (sp46)) :=
  propLogic6 _ _ _ Shared03.fact817 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact854 : BaireSpace (sp46) :=
  propLogic15 _ _ _ Shared01.fact448 Shared03.fact797 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact855 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic7 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact856 : ¬(T1Space (sp36)) :=
  have _h1741 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact857 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1744 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact858 : ¬(T2Space (sp36)) :=
  have _h1747 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact859 : TopologyByExample.DSpace (sp36) :=
  propLogic16 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact860 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic7 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact861 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic7 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic2 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic22 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact864 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic7 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact865 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic7 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact866 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic7 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact867 : ¬(CompactSpace (sp36)) :=
  propLogic7 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact868 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic7 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact869 : ¬(PrespectralSpace (sp36)) :=
  propLogic7 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact870 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic16 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact871 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic7 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1776 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact873 : ¬(Finite (sp36)) :=
  propLogic7 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact874 : ¬(Countable (sp36)) :=
  propLogic7 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact875 : ¬(FirstCountableTopology (sp36)) :=
  propLogic7 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact876 : ¬(SecondCountableTopology (sp36)) :=
  propLogic7 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact877 : BaireSpace (sp36) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact878 : T0Space (sp36) :=
  propLogic16 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic40 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact880 : ¬(T1Space (sp21)) :=
  propLogic20 _ _ fact879 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp21)))
private theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic40 _ _ fact56 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact882 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic3 _ _ fact881 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact883 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp38)))
private theorem fact884 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp38)) :=
  have _h1803 : Nonempty (sp63) := condition51
  propLogic19 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact885 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic18 _ _ fact884 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp38)))
private theorem fact886 : ¬(T2Space (sp21)) :=
  propLogic30 _ _ _ fact883 fact885 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact887 : TopologyByExample.DSpace (sp21) :=
  propLogic41 _ _ fact55 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact888 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic40 _ _ fact57 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic18 _ _ fact58 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic98 _ _ _ fact59 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact891 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic40 _ _ fact60 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact892 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic40 _ _ fact61 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact893 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic40 _ _ fact62 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact894 : CompactSpace (sp21) :=
  propLogic41 _ _ fact63 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact895 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic40 _ _ fact64 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact896 : ¬(PrespectralSpace (sp21)) :=
  propLogic40 _ _ fact65 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact897 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic41 _ _ fact66 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact898 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic40 _ _ fact67 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact899 : LocallyPathConnectedSpace (sp21) :=
  propLogic8 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp38)))
private theorem fact900 : LocallyConnectedSpace (sp21) :=
  propLogic12 _ _ fact899 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp21)))
private theorem fact901 : CountablyCompactSpace (sp38) :=
  propLogic8 _ («conditional_rule.open-extension-countably-compact» (X := (sp63)))
private theorem fact902 : CountablyCompactSpace (sp21) :=
  propLogic41 _ _ fact901 («conditional_rule.closed-extension-countably-compact» (X := (sp38)))
private theorem fact903 : ¬(FirstCountableTopology (sp21)) :=
  propLogic40 _ _ fact71 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact904 : ¬(PerfectlyNormalSpace (sp21)) :=
  propLogic33 _ _ _ fact902 fact903 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp21)))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic33 _ _ _ fact900 fact904 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp21)))
private theorem fact906 : ¬(Finite (sp21)) :=
  propLogic40 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact907 : ¬(Countable (sp21)) :=
  propLogic40 _ _ fact70 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact908 : ¬(SecondCountableTopology (sp21)) :=
  propLogic40 _ _ fact72 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact909 : BaireSpace (sp21) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact910 : T0Space (sp21) :=
  propLogic41 _ _ fact74 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact911 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic6 _ _ _ Shared03.fact689 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact912 : ¬(T1Space (sp33)) :=
  propLogic6 _ _ _ Shared03.fact692 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact913 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic6 _ _ _ Shared03.fact683 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact914 : ¬(T2Space (sp33)) :=
  propLogic6 _ _ _ Shared03.fact694 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact915 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic6 _ _ _ Shared03.fact677 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact916 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic6 _ _ _ Shared03.fact695 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact917 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic6 _ _ _ Shared03.fact687 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact918 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact919 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact920 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact921 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact922 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic15 _ _ _ Shared01.fact458 Shared03.fact674 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact923 : ¬(CompactSpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact924 : LocallyCompactSpace (sp33) :=
  propLogic15 _ _ _ Shared01.fact469 Shared03.fact684 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact925 : ¬(PrespectralSpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact926 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic15 _ _ _ Shared01.fact454 Shared03.fact669 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact929 : ¬(Finite (sp33)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact930 : ¬(Countable (sp33)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact931 : ¬(FirstCountableTopology (sp33)) :=
  propLogic6 _ _ _ Shared03.fact681 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact932 : ¬(SecondCountableTopology (sp33)) :=
  propLogic6 _ _ _ Shared03.fact686 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact933 : BaireSpace (sp33) :=
  propLogic15 _ _ _ Shared01.fact448 Shared03.fact666 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact934 : T0Space (sp33) :=
  propLogic15 _ _ _ Shared01.fact479 Shared03.fact691 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact935 : TopologyByExample.TDSpace (sp30) :=
  propLogic16 _ _ fact99 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition936 : Nonempty (sp54) := by
  have h1907 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h1907
  have h1906 : Nonempty (sp54) := inferInstance
  exact h1906
private theorem fact937 : ¬(T1Space (sp30)) :=
  have _h1908 : Nonempty (sp54) := condition936
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1911 : Nonempty (sp54) := condition936
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact939 : ¬(T2Space (sp30)) :=
  have _h1914 : Nonempty (sp54) := condition936
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact940 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic7 _ _ fact103 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact941 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic7 _ _ fact104 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact942 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic7 _ _ fact105 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact943 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic2 _ _ fact106 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact944 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic22 _ _ _ fact107 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact945 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic7 _ _ fact108 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact946 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic7 _ _ fact109 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact947 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic16 _ _ fact110 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact948 : ¬(CompactSpace (sp30)) :=
  propLogic7 _ _ fact111 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact949 : LocallyCompactSpace (sp30) :=
  propLogic16 _ _ fact112 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact950 : ¬(PrespectralSpace (sp30)) :=
  propLogic7 _ _ fact113 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact951 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic16 _ _ fact114 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact952 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic7 _ _ fact115 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1943 : Nonempty (sp54) := condition936
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact954 : ¬(Finite (sp30)) :=
  propLogic7 _ _ fact117 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact955 : ¬(Countable (sp30)) :=
  propLogic7 _ _ fact118 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact956 : ¬(FirstCountableTopology (sp30)) :=
  propLogic7 _ _ fact119 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact957 : ¬(SecondCountableTopology (sp30)) :=
  propLogic7 _ _ fact120 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact958 : BaireSpace (sp30) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact959 : T0Space (sp30) :=
  propLogic16 _ _ fact122 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic6 _ _ _ Shared02.fact735 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact961 : ¬(T1Space (sp55)) :=
  propLogic6 _ _ _ Shared02.fact738 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic6 _ _ _ Shared02.fact729 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact963 : ¬(T2Space (sp55)) :=
  propLogic6 _ _ _ Shared02.fact739 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact964 : TopologyByExample.DSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact463 Shared02.fact726 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact965 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic6 _ _ _ Shared02.fact740 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact966 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic6 _ _ _ Shared02.fact733 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact967 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact968 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact970 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact971 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact458 Shared02.fact722 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact972 : ¬(CompactSpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact973 : LocallyCompactSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact469 Shared02.fact730 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact974 : ¬(PrespectralSpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact975 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact454 Shared02.fact717 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact978 : ¬(Finite (sp55)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact979 : ¬(Countable (sp55)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact980 : ¬(FirstCountableTopology (sp55)) :=
  propLogic6 _ _ _ Shared02.fact728 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact981 : ¬(SecondCountableTopology (sp55)) :=
  propLogic6 _ _ _ Shared02.fact732 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact982 : BaireSpace (sp55) :=
  propLogic15 _ _ _ Shared01.fact448 Shared02.fact714 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact983 : T0Space (sp55) :=
  propLogic15 _ _ _ Shared01.fact479 Shared02.fact736 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact984 : TopologyByExample.TDSpace (sp58) :=
  propLogic14 _ _ _ Shared01.fact477 Shared03.fact461 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact985 : ¬(T1Space (sp58)) :=
  propLogic5 _ _ _ Shared03.fact464 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact454 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact987 : ¬(T2Space (sp58)) :=
  propLogic5 _ _ _ Shared03.fact465 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact988 : TopologyByExample.DSpace (sp58) :=
  propLogic14 _ _ _ Shared01.fact463 Shared03.fact448 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact989 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact466 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact990 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact460 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact991 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic5 _ _ _ Shared03.fact425 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact992 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact458 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact993 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact432 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact994 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact435 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact995 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact443 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact996 : ¬(CompactSpace (sp58)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact997 : LocallyCompactSpace (sp58) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact455 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact998 : ¬(PrespectralSpace (sp58)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact999 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic14 _ _ _ Shared01.fact454 Shared03.fact438 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1001 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic5 _ _ _ Shared03.fact467 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1002 : ¬(Finite (sp58)) :=
  propLogic5 _ _ _ Shared03.fact451 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1003 : ¬(Countable (sp58)) :=
  propLogic5 _ _ _ Shared03.fact447 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1004 : ¬(FirstCountableTopology (sp58)) :=
  propLogic5 _ _ _ Shared03.fact452 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1005 : ¬(SecondCountableTopology (sp58)) :=
  propLogic5 _ _ _ Shared03.fact459 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1006 : BaireSpace (sp58) :=
  propLogic14 _ _ _ Shared01.fact448 Shared03.fact434 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1007 : T0Space (sp58) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact463 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1008 : TopologyByExample.TDSpace (sp70) :=
  propLogic14 _ _ _ Shared01.fact477 Shared03.fact456 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1009 : T1Space (sp70) :=
  propLogic14 _ _ _ Shared01.fact480 Shared03.fact426 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1010 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic5 _ _ _ Shared02.fact248 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1011 : ¬(T2Space (sp70)) :=
  propLogic5 _ _ _ Shared02.fact252 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1012 : TopologyByExample.DSpace (sp70) :=
  propLogic14 _ _ _ Shared01.fact463 Shared03.fact427 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1013 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic5 _ _ _ Shared03.fact428 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1014 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic5 _ _ _ Shared03.fact429 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1015 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic5 _ _ _ Shared03.fact424 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1016 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic5 _ _ _ Shared03.fact457 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1017 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic5 _ _ _ Shared03.fact431 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1018 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic5 _ _ _ Shared03.fact430 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1019 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact442 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1020 : ¬(CompactSpace (sp70)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1021 : LocallyCompactSpace (sp70) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact441 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1022 : ¬(PrespectralSpace (sp70)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1023 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic14 _ _ _ Shared01.fact454 Shared03.fact437 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic5 _ _ _ Shared02.fact254 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1026 : ¬(Finite (sp70)) :=
  propLogic5 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1027 : ¬(Countable (sp70)) :=
  propLogic5 _ _ _ Shared03.fact446 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1028 : ¬(FirstCountableTopology (sp70)) :=
  propLogic5 _ _ _ Shared03.fact423 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1029 : ¬(SecondCountableTopology (sp70)) :=
  propLogic5 _ _ _ Shared03.fact449 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1030 : BaireSpace (sp70) :=
  propLogic14 _ _ _ Shared01.fact448 Shared03.fact433 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1031 : T0Space (sp70) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact462 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact688 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1033 : ¬(T1Space (sp68)) :=
  propLogic5 _ _ _ Shared03.fact882 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1034 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic5 _ _ _ Shared03.fact876 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1035 : ¬(T2Space (sp68)) :=
  propLogic5 _ _ _ Shared03.fact884 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1036 : TopologyByExample.DSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact463 Shared03.fact873 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1037 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact481 Shared03.fact665 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1038 : TopologyByExample.SoberSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact476 Shared03.fact664 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1039 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic10 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1040 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1041 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1042 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1043 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact673 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1044 : ¬(CompactSpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1045 : LocallyCompactSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact663 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1046 : ¬(PrespectralSpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1047 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact454 Shared02.fact971 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1048 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1049 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic10 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1050 : ¬(Finite (sp68)) :=
  propLogic10 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1051 : ¬(Countable (sp68)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1052 : ¬(FirstCountableTopology (sp68)) :=
  propLogic5 _ _ _ Shared03.fact654 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1053 : ¬(SecondCountableTopology (sp68)) :=
  propLogic5 _ _ _ Shared02.fact976 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1054 : BaireSpace (sp68) :=
  propLogic14 _ _ _ Shared01.fact448 Shared02.fact970 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1055 : T0Space (sp68) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact690 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1056 : TopologyByExample.TDSpace (sp60) :=
  propLogic16 _ _ fact1008 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1057 : Nonempty (sp70) := by
  have h2153 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h2153
  have h2152 : Nonempty (sp70) := inferInstance
  exact h2152
private theorem fact1058 : ¬(T1Space (sp60)) :=
  have _h2154 : Nonempty (sp70) := condition1057
  propLogic19 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact1059 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2157 : Nonempty (sp70) := condition1057
  propLogic19 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact1060 : ¬(T2Space (sp60)) :=
  have _h2160 : Nonempty (sp70) := condition1057
  propLogic19 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact1061 : TopologyByExample.DSpace (sp60) :=
  propLogic16 _ _ fact1012 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact1062 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic7 _ _ fact1013 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact1063 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic7 _ _ fact1014 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact1064 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic7 _ _ fact1015 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact1065 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic7 _ _ fact1016 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact1066 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic7 _ _ fact1017 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact1067 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic7 _ _ fact1018 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact1068 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic16 _ _ fact1019 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact1069 : CompactSpace (sp60) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact1070 : LocallyCompactSpace (sp60) :=
  propLogic16 _ _ fact1021 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact1071 : ¬(PrespectralSpace (sp60)) :=
  propLogic7 _ _ fact1022 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact1072 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic16 _ _ fact1023 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic7 _ _ fact1024 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact1074 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2189 : Nonempty (sp70) := condition1057
  propLogic19 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1075 : ¬(Finite (sp60)) :=
  propLogic7 _ _ fact1026 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact1076 : ¬(Countable (sp60)) :=
  propLogic7 _ _ fact1027 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact1077 : ¬(FirstCountableTopology (sp60)) :=
  propLogic7 _ _ fact1028 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact1078 : ¬(SecondCountableTopology (sp60)) :=
  propLogic7 _ _ fact1029 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact1079 : BaireSpace (sp60) :=
  propLogic16 _ _ fact1030 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact1080 : T0Space (sp60) :=
  propLogic16 _ _ fact1031 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact1081 : TopologyByExample.TDSpace (sp29) :=
  propLogic15 _ _ _ Shared01.fact477 Shared03.fact646 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1082 : ¬(T1Space (sp29)) :=
  propLogic6 _ _ _ Shared03.fact649 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic6 _ _ _ Shared03.fact633 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1084 : ¬(T2Space (sp29)) :=
  propLogic6 _ _ _ Shared03.fact651 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1085 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic6 _ _ _ Shared03.fact627 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1086 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic6 _ _ _ Shared03.fact652 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1087 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic6 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic1 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1092 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic15 _ _ _ Shared01.fact458 Shared03.fact623 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1093 : ¬(CompactSpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1094 : LocallyCompactSpace (sp29) :=
  propLogic15 _ _ _ Shared01.fact469 Shared03.fact634 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1095 : ¬(PrespectralSpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1096 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic6 _ _ _ Shared03.fact614 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1098 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic1 _ _ _ Shared01.fact482 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1099 : ¬(Finite (sp29)) :=
  propLogic1 _ _ _ Shared01.fact465 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1100 : ¬(Countable (sp29)) :=
  propLogic1 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1101 : FirstCountableTopology (sp29) :=
  propLogic15 _ _ _ Shared01.fact468 Shared03.fact631 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1102 : ¬(SecondCountableTopology (sp29)) :=
  propLogic6 _ _ _ Shared03.fact640 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1103 : BaireSpace (sp29) :=
  propLogic15 _ _ _ Shared01.fact448 Shared03.fact612 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1104 : T0Space (sp29) :=
  propLogic15 _ _ _ Shared01.fact479 Shared03.fact647 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1105 : TopologyByExample.TDSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact477 Shared03.fact645 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1106 : ¬(T1Space (sp61)) :=
  propLogic5 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1107 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic5 _ _ _ Shared03.fact682 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1108 : ¬(T2Space (sp61)) :=
  propLogic5 _ _ _ Shared03.fact693 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1109 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic5 _ _ _ Shared03.fact626 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1110 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic5 _ _ _ Shared03.fact642 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic5 _ _ _ Shared03.fact643 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic10 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1113 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic5 _ _ _ Shared03.fact678 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1114 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic10 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1115 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic10 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1116 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact622 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1117 : ¬(CompactSpace (sp61)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1118 : LocallyCompactSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact621 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1119 : ¬(PrespectralSpace (sp61)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1120 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact454 Shared00.fact130 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1121 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1122 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic5 _ _ _ Shared03.fact701 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1123 : ¬(Finite (sp61)) :=
  propLogic5 _ _ _ Shared03.fact679 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1124 : ¬(Countable (sp61)) :=
  propLogic5 _ _ _ Shared03.fact675 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1125 : FirstCountableTopology (sp61) :=
  propLogic14 _ _ _ Shared01.fact468 Shared03.fact630 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1126 : ¬(SecondCountableTopology (sp61)) :=
  propLogic5 _ _ _ Shared03.fact639 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1127 : BaireSpace (sp61) :=
  propLogic14 _ _ _ Shared01.fact448 Shared03.fact611 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1128 : T0Space (sp61) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact641 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1129 : TopologyByExample.TDSpace (sp26) :=
  propLogic16 _ _ fact243 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1130 : Nonempty (sp45) := by
  have h2303 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h2303
  have h2302 : Nonempty (sp45) := inferInstance
  exact h2302
private theorem fact1131 : ¬(T1Space (sp26)) :=
  have _h2304 : Nonempty (sp45) := condition1130
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1132 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2307 : Nonempty (sp45) := condition1130
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1133 : ¬(T2Space (sp26)) :=
  have _h2310 : Nonempty (sp45) := condition1130
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1134 : TopologyByExample.DSpace (sp26) :=
  propLogic16 _ _ fact247 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1135 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic7 _ _ fact248 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1136 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic7 _ _ fact249 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1137 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic2 _ _ fact250 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1138 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic22 _ _ _ fact251 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1139 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic7 _ _ fact252 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1140 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic7 _ _ fact253 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1141 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic16 _ _ fact254 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1142 : ¬(CompactSpace (sp26)) :=
  propLogic7 _ _ fact255 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1143 : LocallyCompactSpace (sp26) :=
  propLogic16 _ _ fact256 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1144 : ¬(PrespectralSpace (sp26)) :=
  propLogic7 _ _ fact257 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1145 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic7 _ _ fact258 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1146 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic7 _ _ fact259 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1147 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2339 : Nonempty (sp45) := condition1130
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1148 : ¬(Finite (sp26)) :=
  propLogic7 _ _ fact261 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1149 : ¬(Countable (sp26)) :=
  propLogic7 _ _ fact262 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1150 : FirstCountableTopology (sp26) :=
  propLogic16 _ _ fact263 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1151 : SecondCountableTopology (sp26) :=
  propLogic16 _ _ fact264 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1152 : BaireSpace (sp26) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1153 : T0Space (sp26) :=
  propLogic16 _ _ fact266 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1154 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1129 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1155 : ¬(T1Space (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1135 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1156 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1120 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1157 : ¬(T2Space (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1140 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1158 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic10 _ _ _ Shared03.fact824 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1159 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic17 _ _ _ fact1158 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1160 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic10 _ _ _ Shared03.fact834 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1161 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic17 _ _ _ fact1160 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1162 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic10 _ _ _ Shared03.fact835 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1163 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic17 _ _ _ fact1162 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1095 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1165 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic14 _ _ _ Shared03.fact1218 fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1166 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic43 _ _ _ Shared03.fact1126 fact1165 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1098 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1102 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1169 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic14 _ _ _ Shared02.fact993 fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1170 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic43 _ _ _ Shared03.fact1110 fact1169 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1171 : ¬(CompactSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1103 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1172 : LocallyCompactSpace (sp20) :=
  propLogic14 _ _ _ Shared02.fact992 fact294 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1173 : LocallyCompactSpace (sp1) :=
  propLogic43 _ _ _ Shared03.fact1121 fact1172 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1174 : PrespectralSpace (sp20) :=
  propLogic14 _ _ _ Shared01.fact363 fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1175 : PrespectralSpace (sp1) :=
  propLogic43 _ _ _ Shared03.fact1107 fact1174 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1176 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic5 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1177 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic17 _ _ _ fact1176 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1122 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1179 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1141 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1180 : ¬(Finite (sp1)) :=
  propLogic4 _ _ _ Shared03.fact1112 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1181 : ¬(Countable (sp20)) :=
  propLogic5 _ _ _ fact306 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1182 : ¬(Countable (sp1)) :=
  propLogic17 _ _ _ fact1181 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1183 : FirstCountableTopology (sp20) :=
  propLogic14 _ _ _ Shared03.fact827 fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1184 : FirstCountableTopology (sp1) :=
  propLogic43 _ _ _ Shared03.fact1114 fact1183 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1185 : SecondCountableTopology (sp20) :=
  propLogic14 _ _ _ Shared03.fact831 fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1186 : SecondCountableTopology (sp1) :=
  propLogic43 _ _ _ Shared03.fact1128 fact1185 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1187 : BaireSpace (sp48) :=
  have _h2422 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h2423 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic51 _ _ _ _ _ _ _ Shared03.fact847 Shared02.fact1071 Shared00.fact508 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1188 : BaireSpace (sp20) :=
  propLogic14 _ _ _ Shared03.fact820 fact1187 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1189 : BaireSpace (sp1) :=
  propLogic43 _ _ _ Shared03.fact1101 fact1188 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1190 : T0Space (sp20) :=
  propLogic14 _ _ _ Shared03.fact833 fact316 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1191 : T0Space (sp1) :=
  propLogic43 _ _ _ Shared03.fact1130 fact1190 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp20)))
private theorem fact1192 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic5 _ _ _ fact270 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1193 : ¬(T1Space (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1195 : ¬(T2Space (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1196 : TopologyByExample.DSpace (sp18) :=
  propLogic15 _ _ _ Shared02.fact1240 fact282 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1197 : TopologyByExample.DSpace (sp8) :=
  propLogic14 _ _ _ Shared03.fact1124 fact1196 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1198 : TopologyByExample.SoberSpace (sp48) :=
  propLogic13 _ _ _ Shared03.fact862 Shared00.fact507 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1199 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic11 _ _ fact1198 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1200 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic15 _ _ _ Shared02.fact1249 fact1199 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1201 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic14 _ _ _ Shared02.fact309 fact1200 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1202 : TopologyByExample.SoberSpace (sp18) :=
  propLogic15 _ _ _ Shared02.fact1245 fact1198 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1203 : TopologyByExample.SoberSpace (sp8) :=
  propLogic14 _ _ _ Shared02.fact303 fact1202 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic5 _ _ _ fact279 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1205 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic14 _ _ _ Shared03.fact1125 fact284 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic5 _ _ _ fact286 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic5 _ _ _ fact288 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1208 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic14 _ _ _ Shared03.fact1077 fact291 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1209 : ¬(CompactSpace (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1210 : LocallyCompactSpace (sp8) :=
  propLogic14 _ _ _ Shared03.fact1076 fact295 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1211 : PrespectralSpace (sp8) :=
  propLogic14 _ _ _ Shared03.fact1105 fact298 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1212 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic5 _ _ _ fact301 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1215 : ¬(Finite (sp8)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1216 : ¬(Countable (sp8)) :=
  propLogic5 _ _ _ fact307 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1217 : FirstCountableTopology (sp8) :=
  propLogic14 _ _ _ Shared03.fact1113 fact310 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1218 : SecondCountableTopology (sp8) :=
  propLogic14 _ _ _ Shared03.fact1127 fact313 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1219 : BaireSpace (sp18) :=
  propLogic15 _ _ _ Shared03.fact1100 fact1187 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1220 : BaireSpace (sp8) :=
  propLogic14 _ _ _ Shared03.fact1099 fact1219 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1221 : T0Space (sp8) :=
  propLogic14 _ _ _ Shared03.fact1090 fact317 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1222 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic1 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1223 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic5 _ _ _ fact1222 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1224 : ¬(T1Space (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1225 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1226 : ¬(T2Space (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1227 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic6 _ _ _ Shared00.fact634 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1228 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic5 _ _ _ fact1227 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1229 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic6 _ _ _ Shared00.fact656 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1230 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic5 _ _ _ fact1229 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1231 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic6 _ _ _ Shared00.fact647 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1232 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic5 _ _ _ fact1231 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1233 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic1 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1234 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic5 _ _ _ fact1233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1235 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic6 _ _ _ Shared00.fact643 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1236 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic5 _ _ _ fact1235 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1237 : TopologyByExample.BSpace (sp12) :=
  propLogic15 _ _ _ Shared02.fact1062 Shared00.fact609 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1238 : TopologyByExample.BSpace (sp3) :=
  propLogic14 _ _ _ Shared03.fact1104 fact1237 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1239 : TopologyByExample.CSpace (sp12) :=
  propLogic15 _ _ _ Shared02.fact1064 Shared00.fact618 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1240 : TopologyByExample.CSpace (sp3) :=
  propLogic14 _ _ _ Shared03.fact1123 fact1239 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1241 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic15 _ _ _ Shared02.fact1072 Shared00.fact628 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1242 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic14 _ _ _ Shared03.fact1077 fact1241 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1243 : ¬(CompactSpace (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1244 : LocallyCompactSpace (sp12) :=
  propLogic15 _ _ _ Shared02.fact1071 Shared00.fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1245 : LocallyCompactSpace (sp3) :=
  propLogic14 _ _ _ Shared03.fact1076 fact1244 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1246 : PrespectralSpace (sp12) :=
  propLogic15 _ _ _ Shared02.fact1069 Shared00.fact625 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1247 : PrespectralSpace (sp3) :=
  propLogic14 _ _ _ Shared03.fact1105 fact1246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1248 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic6 _ _ _ Shared00.fact619 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1249 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic5 _ _ _ fact1248 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1252 : ¬(Finite (sp3)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1253 : ¬(Countable (sp12)) :=
  propLogic1 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1254 : ¬(Countable (sp3)) :=
  propLogic5 _ _ _ fact1253 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1255 : FirstCountableTopology (sp12) :=
  propLogic15 _ _ _ Shared02.fact1076 Shared00.fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1256 : FirstCountableTopology (sp3) :=
  propLogic14 _ _ _ Shared03.fact1113 fact1255 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1257 : SecondCountableTopology (sp12) :=
  propLogic15 _ _ _ Shared02.fact1058 Shared00.fact645 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1258 : SecondCountableTopology (sp3) :=
  propLogic14 _ _ _ Shared03.fact1127 fact1257 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1259 : BaireSpace (sp12) :=
  propLogic15 _ _ _ Shared00.fact509 Shared00.fact616 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1260 : BaireSpace (sp3) :=
  propLogic14 _ _ _ Shared03.fact1099 fact1259 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1261 : T0Space (sp12) :=
  propLogic15 _ _ _ Shared02.fact1057 Shared00.fact651 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1262 : T0Space (sp3) :=
  propLogic14 _ _ _ Shared03.fact1090 fact1261 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1263 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic5 _ _ _ fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1264 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic5 _ _ _ fact1263 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1265 : ¬(T1Space (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1266 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1267 : ¬(T2Space (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1268 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic5 _ _ _ fact1158 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1269 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic5 _ _ _ fact1160 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1270 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic5 _ _ _ fact1162 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1271 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic5 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic5 _ _ _ fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1273 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1125 fact1165 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1274 : TopologyByExample.BSpace (sp20) :=
  propLogic14 _ _ _ Shared01.fact357 fact358 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1275 : TopologyByExample.BSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1104 fact1274 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1276 : TopologyByExample.CSpace (sp20) :=
  propLogic14 _ _ _ Shared01.fact359 fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1277 : TopologyByExample.CSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1123 fact1276 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1278 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1077 fact1169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1279 : ¬(CompactSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1280 : LocallyCompactSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1076 fact1172 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1281 : PrespectralSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1105 fact1174 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1282 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic5 _ _ _ fact1176 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1285 : ¬(Finite (sp10)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1286 : ¬(Countable (sp10)) :=
  propLogic5 _ _ _ fact1181 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1287 : FirstCountableTopology (sp10) :=
  propLogic14 _ _ _ Shared03.fact1113 fact1183 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1288 : SecondCountableTopology (sp10) :=
  propLogic14 _ _ _ Shared03.fact1127 fact1185 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1289 : BaireSpace (sp10) :=
  propLogic14 _ _ _ Shared03.fact1099 fact1188 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1290 : T0Space (sp10) :=
  propLogic14 _ _ _ Shared03.fact1090 fact1190 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1291 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic5 _ _ _ fact269 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1292 : ¬(T1Space (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1293 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1294 : ¬(T2Space (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1295 : TopologyByExample.DSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1124 fact282 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1296 : TopologyByExample.WellFilteredSpace (sp23) :=
  propLogic14 _ _ _ Shared02.fact309 fact1199 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1297 : TopologyByExample.SoberSpace (sp23) :=
  propLogic14 _ _ _ Shared02.fact303 fact1198 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1298 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic5 _ _ _ fact278 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1299 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1125 fact283 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1300 : TopologyByExample.BSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1104 fact358 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1301 : TopologyByExample.CSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1123 fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1302 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1077 fact290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1303 : ¬(CompactSpace (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1304 : LocallyCompactSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1076 fact294 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1305 : PrespectralSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1105 fact297 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1306 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic5 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1307 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1308 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1309 : ¬(Finite (sp23)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1310 : ¬(Countable (sp23)) :=
  propLogic5 _ _ _ fact306 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1311 : FirstCountableTopology (sp23) :=
  propLogic14 _ _ _ Shared03.fact1113 fact309 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1312 : SecondCountableTopology (sp23) :=
  propLogic14 _ _ _ Shared03.fact1127 fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1313 : BaireSpace (sp23) :=
  propLogic14 _ _ _ Shared03.fact1099 fact1187 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1314 : T0Space (sp23) :=
  propLogic14 _ _ _ Shared03.fact1090 fact316 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1315 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic6 _ _ _ fact1263 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1316 : ¬(T1Space (sp20)) :=
  propLogic10 _ _ _ Shared03.fact840 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1317 : ¬(T1Space (sp6)) :=
  propLogic6 _ _ _ fact1316 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic10 _ _ _ Shared02.fact1001 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1319 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic6 _ _ _ fact1318 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1320 : ¬(T2Space (sp20)) :=
  propLogic10 _ _ _ Shared02.fact1017 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1321 : ¬(T2Space (sp6)) :=
  propLogic6 _ _ _ fact1320 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1322 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic6 _ _ _ fact1158 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic6 _ _ _ fact1160 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1324 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic6 _ _ _ fact1162 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic6 _ _ _ fact1271 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1326 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact533 fact1165 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic1 _ _ _ Shared03.fact1097 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic1 _ _ _ Shared03.fact1096 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact1109 fact1169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1330 : CompactSpace (sp20) :=
  propLogic14 _ _ _ Shared02.fact1205 fact397 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1331 : CompactSpace (sp6) :=
  propLogic15 _ _ _ Shared02.fact1204 fact1330 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1332 : LocallyCompactSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact1108 fact1172 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1333 : PrespectralSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact1106 fact1174 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1334 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic6 _ _ _ fact1176 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1335 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic5 _ _ _ fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1336 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic6 _ _ _ fact1335 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1337 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic10 _ _ _ Shared02.fact1021 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic6 _ _ _ fact1337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1339 : ¬(Finite (sp20)) :=
  propLogic10 _ _ _ Shared02.fact1000 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1340 : ¬(Finite (sp6)) :=
  propLogic6 _ _ _ fact1339 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1341 : ¬(Countable (sp6)) :=
  propLogic6 _ _ _ fact1181 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1342 : FirstCountableTopology (sp6) :=
  propLogic15 _ _ _ Shared03.fact529 fact1183 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1343 : SecondCountableTopology (sp6) :=
  propLogic15 _ _ _ Shared03.fact528 fact1185 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1344 : BaireSpace (sp6) :=
  propLogic15 _ _ _ Shared03.fact1100 fact1188 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1345 : T0Space (sp6) :=
  propLogic15 _ _ _ Shared03.fact543 fact1190 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp20)))
private theorem fact1346 : ¬(T1Space (sp48)) :=
  have _h2741 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h2742 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic4 _ _ _ Shared01.fact789 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1347 : ¬(T1Space (sp18)) :=
  propLogic6 _ _ _ fact1346 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2747 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h2748 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic47 _ _ _ Shared01.fact811 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1349 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic6 _ _ _ fact1348 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1350 : ¬(T2Space (sp48)) :=
  have _h2753 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h2754 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic4 _ _ _ Shared01.fact820 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1351 : ¬(T2Space (sp18)) :=
  propLogic6 _ _ _ fact1350 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2759 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h2760 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic4 _ _ _ Shared01.fact825 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic6 _ _ _ fact1352 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1354 : ¬(Finite (sp48)) :=
  have _h2765 : Nonempty TopologyByExample.PosetTwoZeros := condition267
  have _h2766 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  propLogic4 _ _ _ Shared00.fact482 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1355 : ¬(Finite (sp18)) :=
  propLogic6 _ _ _ fact1354 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1356 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1357 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic1 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1358 : ¬(T2Space (sp12)) :=
  propLogic1 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1359 : CompactSpace (sp12) :=
  propLogic15 _ _ _ Shared00.fact511 Shared00.fact622 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1360 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic1 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1361 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic1 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1362 : ¬(Finite (sp12)) :=
  propLogic1 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1363 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic7 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1364 : ¬(T1Space (sp42)) :=
  have _h2786 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1365 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2789 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1366 : ¬(T2Space (sp42)) :=
  have _h2792 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1367 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic7 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1368 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic7 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1369 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic7 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1370 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic2 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1371 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic22 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1372 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic7 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1373 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic7 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1374 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic16 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1375 : ¬(CompactSpace (sp42)) :=
  propLogic7 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1376 : LocallyCompactSpace (sp42) :=
  propLogic16 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1377 : ¬(PrespectralSpace (sp42)) :=
  propLogic7 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1378 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic16 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1379 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic7 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1380 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2821 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1381 : ¬(Finite (sp42)) :=
  propLogic7 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1382 : ¬(Countable (sp42)) :=
  propLogic7 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1383 : FirstCountableTopology (sp42) :=
  propLogic16 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1384 : SecondCountableTopology (sp42) :=
  propLogic16 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1385 : BaireSpace (sp42) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1386 : T0Space (sp42) :=
  propLogic16 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1387 : TopologyByExample.TDSpace (sp62) :=
  propLogic14 _ _ _ Shared01.fact477 Shared03.fact837 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1388 : ¬(T1Space (sp62)) :=
  propLogic5 _ _ _ Shared03.fact840 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic5 _ _ _ Shared02.fact1001 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1390 : ¬(T2Space (sp62)) :=
  propLogic5 _ _ _ Shared02.fact1017 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1391 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic5 _ _ _ Shared03.fact824 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1392 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic5 _ _ _ Shared03.fact834 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1393 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic5 _ _ _ Shared03.fact835 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1394 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic10 _ _ _ Shared01.fact435 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1395 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic10 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1396 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic10 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1397 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic10 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1398 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic14 _ _ _ Shared01.fact458 Shared02.fact993 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1399 : ¬(CompactSpace (sp62)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1400 : LocallyCompactSpace (sp62) :=
  propLogic14 _ _ _ Shared01.fact469 Shared02.fact992 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1401 : ¬(PrespectralSpace (sp62)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1402 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic14 _ _ _ Shared01.fact454 Shared03.fact1211 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1403 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic5 _ _ _ Shared02.fact1021 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1405 : ¬(Finite (sp62)) :=
  propLogic5 _ _ _ Shared02.fact1000 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1406 : ¬(Countable (sp62)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1407 : FirstCountableTopology (sp62) :=
  propLogic14 _ _ _ Shared01.fact468 Shared03.fact827 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1408 : SecondCountableTopology (sp62) :=
  propLogic14 _ _ _ Shared01.fact474 Shared03.fact831 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1409 : BaireSpace (sp62) :=
  propLogic14 _ _ _ Shared01.fact448 Shared03.fact820 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1410 : T0Space (sp62) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact833 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1411 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic7 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1412 : Nonempty (sp51) := by
  have h2887 : Nonempty (ℝ × ℝ) := condition50
  let : Nonempty (ℝ × ℝ) := h2887
  have h2886 : Nonempty (sp51) := inferInstance
  exact h2886
private theorem fact1413 : ¬(T1Space (sp28)) :=
  have _h2888 : Nonempty (sp51) := condition1412
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2891 : Nonempty (sp51) := condition1412
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1415 : ¬(T2Space (sp28)) :=
  have _h2894 : Nonempty (sp51) := condition1412
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1416 : TopologyByExample.DSpace (sp28) :=
  propLogic16 _ _ fact546 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic7 _ _ fact547 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic7 _ _ fact548 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic2 _ _ fact549 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic22 _ _ _ fact550 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic7 _ _ fact551 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic7 _ _ fact552 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic16 _ _ fact553 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1424 : ¬(CompactSpace (sp28)) :=
  propLogic7 _ _ fact554 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1425 : LocallyCompactSpace (sp28) :=
  propLogic16 _ _ fact555 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1426 : ¬(PrespectralSpace (sp28)) :=
  propLogic7 _ _ fact556 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1427 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic16 _ _ fact557 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic7 _ _ fact558 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2923 : Nonempty (sp51) := condition1412
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1430 : ¬(Finite (sp28)) :=
  propLogic7 _ _ fact560 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1431 : ¬(Countable (sp28)) :=
  propLogic7 _ _ fact561 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1432 : FirstCountableTopology (sp28) :=
  propLogic16 _ _ fact562 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1433 : SecondCountableTopology (sp28) :=
  propLogic16 _ _ fact563 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1434 : BaireSpace (sp28) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1435 : T0Space (sp28) :=
  propLogic16 _ _ fact565 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1436 : TopologyByExample.TDSpace (sp56) :=
  propLogic16 _ _ fact590 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1437 : ¬(T1Space (sp56)) :=
  have _h2940 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2943 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1439 : ¬(T2Space (sp56)) :=
  have _h2946 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1440 : TopologyByExample.DSpace (sp56) :=
  propLogic16 _ _ fact594 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic7 _ _ fact595 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic7 _ _ fact596 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic2 _ _ fact597 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic22 _ _ _ fact598 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic7 _ _ fact599 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic7 _ _ fact600 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic16 _ _ fact601 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1448 : ¬(CompactSpace (sp56)) :=
  propLogic7 _ _ fact602 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1449 : LocallyCompactSpace (sp56) :=
  propLogic16 _ _ fact603 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1450 : ¬(PrespectralSpace (sp56)) :=
  propLogic7 _ _ fact604 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1451 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic16 _ _ fact605 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic7 _ _ fact606 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2975 : Nonempty (sp69) := condition640
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1454 : ¬(Finite (sp56)) :=
  propLogic7 _ _ fact608 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1455 : ¬(Countable (sp56)) :=
  propLogic7 _ _ fact609 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1456 : FirstCountableTopology (sp56) :=
  propLogic16 _ _ fact610 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1457 : SecondCountableTopology (sp56) :=
  propLogic16 _ _ fact611 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1458 : BaireSpace (sp56) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1459 : T0Space (sp56) :=
  propLogic16 _ _ fact613 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1460 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic5 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : ¬(T1Space (sp64)) :=
  propLogic5 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic5 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : ¬(T2Space (sp64)) :=
  propLogic5 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : TopologyByExample.DSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact463 Shared03.fact384 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact481 Shared03.fact386 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact476 Shared03.fact385 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic5 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic10 _ _ _ Shared01.fact473 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic10 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic10 _ _ _ Shared01.fact451 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1471 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact458 Shared03.fact180 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : ¬(CompactSpace (sp64)) :=
  propLogic10 _ _ _ Shared01.fact455 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1473 : LocallyCompactSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact469 Shared03.fact179 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1474 : ¬(PrespectralSpace (sp64)) :=
  propLogic10 _ _ _ Shared01.fact456 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1475 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact454 Shared03.fact388 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1476 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic10 _ _ _ Shared01.fact471 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic5 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1478 : ¬(Finite (sp64)) :=
  propLogic5 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1479 : ¬(Countable (sp64)) :=
  propLogic10 _ _ _ Shared01.fact461 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1480 : FirstCountableTopology (sp64) :=
  propLogic14 _ _ _ Shared01.fact468 Shared03.fact392 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1481 : SecondCountableTopology (sp64) :=
  propLogic14 _ _ _ Shared01.fact474 Shared03.fact391 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1482 : BaireSpace (sp64) :=
  propLogic14 _ _ _ Shared01.fact448 Shared03.fact387 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1483 : T0Space (sp64) :=
  propLogic14 _ _ _ Shared01.fact479 Shared03.fact240 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic40 _ _ fact614 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1485 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic40 _ _ fact619 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1486 : ¬(T1Space (sp22)) :=
  propLogic20 _ _ fact1485 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp22)))
private theorem fact1487 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic40 _ _ fact620 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1488 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic3 _ _ fact1487 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1489 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1490 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3052 : Nonempty (sp66) := condition615
  propLogic19 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1491 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic18 _ _ fact1490 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1492 : ¬(T2Space (sp22)) :=
  propLogic30 _ _ _ fact1489 fact1491 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1493 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic40 _ _ fact621 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1494 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic18 _ _ fact622 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1495 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact623 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1496 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic40 _ _ fact624 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1497 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic40 _ _ fact625 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1498 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic41 _ _ fact626 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1499 : CompactSpace (sp22) :=
  propLogic41 _ _ fact627 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1500 : LocallyCompactSpace (sp22) :=
  propLogic41 _ _ fact628 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1501 : ¬(PrespectralSpace (sp22)) :=
  propLogic40 _ _ fact629 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1502 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic41 _ _ fact630 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic40 _ _ fact631 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1504 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic30 _ _ _ fact1500 fact1501 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp22)))
private theorem fact1505 : ¬(Finite (sp22)) :=
  propLogic40 _ _ fact633 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1506 : ¬(Countable (sp22)) :=
  propLogic40 _ _ fact634 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1507 : FirstCountableTopology (sp22) :=
  propLogic41 _ _ fact635 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1508 : SecondCountableTopology (sp22) :=
  propLogic41 _ _ fact636 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1509 : BaireSpace (sp22) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1510 : T0Space (sp22) :=
  propLogic41 _ _ fact638 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1511 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1083 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1512 : ¬(T1Space (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1085 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1513 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1078 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1514 : ¬(T2Space (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1086 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1515 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic17 _ _ _ Shared03.fact1214 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1516 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ _ Shared03.fact1226 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1517 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ _ Shared03.fact1222 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1518 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1061 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1519 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic43 _ _ _ fact672 Shared03.fact1219 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1520 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1293 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1521 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1294 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1522 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic43 _ _ _ Shared02.fact1073 Shared01.fact1297 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1523 : ¬(CompactSpace (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1068 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1524 : LocallyCompactSpace (sp5) :=
  propLogic43 _ _ _ Shared02.fact1079 Shared01.fact1300 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1525 : PrespectralSpace (sp5) :=
  propLogic43 _ _ _ Shared02.fact1070 Shared01.fact1296 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1526 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic43 _ _ _ Shared02.fact1067 Shared03.fact1212 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1527 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1080 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1528 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1087 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1529 : ¬(Finite (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1075 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1530 : ¬(Countable (sp5)) :=
  propLogic4 _ _ _ Shared02.fact1074 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1531 : FirstCountableTopology (sp5) :=
  propLogic43 _ _ _ Shared02.fact1077 Shared03.fact1216 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1532 : SecondCountableTopology (sp5) :=
  propLogic43 _ _ _ Shared02.fact1081 Shared02.fact1217 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1533 : BaireSpace (sp47) :=
  propLogic43 _ _ _ Shared03.fact1099 Shared00.fact509 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1534 : BaireSpace (sp5) :=
  propLogic43 _ _ _ fact1533 Shared03.fact1208 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1535 : T0Space (sp5) :=
  propLogic43 _ _ _ Shared02.fact1084 Shared03.fact1224 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1536 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic4 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1537 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic5 _ _ _ fact1536 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1538 : ¬(T1Space (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1539 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1540 : ¬(T2Space (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1541 : TopologyByExample.DSpace (sp37) :=
  propLogic43 _ _ _ Shared00.fact506 Shared02.fact1240 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1542 : TopologyByExample.DSpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1124 fact1541 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1543 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic43 _ _ _ Shared00.fact508 Shared02.fact1249 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1544 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic14 _ _ _ Shared02.fact309 fact1543 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1545 : TopologyByExample.SoberSpace (sp37) :=
  propLogic43 _ _ _ Shared00.fact507 Shared02.fact1245 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1546 : TopologyByExample.SoberSpace (sp16) :=
  propLogic14 _ _ _ Shared02.fact303 fact1545 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic4 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1548 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic5 _ _ _ fact1547 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1549 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic43 _ _ _ Shared00.fact521 Shared03.fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1550 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1125 fact1549 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1551 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact1097 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1552 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic5 _ _ _ fact1551 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1553 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic17 _ _ _ Shared03.fact1096 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1554 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic5 _ _ _ fact1553 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1555 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic43 _ _ _ Shared02.fact1072 Shared03.fact1109 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1556 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1077 fact1555 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1557 : ¬(CompactSpace (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1558 : LocallyCompactSpace (sp37) :=
  propLogic43 _ _ _ Shared02.fact1071 Shared03.fact1108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1559 : LocallyCompactSpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1076 fact1558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1560 : PrespectralSpace (sp37) :=
  propLogic43 _ _ _ Shared02.fact1069 Shared03.fact1106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1561 : PrespectralSpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1105 fact1560 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1562 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic43 _ _ _ Shared02.fact1066 Shared03.fact519 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1067 fact1562 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1566 : ¬(Finite (sp16)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1567 : ¬(Countable (sp37)) :=
  propLogic4 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1568 : ¬(Countable (sp16)) :=
  propLogic5 _ _ _ fact1567 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1569 : FirstCountableTopology (sp37) :=
  propLogic43 _ _ _ Shared02.fact1076 Shared03.fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1570 : FirstCountableTopology (sp16) :=
  propLogic14 _ _ _ Shared03.fact1113 fact1569 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1571 : SecondCountableTopology (sp37) :=
  propLogic43 _ _ _ Shared02.fact1058 Shared03.fact528 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1572 : SecondCountableTopology (sp16) :=
  propLogic14 _ _ _ Shared03.fact1127 fact1571 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1573 : BaireSpace (sp37) :=
  propLogic43 _ _ _ Shared00.fact509 Shared03.fact1100 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1574 : BaireSpace (sp16) :=
  propLogic14 _ _ _ Shared03.fact1099 fact1573 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1575 : T0Space (sp37) :=
  propLogic43 _ _ _ Shared02.fact1057 Shared03.fact543 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1576 : T0Space (sp16) :=
  propLogic14 _ _ _ Shared03.fact1090 fact1575 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact1577 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic10 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic5 _ _ _ fact1577 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1579 : ¬(T1Space (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1134 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1580 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1119 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1581 : ¬(T2Space (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1139 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1582 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic5 _ _ _ Shared03.fact824 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1583 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic5 _ _ _ fact1582 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1584 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic5 _ _ _ Shared03.fact834 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1585 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic5 _ _ _ fact1584 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1586 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic5 _ _ _ Shared03.fact835 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1587 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic5 _ _ _ fact1586 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1588 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic10 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic5 _ _ _ fact1588 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1590 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic14 _ _ _ Shared00.fact521 Shared03.fact1218 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1591 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1125 fact1590 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1592 : TopologyByExample.BSpace (sp41) :=
  propLogic14 _ _ _ Shared02.fact1062 Shared01.fact357 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1593 : TopologyByExample.BSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1104 fact1592 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1594 : TopologyByExample.CSpace (sp41) :=
  propLogic14 _ _ _ Shared02.fact1064 Shared01.fact359 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1595 : TopologyByExample.CSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1123 fact1594 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1596 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic14 _ _ _ Shared02.fact1072 Shared02.fact993 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1597 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1077 fact1596 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1598 : ¬(CompactSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1599 : LocallyCompactSpace (sp41) :=
  propLogic14 _ _ _ Shared02.fact1071 Shared02.fact992 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : LocallyCompactSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1076 fact1599 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1601 : PrespectralSpace (sp41) :=
  propLogic14 _ _ _ Shared02.fact1069 Shared01.fact363 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : PrespectralSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1105 fact1601 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1603 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic14 _ _ _ Shared02.fact1066 Shared03.fact1211 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1067 fact1603 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1605 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1084 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1606 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1607 : ¬(Finite (sp19)) :=
  propLogic10 _ _ _ Shared03.fact1111 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1608 : ¬(Countable (sp41)) :=
  propLogic10 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : ¬(Countable (sp19)) :=
  propLogic5 _ _ _ fact1608 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1610 : FirstCountableTopology (sp41) :=
  propLogic14 _ _ _ Shared02.fact1076 Shared03.fact827 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1611 : FirstCountableTopology (sp19) :=
  propLogic14 _ _ _ Shared03.fact1113 fact1610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1612 : SecondCountableTopology (sp41) :=
  propLogic14 _ _ _ Shared02.fact1058 Shared03.fact831 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1613 : SecondCountableTopology (sp19) :=
  propLogic14 _ _ _ Shared03.fact1127 fact1612 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1614 : BaireSpace (sp41) :=
  propLogic14 _ _ _ Shared00.fact509 Shared03.fact820 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1615 : BaireSpace (sp19) :=
  propLogic14 _ _ _ Shared03.fact1099 fact1614 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1616 : T0Space (sp41) :=
  propLogic14 _ _ _ Shared02.fact1057 Shared03.fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1617 : T0Space (sp19) :=
  propLogic14 _ _ _ Shared03.fact1090 fact1616 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1618 : TopologyByExample.DSpace (sp47) :=
  propLogic43 _ _ _ Shared03.fact1124 Shared00.fact506 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1619 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic43 _ _ _ Shared02.fact309 Shared00.fact508 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1620 : TopologyByExample.SoberSpace (sp47) :=
  propLogic43 _ _ _ Shared02.fact303 Shared00.fact507 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1621 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic7 _ _ fact730 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1622 : Nonempty (sp31) := by
  have h3316 : Nonempty TopologyByExample.PowerNatScottSpace := condition268
  let : Nonempty TopologyByExample.PowerNatScottSpace := h3316
  have h3315 : Nonempty (sp31) := inferInstance
  exact h3315
private theorem fact1623 : ¬(T1Space (sp13)) :=
  have _h3317 : Nonempty (sp31) := condition1622
  propLogic19 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1624 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3320 : Nonempty (sp31) := condition1622
  propLogic19 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1625 : ¬(T2Space (sp13)) :=
  have _h3323 : Nonempty (sp31) := condition1622
  propLogic19 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1626 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic7 _ _ fact734 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1627 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic7 _ _ fact735 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1628 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic7 _ _ fact736 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1629 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic2 _ _ fact737 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1630 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic22 _ _ _ fact738 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1631 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic7 _ _ fact739 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1632 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic7 _ _ fact740 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1633 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic16 _ _ fact741 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1634 : CompactSpace (sp13) :=
  propLogic16 _ _ fact742 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1635 : LocallyCompactSpace (sp13) :=
  propLogic16 _ _ fact743 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1636 : PrespectralSpace (sp13) :=
  propLogic16 _ _ fact744 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1637 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic16 _ _ fact745 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1638 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic7 _ _ fact746 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1639 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3352 : Nonempty (sp31) := condition1622
  propLogic19 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1640 : ¬(Finite (sp13)) :=
  propLogic7 _ _ fact748 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1641 : ¬(Countable (sp13)) :=
  propLogic7 _ _ fact749 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1642 : FirstCountableTopology (sp13) :=
  propLogic16 _ _ fact750 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1643 : SecondCountableTopology (sp13) :=
  propLogic16 _ _ fact751 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1644 : BaireSpace (sp13) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1645 : T0Space (sp13) :=
  propLogic16 _ _ fact753 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1646 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic10 _ _ _ Shared02.fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1647 : ¬(T1Space (sp15)) :=
  propLogic10 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1648 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic10 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1649 : ¬(T2Space (sp15)) :=
  propLogic10 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1650 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic5 _ _ _ Shared03.fact1214 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1651 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic5 _ _ _ Shared03.fact1226 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1652 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic5 _ _ _ Shared03.fact1222 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1653 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic10 _ _ _ Shared02.fact1060 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1654 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic14 _ _ _ Shared00.fact521 Shared03.fact1219 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1655 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic5 _ _ _ Shared01.fact1293 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1656 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic5 _ _ _ Shared01.fact1294 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1657 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic14 _ _ _ Shared02.fact1072 Shared01.fact1297 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1658 : CompactSpace (sp15) :=
  propLogic14 _ _ _ Shared00.fact511 Shared02.fact1206 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1659 : LocallyCompactSpace (sp15) :=
  propLogic14 _ _ _ Shared02.fact1071 Shared01.fact1300 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1660 : PrespectralSpace (sp15) :=
  propLogic14 _ _ _ Shared02.fact1069 Shared01.fact1296 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1661 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic14 _ _ _ Shared02.fact1066 Shared03.fact1212 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1662 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic10 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1663 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic10 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1664 : ¬(Finite (sp15)) :=
  propLogic10 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1665 : ¬(Countable (sp15)) :=
  propLogic10 _ _ _ Shared02.fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1666 : FirstCountableTopology (sp15) :=
  propLogic14 _ _ _ Shared02.fact1076 Shared03.fact1216 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1667 : SecondCountableTopology (sp15) :=
  propLogic14 _ _ _ Shared02.fact1058 Shared02.fact1217 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1668 : BaireSpace (sp15) :=
  propLogic14 _ _ _ Shared00.fact509 Shared03.fact1208 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1669 : T0Space (sp15) :=
  propLogic14 _ _ _ Shared02.fact1057 Shared03.fact1224 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1670 : ¬(T1Space (sp37)) :=
  propLogic4 _ _ _ Shared00.fact517 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1671 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic4 _ _ _ Shared00.fact519 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1672 : ¬(T2Space (sp37)) :=
  propLogic4 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1673 : CompactSpace (sp37) :=
  propLogic43 _ _ _ Shared00.fact511 Shared02.fact1204 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic4 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic4 _ _ _ Shared00.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1676 : ¬(Finite (sp37)) :=
  propLogic4 _ _ _ Shared00.fact514 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1677 : ¬(T1Space (sp41)) :=
  propLogic5 _ _ _ Shared03.fact840 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1678 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic5 _ _ _ Shared02.fact1001 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1679 : ¬(T2Space (sp41)) :=
  propLogic5 _ _ _ Shared02.fact1017 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1680 : CompactSpace (sp41) :=
  propLogic14 _ _ _ Shared00.fact511 Shared02.fact1205 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1681 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic10 _ _ _ Shared00.fact520 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1682 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic5 _ _ _ Shared02.fact1021 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1683 : ¬(Finite (sp41)) :=
  propLogic5 _ _ _ Shared02.fact1000 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact11) (dec_false fact12) (dec_true fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact23, realises30⟩
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact47, realises61⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact48, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact48) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_true fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact74, realises78⟩
-- 00000000000101010000000: sum(plane, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43008 : Nat).testBit i.val) :=
  Core.mk_realises 43008 (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43008 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact98, realises90⟩
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_true fact110) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact122, realises91⟩
-- 00001000000101010000000: sum(plane, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43024 : Nat).testBit i.val) :=
  Core.mk_realises 43024 (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43024 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact146, realises92⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_true fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact170, realises93⟩
-- 10000000000101010000100: sum(plane, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness280 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises280 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  Core.mk_realises 1091585 (dec_true fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_true fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact194, realises280⟩
-- 00000000011111110000100: sum(power-nat-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness311 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises311 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  Core.mk_realises 1113600 (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_true fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_false fact216) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow311 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact218, realises311⟩
-- 10001000000101000000110: sum(plane, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness342 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises342 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  Core.mk_realises 3155985 (dec_true fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow342 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact242, realises342⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_true fact263) (dec_true fact264) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact266, realises343⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact280, fact285, fact287, fact289, fact292, fact293, fact296, fact299, fact302, fact303, fact304, fact305, fact308, fact311, fact314, fact315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact280) (dec_true fact285) (dec_false fact287) (dec_false fact289) (dec_true fact292) (dec_false fact293) (dec_true fact296) (dec_true fact299) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact308) (dec_true fact311) (dec_true fact314) (dec_false fact315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact318, realises360⟩
-- 00000000011101100000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness361 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises361 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  Core.mk_realises 3173888 (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact328) (dec_true fact329) (dec_true fact330) (dec_false fact331) (dec_true fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow361 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact342, realises361⟩
-- 00000000111101100000110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness362 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact344, fact345, fact346, fact347, fact349, fact351, fact353, fact355, fact357, fact360, fact362, fact364, fact365, fact367, fact369, fact371, fact372, fact373, fact374, fact376, fact378, fact380, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises362 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  Core.mk_realises 3174144 (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_false fact355) (dec_true fact357) (dec_true fact360) (dec_true fact362) (dec_true fact364) (dec_false fact365) (dec_true fact367) (dec_true fact369) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact376) (dec_true fact378) (dec_true fact380) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow362 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact384, realises362⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact399, fact400, fact401, fact402, fact405, fact406, fact407, fact408, fact409, fact410, fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_false fact402) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_true fact410) (dec_false fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact412, realises368⟩
-- 00000000011111100000110: sum(power-nat-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness369 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises369 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  Core.mk_realises 3177984 (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_true fact423) (dec_true fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow369 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact436, realises369⟩
-- 00000000111111100000110: sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness370 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact343, fact437, fact438, fact439, fact348, fact350, fact352, fact354, fact356, fact359, fact361, fact363, fact440, fact366, fact368, fact370, fact441, fact442, fact443, fact375, fact377, fact379, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises370 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  Core.mk_realises 3178240 (dec_false fact343) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact348) (dec_false fact350) (dec_false fact352) (dec_false fact354) (dec_true fact356) (dec_true fact359) (dec_true fact361) (dec_true fact363) (dec_true fact440) (dec_true fact366) (dec_true fact368) (dec_false fact370) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact375) (dec_true fact377) (dec_true fact379) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact383, realises370⟩
-- 00001110000000010000110: sum(rationals, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness376 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) := ⟨fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises376 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  Core.mk_realises 3178608 (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_true fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow376 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, fact467, realises376⟩
-- 00001110000010010000110: open-extension(sum(rationals, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness384 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) := ⟨fact468, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises384 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  Core.mk_realises 3182704 (dec_false fact468) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_false fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow384 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))), inferInstance, fact493, realises384⟩
-- 00000000000101010000110: sum(plane, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness387 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises387 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  Core.mk_realises 3188736 (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_true fact515) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow387 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact517, realises387⟩
-- 10000000000101010000110: sum(plane, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness388 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises388 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  Core.mk_realises 3188737 (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_true fact539) (dec_false fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow388 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact541, realises388⟩
-- 00001000000101010000110: sum(plane, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness389 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises389 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  Core.mk_realises 3188752 (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_true fact563) (dec_false fact564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow389 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact565, realises389⟩
-- 10001000000101010000110: sum(plane, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness390 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises390 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  Core.mk_realises 3188753 (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_true fact587) (dec_false fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow390 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact589, realises390⟩
-- 11001000000101010000110: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness391 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises391 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  Core.mk_realises 3188755 (dec_true fact590) (dec_true fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_true fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow391 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact613, realises391⟩
-- 00000000000111010000110: open-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness395 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact614, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises395 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  Core.mk_realises 3192832 (dec_false fact614) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_true fact627) (dec_true fact628) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_true fact636) (dec_false fact637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow395 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact638, realises395⟩
-- 10001000000111010000110: open-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness398 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact639, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises398 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  Core.mk_realises 3192849 (dec_true fact639) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654) (dec_true fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_true fact661) (dec_false fact662)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow398 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact663, realises398⟩
-- 00000000100101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness408 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises408 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  Core.mk_realises 3205376 (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_false fact687)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact688, realises408⟩
-- 00000000111101110000110: sum(khalimsky-line, sum(power-nat-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness410 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact690, fact691, fact692, fact693, fact695, fact697, fact699, fact701, fact703, fact705, fact707, fact709, fact710, fact712, fact714, fact716, fact717, fact718, fact719, fact721, fact723, fact725, fact727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises410 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  Core.mk_realises 3206912 (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact695) (dec_false fact697) (dec_false fact699) (dec_false fact701) (dec_true fact703) (dec_true fact705) (dec_true fact707) (dec_true fact709) (dec_false fact710) (dec_true fact712) (dec_true fact714) (dec_true fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact721) (dec_true fact723) (dec_true fact725) (dec_false fact727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow410 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact729, realises410⟩
-- 00000000000111110000110: sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness411 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises411 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  Core.mk_realises 3209216 (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_true fact751) (dec_false fact752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow411 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact753, realises411⟩
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact777, realises416⟩
-- 00000000111111110000110: sum(power-nat-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness418 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact689, fact778, fact779, fact780, fact694, fact696, fact698, fact700, fact702, fact704, fact706, fact708, fact781, fact711, fact713, fact715, fact782, fact783, fact784, fact720, fact722, fact724, fact726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises418 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  Core.mk_realises 3211008 (dec_false fact689) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact694) (dec_false fact696) (dec_false fact698) (dec_false fact700) (dec_true fact702) (dec_true fact704) (dec_true fact706) (dec_true fact708) (dec_true fact781) (dec_true fact711) (dec_true fact713) (dec_true fact715) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact720) (dec_true fact722) (dec_true fact724) (dec_false fact726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow418 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact728, realises418⟩
-- 00000000111111100001110: sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness452 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact1166, Shared03.fact1169, Shared03.fact1158, Shared03.fact1171, Shared03.fact1154, Shared03.fact1172, Shared03.fact1165, Shared03.fact1142, Shared03.fact1161, Shared03.fact1144, Shared03.fact1148, Shared03.fact1152, Shared03.fact1150, Shared03.fact1159, Shared03.fact1151, Shared03.fact1149, fact785, Shared03.fact1175, fact786, Shared03.fact1153, Shared03.fact1155, Shared03.fact1162, Shared03.fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises452 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  Core.mk_realises 3702528 (dec_false Shared03.fact1166) (dec_false Shared03.fact1169) (dec_false Shared03.fact1158) (dec_false Shared03.fact1171) (dec_false Shared03.fact1154) (dec_false Shared03.fact1172) (dec_false Shared03.fact1165) (dec_false Shared03.fact1142) (dec_true Shared03.fact1161) (dec_true Shared03.fact1144) (dec_true Shared03.fact1148) (dec_true Shared03.fact1152) (dec_true Shared03.fact1150) (dec_true Shared03.fact1159) (dec_true Shared03.fact1151) (dec_false Shared03.fact1149) (dec_false fact785) (dec_false Shared03.fact1175) (dec_false fact786) (dec_true Shared03.fact1153) (dec_true Shared03.fact1155) (dec_true Shared03.fact1162) (dec_false Shared03.fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow452 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact1167, realises452⟩
-- 10000001111111100001110: sum(poset-two-zeros, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness453 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact787, fact788, fact789, fact790, Shared01.fact1225, fact791, fact792, fact793, Shared01.fact1226, fact794, fact795, fact796, fact797, fact798, fact799, Shared01.fact1223, fact800, fact801, fact802, Shared01.fact1224, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises453 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  Core.mk_realises 3702657 (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false Shared01.fact1225) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_true Shared01.fact1226) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_false Shared01.fact1223) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true Shared01.fact1224) (dec_true fact803) (dec_true fact804) (dec_false fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow453 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1227, realises453⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact807, fact809, fact810, fact811, fact813, fact815, fact817, fact819, fact821, fact823, fact825, fact827, fact829, fact831, fact833, fact835, fact837, fact838, fact840, fact842, fact844, fact846, fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true fact807) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact813) (dec_false fact815) (dec_false fact817) (dec_false fact819) (dec_false fact821) (dec_false fact823) (dec_false fact825) (dec_true fact827) (dec_false fact829) (dec_true fact831) (dec_false fact833) (dec_false fact835) (dec_false fact837) (dec_false fact838) (dec_false fact840) (dec_false fact842) (dec_false fact844) (dec_false fact846) (dec_true fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact849, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact806, fact850, fact851, fact852, fact812, fact814, fact816, fact818, fact820, fact822, fact824, fact826, fact828, fact830, fact832, fact834, fact836, fact853, fact839, fact841, fact843, fact845, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true fact806) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_true fact812) (dec_false fact814) (dec_false fact816) (dec_false fact818) (dec_false fact820) (dec_false fact822) (dec_false fact824) (dec_true fact826) (dec_false fact828) (dec_true fact830) (dec_false fact832) (dec_false fact834) (dec_false fact836) (dec_false fact853) (dec_false fact839) (dec_false fact841) (dec_false fact843) (dec_false fact845) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact848, realises530⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact878, realises580⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact879, fact880, fact882, fact886, fact887, fact881, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact905, fact906, fact907, fact903, fact908, fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact879) (dec_false fact880) (dec_false fact882) (dec_false fact886) (dec_true fact887) (dec_false fact881) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact903) (dec_false fact908) (dec_true fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact910, realises597⟩
-- 00000000000101010000001: sum(plane, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness609 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises609 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  Core.mk_realises 4237312 (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_true fact924) (dec_false fact925) (dec_true fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow609 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact934, realises609⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact935, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact935) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact959, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact983, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_true fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact1007, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact1008) (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1031, realises613⟩
-- 00001110000101010000001: sum(plane, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness614 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises614 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  Core.mk_realises 4237424 (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_true fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow614 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1055, realises614⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact1056, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact1056) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_true fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact1080, realises625⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1104, realises757⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1128, realises826⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1129, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1129) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_false fact1142) (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1153, realises906⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1154, fact1155, fact1156, fact1157, fact1159, fact1161, fact1163, fact1164, fact1166, fact1167, fact1168, fact1170, fact1171, fact1173, fact1175, fact1177, fact1178, fact1179, fact1180, fact1182, fact1184, fact1186, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1159) (dec_false fact1161) (dec_false fact1163) (dec_false fact1164) (dec_true fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1170) (dec_false fact1171) (dec_true fact1173) (dec_true fact1175) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1182) (dec_true fact1184) (dec_true fact1186) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1191, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1192, fact1193, fact1194, fact1195, fact1197, fact1201, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1197) (dec_true fact1201) (dec_true fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1221, realises935⟩
-- 00000000011101100000111: sum(khalimsky-line, sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness936 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1223, fact1224, fact1225, fact1226, fact1228, fact1230, fact1232, fact1234, fact1236, fact1238, fact1240, fact1242, fact1243, fact1245, fact1247, fact1249, fact1250, fact1251, fact1252, fact1254, fact1256, fact1258, fact1260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises936 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  Core.mk_realises 7368192 (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1228) (dec_false fact1230) (dec_false fact1232) (dec_false fact1234) (dec_false fact1236) (dec_true fact1238) (dec_true fact1240) (dec_true fact1242) (dec_false fact1243) (dec_true fact1245) (dec_true fact1247) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1254) (dec_true fact1256) (dec_true fact1258) (dec_true fact1260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow936 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1262, realises936⟩
-- 00000000111101100000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness937 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1272, fact1273, fact1275, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises937 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  Core.mk_realises 7368448 (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1272) (dec_true fact1273) (dec_true fact1275) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow937 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1290, realises937⟩
-- 00001110111101100000111: sum(khalimsky-line, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness938 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises938 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  Core.mk_realises 7368560 (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298) (dec_true fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow938 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1314, realises938⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1315, fact1317, fact1319, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1331, fact1332, fact1333, fact1334, fact1336, fact1338, fact1340, fact1341, fact1342, fact1343, fact1344⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1315) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_false fact1334) (dec_false fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_true fact1343) (dec_true fact1344)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1345, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact270, fact1347, fact1349, fact1351, fact1196, fact1200, fact1202, fact279, fact284, fact286, fact288, fact291, fact398, fact295, fact298, fact301, fact404, fact1353, fact1355, fact307, fact310, fact313, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false fact270) (dec_false fact1347) (dec_false fact1349) (dec_false fact1351) (dec_true fact1196) (dec_true fact1200) (dec_true fact1202) (dec_false fact279) (dec_true fact284) (dec_false fact286) (dec_false fact288) (dec_true fact291) (dec_true fact398) (dec_true fact295) (dec_true fact298) (dec_false fact301) (dec_false fact404) (dec_false fact1353) (dec_false fact1355) (dec_false fact307) (dec_true fact310) (dec_true fact313) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact317, realises947⟩
-- 00000000011111100000111: sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness948 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1222, fact1356, fact1357, fact1358, fact1227, fact1229, fact1231, fact1233, fact1235, fact1237, fact1239, fact1241, fact1359, fact1244, fact1246, fact1248, fact1360, fact1361, fact1362, fact1253, fact1255, fact1257, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises948 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  Core.mk_realises 7372288 (dec_false fact1222) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1227) (dec_false fact1229) (dec_false fact1231) (dec_false fact1233) (dec_false fact1235) (dec_true fact1237) (dec_true fact1239) (dec_true fact1241) (dec_true fact1359) (dec_true fact1244) (dec_true fact1246) (dec_false fact1248) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1253) (dec_true fact1255) (dec_true fact1257) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow948 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1261, realises948⟩
-- 00000000111111100000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness949 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1263, fact1316, fact1318, fact1320, fact1158, fact1160, fact1162, fact1271, fact1165, fact1274, fact1276, fact1169, fact1330, fact1172, fact1174, fact1176, fact1335, fact1337, fact1339, fact1181, fact1183, fact1185, fact1188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises949 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  Core.mk_realises 7372544 (dec_false fact1263) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1158) (dec_false fact1160) (dec_false fact1162) (dec_false fact1271) (dec_true fact1165) (dec_true fact1274) (dec_true fact1276) (dec_true fact1169) (dec_true fact1330) (dec_true fact1172) (dec_true fact1174) (dec_false fact1176) (dec_false fact1335) (dec_false fact1337) (dec_false fact1339) (dec_false fact1181) (dec_true fact1183) (dec_true fact1185) (dec_true fact1188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow949 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1190, realises949⟩
-- 00001110111111100000111: product(poset-two-zeros, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness950 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) := ⟨fact269, fact1346, fact1348, fact1350, fact282, fact1199, fact1198, fact278, fact283, fact358, fact281, fact290, fact397, fact294, fact297, fact300, fact403, fact1352, fact1354, fact306, fact309, fact312, fact1187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises950 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  Core.mk_realises 7372656 (dec_false fact269) (dec_false fact1346) (dec_false fact1348) (dec_false fact1350) (dec_true fact282) (dec_true fact1199) (dec_true fact1198) (dec_false fact278) (dec_true fact283) (dec_true fact358) (dec_true fact281) (dec_true fact290) (dec_true fact397) (dec_true fact294) (dec_true fact297) (dec_false fact300) (dec_false fact403) (dec_false fact1352) (dec_false fact1354) (dec_false fact306) (dec_true fact309) (dec_true fact312) (dec_true fact1187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow950 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)), inferInstance, fact316, realises950⟩
-- 00000000000101010000111: closed-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness966 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises966 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  Core.mk_realises 7383040 (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow966 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1386, realises966⟩
-- 10000000000101010000111: sum(plane, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness967 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises967 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  Core.mk_realises 7383041 (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_false fact1399) (dec_true fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_true fact1408) (dec_true fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow967 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1410, realises967⟩
-- 00001000000101010000111: closed-extension(sum(plane, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness968 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1411, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises968 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  Core.mk_realises 7383056 (dec_false fact1411) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_true fact1425) (dec_false fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow968 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1435, realises968⟩
-- 10001000000101010000111: closed-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness969 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises969 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  Core.mk_realises 7383057 (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow969 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1459, realises969⟩
-- 00001110000101010000111: sum(plane, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness970 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises970 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  Core.mk_realises 7383152 (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_true fact1473) (dec_false fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_true fact1481) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow970 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1483, realises970⟩
-- 00000000000111010000111: closed-extension(open-extension(sum(plane, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness978 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1484, fact1486, fact1488, fact1492, fact1485, fact1487, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises978 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  Core.mk_realises 7387136 (dec_false fact1484) (dec_false fact1486) (dec_false fact1488) (dec_false fact1492) (dec_false fact1485) (dec_false fact1487) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow978 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1510, realises978⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1523) (dec_true fact1524) (dec_true fact1525) (dec_true fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1535, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1537, fact1538, fact1539, fact1540, fact1542, fact1544, fact1546, fact1548, fact1550, fact1552, fact1554, fact1556, fact1557, fact1559, fact1561, fact1563, fact1564, fact1565, fact1566, fact1568, fact1570, fact1572, fact1574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1542) (dec_true fact1544) (dec_true fact1546) (dec_false fact1548) (dec_true fact1550) (dec_false fact1552) (dec_false fact1554) (dec_true fact1556) (dec_false fact1557) (dec_true fact1559) (dec_true fact1561) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1568) (dec_true fact1570) (dec_true fact1572) (dec_true fact1574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1576, realises997⟩
-- 00000000111101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness999 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1578, fact1579, fact1580, fact1581, fact1583, fact1585, fact1587, fact1589, fact1591, fact1593, fact1595, fact1597, fact1598, fact1600, fact1602, fact1604, fact1605, fact1606, fact1607, fact1609, fact1611, fact1613, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises999 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  Core.mk_realises 7401216 (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1583) (dec_false fact1585) (dec_false fact1587) (dec_false fact1589) (dec_true fact1591) (dec_true fact1593) (dec_true fact1595) (dec_true fact1597) (dec_false fact1598) (dec_true fact1600) (dec_true fact1602) (dec_true fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1609) (dec_true fact1611) (dec_true fact1613) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow999 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1617, realises999⟩
-- 00001110111101110000111: sum(khalimsky-line, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1000 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) := ⟨Shared02.fact1083, Shared02.fact1085, Shared02.fact1078, Shared02.fact1086, fact1618, fact1619, fact1620, Shared02.fact1061, fact672, Shared02.fact1063, Shared02.fact1065, Shared02.fact1073, Shared02.fact1068, Shared02.fact1079, Shared02.fact1070, Shared02.fact1067, Shared02.fact1080, Shared02.fact1087, Shared02.fact1075, Shared02.fact1074, Shared02.fact1077, Shared02.fact1081, fact1533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1000 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  Core.mk_realises 7401328 (dec_false Shared02.fact1083) (dec_false Shared02.fact1085) (dec_false Shared02.fact1078) (dec_false Shared02.fact1086) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_false Shared02.fact1061) (dec_true fact672) (dec_true Shared02.fact1063) (dec_true Shared02.fact1065) (dec_true Shared02.fact1073) (dec_false Shared02.fact1068) (dec_true Shared02.fact1079) (dec_true Shared02.fact1070) (dec_true Shared02.fact1067) (dec_false Shared02.fact1080) (dec_false Shared02.fact1087) (dec_false Shared02.fact1075) (dec_false Shared02.fact1074) (dec_true Shared02.fact1077) (dec_true Shared02.fact1081) (dec_true fact1533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1000 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared02.fact1084, realises1000⟩
-- 00000000000111110000111: closed-extension(sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1001 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1621, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1001 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  Core.mk_realises 7403520 (dec_false fact1621) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1001 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1645, realises1001⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_false fact1655) (dec_false fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1669, realises1007⟩
-- 00001110100111110000111: sum(power-nat-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1008 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1536, fact1670, fact1671, fact1672, fact1541, fact1543, fact1545, fact1547, fact1549, fact1551, fact1553, fact1555, fact1673, fact1558, fact1560, fact1562, fact1674, fact1675, fact1676, fact1567, fact1569, fact1571, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1008 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  Core.mk_realises 7403888 (dec_false fact1536) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1541) (dec_true fact1543) (dec_true fact1545) (dec_false fact1547) (dec_true fact1549) (dec_false fact1551) (dec_false fact1553) (dec_true fact1555) (dec_true fact1673) (dec_true fact1558) (dec_true fact1560) (dec_true fact1562) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1567) (dec_true fact1569) (dec_true fact1571) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1008 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1575, realises1008⟩
-- 00000000111111110000111: sum(power-nat-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1010 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1577, fact1677, fact1678, fact1679, fact1582, fact1584, fact1586, fact1588, fact1590, fact1592, fact1594, fact1596, fact1680, fact1599, fact1601, fact1603, fact1681, fact1682, fact1683, fact1608, fact1610, fact1612, fact1614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1010 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  Core.mk_realises 7405312 (dec_false fact1577) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1582) (dec_false fact1584) (dec_false fact1586) (dec_false fact1588) (dec_true fact1590) (dec_true fact1592) (dec_true fact1594) (dec_true fact1596) (dec_true fact1680) (dec_true fact1599) (dec_true fact1601) (dec_true fact1603) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1608) (dec_true fact1610) (dec_true fact1612) (dec_true fact1614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1010 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1616, realises1010⟩
-- 00001110111111110000111: power-nat-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1011 : (¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T1Space TopologyByExample.PowerNatScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T2Space TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (CompactSpace TopologyByExample.PowerNatScottSpace) ∧ (LocallyCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (PrespectralSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(Finite TopologyByExample.PowerNatScottSpace)) ∧ (¬(Countable TopologyByExample.PowerNatScottSpace)) ∧ (FirstCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (SecondCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (BaireSpace TopologyByExample.PowerNatScottSpace) := ⟨Shared02.fact1082, Shared00.fact517, Shared00.fact519, Shared00.fact522, Shared00.fact506, Shared00.fact508, Shared00.fact507, Shared02.fact1060, Shared00.fact521, Shared02.fact1062, Shared02.fact1064, Shared02.fact1072, Shared00.fact511, Shared02.fact1071, Shared02.fact1069, Shared02.fact1066, Shared00.fact520, Shared00.fact524, Shared00.fact514, Shared02.fact1059, Shared02.fact1076, Shared02.fact1058, Shared00.fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1011 : Core.studyRow (TopologyByExample.PowerNatScottSpace) = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  Core.mk_realises 7405424 (dec_false Shared02.fact1082) (dec_false Shared00.fact517) (dec_false Shared00.fact519) (dec_false Shared00.fact522) (dec_true Shared00.fact506) (dec_true Shared00.fact508) (dec_true Shared00.fact507) (dec_false Shared02.fact1060) (dec_true Shared00.fact521) (dec_true Shared02.fact1062) (dec_true Shared02.fact1064) (dec_true Shared02.fact1072) (dec_true Shared00.fact511) (dec_true Shared02.fact1071) (dec_true Shared02.fact1069) (dec_true Shared02.fact1066) (dec_false Shared00.fact520) (dec_false Shared00.fact524) (dec_false Shared00.fact514) (dec_false Shared02.fact1059) (dec_true Shared02.fact1076) (dec_true Shared02.fact1058) (dec_true Shared00.fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1011 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PowerNatScottSpace), inferInstance, Shared02.fact1057, realises1011⟩
-- 00001110111111100001111: product(poset-two-zeros, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1055 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact235, Shared03.fact864, Shared03.fact858, Shared03.fact865, Shared03.fact854, Shared03.fact866, Shared03.fact863, Shared03.fact844, Shared03.fact859, Shared03.fact846, Shared03.fact850, Shared03.fact181, Shared03.fact166, Shared03.fact213, Shared03.fact852, Shared03.fact160, Shared03.fact218, Shared03.fact867, Shared03.fact855, Shared03.fact193, Shared03.fact857, Shared03.fact861, Shared03.fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1055 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  Core.mk_realises 7896944 (dec_false Shared03.fact235) (dec_false Shared03.fact864) (dec_false Shared03.fact858) (dec_false Shared03.fact865) (dec_true Shared03.fact854) (dec_true Shared03.fact866) (dec_true Shared03.fact863) (dec_false Shared03.fact844) (dec_true Shared03.fact859) (dec_true Shared03.fact846) (dec_true Shared03.fact850) (dec_true Shared03.fact181) (dec_true Shared03.fact166) (dec_true Shared03.fact213) (dec_true Shared03.fact852) (dec_false Shared03.fact160) (dec_false Shared03.fact218) (dec_false Shared03.fact867) (dec_false Shared03.fact855) (dec_true Shared03.fact193) (dec_true Shared03.fact857) (dec_true Shared03.fact861) (dec_true Shared03.fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1055 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact241, realises1055⟩
-- 10001111111111100001111: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1057 : (TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros) ∧ (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.DSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros) ∧ (AlexandrovDiscrete TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.BSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (PrespectralSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(Finite TopologyByExample.PosetTwoZeros)) ∧ (Countable TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (SecondCountableTopology TopologyByExample.PosetTwoZeros) ∧ (BaireSpace TopologyByExample.PosetTwoZeros) := ⟨Shared01.fact783, Shared01.fact789, Shared01.fact811, Shared01.fact820, Shared03.fact853, Shared00.fact497, Shared03.fact862, Shared03.fact174, Shared03.fact1199, Shared03.fact845, Shared03.fact849, Shared03.fact176, Shared03.fact163, Shared03.fact175, Shared03.fact851, Shared03.fact157, Shared03.fact217, Shared01.fact825, Shared00.fact482, Shared03.fact191, Shared03.fact856, Shared03.fact860, Shared03.fact847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1057 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  Core.mk_realises 7897073 (dec_true Shared01.fact783) (dec_false Shared01.fact789) (dec_false Shared01.fact811) (dec_false Shared01.fact820) (dec_true Shared03.fact853) (dec_true Shared00.fact497) (dec_true Shared03.fact862) (dec_true Shared03.fact174) (dec_true Shared03.fact1199) (dec_true Shared03.fact845) (dec_true Shared03.fact849) (dec_true Shared03.fact176) (dec_true Shared03.fact163) (dec_true Shared03.fact175) (dec_true Shared03.fact851) (dec_false Shared03.fact157) (dec_false Shared03.fact217) (dec_false Shared01.fact825) (dec_false Shared00.fact482) (dec_true Shared03.fact191) (dec_true Shared03.fact856) (dec_true Shared03.fact860) (dec_true Shared03.fact847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1057 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PosetTwoZeros), inferInstance, Shared03.fact239, realises1057⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
