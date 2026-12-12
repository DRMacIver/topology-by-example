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
public import TopologyByExample.Spaces.DiscreteReals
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
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.DensePointMetacompact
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
import TopologyByExample.Theorems.ParticularPointTopologies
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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp1 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp2 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp3 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp4 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp9 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp10 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp12 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp17 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp26 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp27 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp30 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp32 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := (ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp34 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp38 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp41 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp42 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp44 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp46 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp47 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp48 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp54 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp56 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp57 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp58 := (ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp59 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (ℝ × ℝ) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TopologyByExample.TDSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact278 Shared02.fact605 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp26)) :=
  propLogic67 _ _ _ Shared02.fact611 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact595 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp26)) :=
  propLogic67 _ _ _ Shared02.fact615 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact269 Shared02.fact591 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact616 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact601 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic1 _ _ Shared03.fact254 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
private theorem fact12 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic88 _ _ fact11 fact11 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
private theorem fact13 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic66 _ _ _ fact12 Shared02.fact587 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(CompactSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic88 _ _ Shared03.fact254 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
private theorem fact16 : LocallyCompactSpace (sp26) :=
  propLogic66 _ _ _ fact15 Shared02.fact596 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(PrespectralSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact580 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(Finite (sp26)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(Countable (sp26)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : ¬(FirstCountableTopology (sp26)) :=
  propLogic67 _ _ _ Shared02.fact593 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : ¬(SecondCountableTopology (sp26)) :=
  propLogic67 _ _ _ Shared02.fact600 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact25 : ¬(BaireSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact577 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact26 : T0Space (sp26) :=
  propLogic66 _ _ _ Shared03.fact280 Shared02.fact606 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact27 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact246 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact28 : ¬(T1Space (sp58)) :=
  propLogic59 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact29 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact242 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact30 : ¬(T2Space (sp58)) :=
  propLogic59 _ _ _ Shared01.fact249 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact31 : TopologyByExample.DSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact269 Shared01.fact239 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact32 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact241 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact245 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact34 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic59 _ _ _ Shared01.fact228 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact35 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact232 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact231 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact38 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact236 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact39 : ¬(CompactSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact235 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact40 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact237 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact41 : ¬(PrespectralSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact238 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact42 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact262 Shared01.fact234 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact43 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact243 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact251 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact45 : ¬(Finite (sp58)) :=
  propLogic59 _ _ _ Shared01.fact240 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact46 : ¬(Countable (sp58)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact47 : ¬(FirstCountableTopology (sp58)) :=
  propLogic59 _ _ _ Shared01.fact227 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact48 : ¬(SecondCountableTopology (sp58)) :=
  propLogic59 _ _ _ Shared01.fact230 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact49 : ¬(BaireSpace (sp58)) :=
  propLogic59 _ _ _ Shared01.fact233 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact50 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared03.fact280 Shared01.fact247 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact51 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic36 _ _ fact27 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition52 : Nonempty ℝ := by
  have h108 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition53 : Nonempty (ℝ × ℝ) := by
  have h109 : Nonempty ℝ := condition52
  let : Nonempty ℝ := h109
  have h110 : Nonempty ℝ := condition52
  let : Nonempty ℝ := h110
  have h107 : Nonempty (ℝ × ℝ) := inferInstance
  exact h107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition54 : Nonempty (sp58) := by
  have h111 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h111
  have h106 : Nonempty (sp58) := inferInstance
  exact h106
private theorem fact55 : ¬(T1Space (sp31)) :=
  have _h112 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact56 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h115 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact57 : ¬(T2Space (sp31)) :=
  have _h118 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact58 : TopologyByExample.DSpace (sp31) :=
  propLogic37 _ _ fact31 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact59 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic36 _ _ fact32 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact60 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic36 _ _ fact33 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact61 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic36 _ _ fact34 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact62 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic36 _ _ fact35 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact63 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic36 _ _ fact36 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact64 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic36 _ _ fact37 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact65 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic36 _ _ fact38 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact66 : CompactSpace (sp31) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact67 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic36 _ _ fact40 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact68 : ¬(PrespectralSpace (sp31)) :=
  propLogic36 _ _ fact41 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact69 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic37 _ _ fact42 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact70 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic36 _ _ fact43 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact71 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h147 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact72 : ¬(Finite (sp31)) :=
  propLogic36 _ _ fact45 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact73 : ¬(Countable (sp31)) :=
  propLogic36 _ _ fact46 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact74 : ¬(FirstCountableTopology (sp31)) :=
  propLogic36 _ _ fact47 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact75 : ¬(SecondCountableTopology (sp31)) :=
  propLogic36 _ _ fact48 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact76 : ¬(BaireSpace (sp31)) :=
  propLogic36 _ _ fact49 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact77 : T0Space (sp31) :=
  propLogic37 _ _ fact50 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact78 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact653 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : ¬(T1Space (sp33)) :=
  propLogic67 _ _ _ Shared01.fact655 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact647 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : ¬(T2Space (sp33)) :=
  propLogic67 _ _ _ Shared01.fact656 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact644 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact83 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact657 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact652 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact85 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact86 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact87 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact88 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic66 _ _ _ fact12 Shared01.fact642 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact90 : ¬(CompactSpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact91 : LocallyCompactSpace (sp33) :=
  propLogic66 _ _ _ fact15 Shared01.fact648 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : ¬(PrespectralSpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact93 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic66 _ _ _ Shared03.fact262 Shared01.fact639 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact94 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : ¬(Finite (sp33)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact97 : ¬(Countable (sp33)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : ¬(FirstCountableTopology (sp33)) :=
  propLogic67 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact99 : ¬(SecondCountableTopology (sp33)) :=
  propLogic67 _ _ _ Shared01.fact651 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact100 : ¬(BaireSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact636 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact101 : T0Space (sp33) :=
  propLogic66 _ _ _ Shared03.fact280 Shared01.fact654 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact102 : TopologyByExample.TDSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact278 Shared03.fact489 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(T1Space (sp47)) :=
  propLogic67 _ _ _ Shared03.fact493 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact482 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(T2Space (sp47)) :=
  propLogic67 _ _ _ Shared03.fact495 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact476 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact496 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact488 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic66 _ _ _ fact12 Shared03.fact470 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(CompactSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : LocallyCompactSpace (sp47) :=
  propLogic66 _ _ _ fact15 Shared03.fact483 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(PrespectralSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact262 Shared03.fact463 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(Finite (sp47)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(Countable (sp47)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(FirstCountableTopology (sp47)) :=
  propLogic67 _ _ _ Shared03.fact480 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(SecondCountableTopology (sp47)) :=
  propLogic67 _ _ _ Shared03.fact487 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : ¬(BaireSpace (sp47)) :=
  propLogic67 _ _ _ Shared03.fact459 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : T0Space (sp47) :=
  propLogic66 _ _ _ Shared03.fact280 Shared03.fact491 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic67 _ _ _ Shared01.fact531 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact127 : ¬(T1Space (sp46)) :=
  propLogic67 _ _ _ Shared01.fact534 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic67 _ _ _ Shared01.fact525 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact129 : ¬(T2Space (sp46)) :=
  propLogic67 _ _ _ Shared01.fact535 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact130 : TopologyByExample.DSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact269 Shared01.fact522 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact131 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic67 _ _ _ Shared01.fact536 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic67 _ _ _ Shared01.fact530 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact133 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic66 _ _ _ fact12 Shared01.fact518 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(CompactSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : LocallyCompactSpace (sp46) :=
  propLogic66 _ _ _ fact15 Shared01.fact526 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(PrespectralSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact262 Shared01.fact515 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(Finite (sp46)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : ¬(Countable (sp46)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : ¬(FirstCountableTopology (sp46)) :=
  propLogic67 _ _ _ Shared01.fact524 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : ¬(SecondCountableTopology (sp46)) :=
  propLogic67 _ _ _ Shared01.fact529 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : ¬(BaireSpace (sp46)) :=
  propLogic67 _ _ _ Shared01.fact512 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : T0Space (sp46) :=
  propLogic66 _ _ _ Shared03.fact280 Shared01.fact532 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : TopologyByExample.TDSpace (sp27) :=
  propLogic64 _ _ _ Shared03.fact278 Shared02.fact305 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact151 : ¬(T1Space (sp27)) :=
  propLogic59 _ _ _ Shared02.fact308 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact152 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact295 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact153 : ¬(T2Space (sp27)) :=
  propLogic59 _ _ _ Shared02.fact309 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact154 : TopologyByExample.DSpace (sp27) :=
  propLogic64 _ _ _ Shared03.fact269 Shared02.fact290 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact155 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact310 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact156 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact303 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact157 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic59 _ _ _ Shared02.fact271 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact158 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact298 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact159 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact274 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact160 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact277 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact161 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic64 _ _ _ fact12 Shared02.fact285 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact162 : ¬(CompactSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact163 : LocallyCompactSpace (sp27) :=
  propLogic64 _ _ _ fact15 Shared02.fact296 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact164 : ¬(PrespectralSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact165 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic64 _ _ _ Shared03.fact262 Shared02.fact280 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact166 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact311 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact168 : ¬(Finite (sp27)) :=
  propLogic59 _ _ _ Shared02.fact292 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact169 : ¬(Countable (sp27)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact170 : ¬(FirstCountableTopology (sp27)) :=
  propLogic59 _ _ _ Shared02.fact293 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : ¬(SecondCountableTopology (sp27)) :=
  propLogic59 _ _ _ Shared02.fact300 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact172 : ¬(BaireSpace (sp27)) :=
  propLogic59 _ _ _ Shared02.fact276 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact173 : T0Space (sp27) :=
  propLogic64 _ _ _ Shared03.fact280 Shared02.fact307 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact174 : TopologyByExample.TDSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact605 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact175 : T1Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact281 Shared03.fact342 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact176 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact594 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact177 : ¬(T2Space (sp56)) :=
  propLogic59 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact178 : TopologyByExample.DSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact588 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact179 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact180 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact181 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic59 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact182 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact599 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact183 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact320 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact184 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact319 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact185 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic64 _ _ _ fact12 Shared03.fact333 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact186 : ¬(CompactSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact187 : LocallyCompactSpace (sp56) :=
  propLogic64 _ _ _ fact15 Shared03.fact332 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : ¬(PrespectralSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact262 Shared02.fact279 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : ¬(Finite (sp56)) :=
  propLogic59 _ _ _ Shared03.fact590 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : ¬(Countable (sp56)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : ¬(FirstCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared03.fact314 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : ¬(SecondCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : ¬(BaireSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact322 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact197 : T0Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact343 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact198 : TopologyByExample.TDSpace (sp28) :=
  propLogic37 _ _ fact174 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition199 : Nonempty (sp56) := by
  have h405 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h405
  have h404 : Nonempty (sp56) := inferInstance
  exact h404
private theorem fact200 : ¬(T1Space (sp28)) :=
  have _h406 : Nonempty (sp56) := condition199
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h409 : Nonempty (sp56) := condition199
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact202 : ¬(T2Space (sp28)) :=
  have _h412 : Nonempty (sp56) := condition199
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact203 : TopologyByExample.DSpace (sp28) :=
  propLogic37 _ _ fact178 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic36 _ _ fact179 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact205 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic36 _ _ fact180 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact206 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic36 _ _ fact181 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact207 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic36 _ _ fact182 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact208 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic36 _ _ fact183 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact209 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic36 _ _ fact184 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact210 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic37 _ _ fact185 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact211 : CompactSpace (sp28) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact212 : LocallyCompactSpace (sp28) :=
  propLogic37 _ _ fact187 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact213 : ¬(PrespectralSpace (sp28)) :=
  propLogic36 _ _ fact188 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact214 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic37 _ _ fact189 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic36 _ _ fact190 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h441 : Nonempty (sp56) := condition199
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact217 : ¬(Finite (sp28)) :=
  propLogic36 _ _ fact192 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact218 : ¬(Countable (sp28)) :=
  propLogic36 _ _ fact193 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact219 : ¬(FirstCountableTopology (sp28)) :=
  propLogic36 _ _ fact194 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact220 : ¬(SecondCountableTopology (sp28)) :=
  propLogic36 _ _ fact195 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact221 : ¬(BaireSpace (sp28)) :=
  propLogic36 _ _ fact196 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact222 : T0Space (sp28) :=
  propLogic37 _ _ fact197 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact223 : TopologyByExample.TDSpace (sp24) :=
  propLogic66 _ _ _ Shared03.fact278 Shared03.fact413 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact224 : ¬(T1Space (sp24)) :=
  propLogic67 _ _ _ Shared03.fact415 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic67 _ _ _ Shared03.fact406 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact226 : ¬(T2Space (sp24)) :=
  propLogic67 _ _ _ Shared03.fact416 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic67 _ _ _ Shared03.fact402 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic67 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic67 _ _ _ Shared03.fact410 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact231 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact232 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact234 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic66 _ _ _ fact12 Shared03.fact400 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : ¬(CompactSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact236 : LocallyCompactSpace (sp24) :=
  propLogic66 _ _ _ fact15 Shared03.fact407 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(PrespectralSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic66 _ _ _ Shared03.fact262 Shared03.fact393 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(Finite (sp24)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(Countable (sp24)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : SecondCountableTopology ℝ :=
  propLogic2 _ _ Shared03.fact253 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
private theorem fact244 : FirstCountableTopology ℝ :=
  propLogic1 _ _ fact243 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
private theorem fact245 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic88 _ _ fact244 fact244 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact246 : FirstCountableTopology (sp24) :=
  propLogic66 _ _ _ fact245 Shared03.fact405 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(SecondCountableTopology (sp24)) :=
  propLogic67 _ _ _ Shared03.fact409 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(BaireSpace (sp24)) :=
  propLogic67 _ _ _ Shared03.fact388 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : T0Space (sp24) :=
  propLogic66 _ _ _ Shared03.fact280 Shared03.fact414 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic68 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(T1Space (sp8)) :=
  propLogic68 _ _ _ Shared02.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic68 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(T2Space (sp8)) :=
  propLogic68 _ _ _ Shared02.fact402 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact402 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact410 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic68 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact408 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : TopologyByExample.BSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact507 Shared03.fact384 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : TopologyByExample.CSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact508 Shared03.fact390 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact520 Shared03.fact400 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : CompactSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact516 Shared03.fact395 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : LocallyCompactSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact509 Shared03.fact407 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : PrespectralSpace (sp8) :=
  propLogic66 _ _ _ Shared03.fact518 Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic66 _ _ _ Shared02.fact390 Shared03.fact393 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic68 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic68 _ _ _ Shared02.fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : ¬(Finite (sp8)) :=
  propLogic68 _ _ _ Shared02.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : ¬(Countable (sp8)) :=
  propLogic68 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact270 : FirstCountableTopology (sp8) :=
  propLogic66 _ _ _ Shared03.fact525 Shared03.fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : ¬(SecondCountableTopology (sp8)) :=
  propLogic67 _ _ _ Shared03.fact409 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : ¬(BaireSpace (sp8)) :=
  propLogic67 _ _ _ Shared03.fact388 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : T0Space (sp8) :=
  propLogic66 _ _ _ Shared03.fact500 Shared03.fact414 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : TopologyByExample.TDSpace (sp32) :=
  propLogic66 _ _ _ Shared03.fact278 Shared00.fact659 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact275 : ¬(T1Space (sp32)) :=
  propLogic67 _ _ _ Shared00.fact663 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic67 _ _ _ Shared00.fact651 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact277 : ¬(T2Space (sp32)) :=
  propLogic67 _ _ _ Shared00.fact665 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact278 : TopologyByExample.DSpace (sp32) :=
  propLogic66 _ _ _ Shared03.fact269 Shared00.fact642 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact279 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic67 _ _ _ Shared00.fact666 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic67 _ _ _ Shared00.fact658 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact281 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact285 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic66 _ _ _ fact12 Shared00.fact640 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact286 : ¬(CompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact287 : LocallyCompactSpace (sp32) :=
  propLogic66 _ _ _ fact15 Shared00.fact652 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact288 : ¬(PrespectralSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact289 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic67 _ _ _ Shared00.fact632 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact292 : ¬(Finite (sp32)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact293 : ¬(Countable (sp32)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact294 : FirstCountableTopology (sp32) :=
  propLogic66 _ _ _ fact245 Shared00.fact649 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact295 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic88 _ _ fact243 fact243 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
private theorem fact296 : SecondCountableTopology (sp32) :=
  propLogic66 _ _ _ fact295 Shared00.fact657 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact297 : ¬(BaireSpace (sp32)) :=
  propLogic67 _ _ _ Shared00.fact630 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact298 : T0Space (sp32) :=
  propLogic66 _ _ _ Shared03.fact280 Shared00.fact661 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact299 : TopologyByExample.TDSpace (sp38) :=
  propLogic66 _ _ _ Shared03.fact278 Shared02.fact368 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : T1Space (sp38) :=
  propLogic66 _ _ _ Shared03.fact281 Shared02.fact490 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact488 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : ¬(T2Space (sp38)) :=
  propLogic67 _ _ _ Shared02.fact492 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact303 : TopologyByExample.DSpace (sp38) :=
  propLogic66 _ _ _ Shared03.fact269 Shared02.fact341 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact304 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact376 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact364 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact306 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact307 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact308 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact309 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic66 _ _ _ fact12 Shared02.fact486 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact311 : ¬(CompactSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact312 : LocallyCompactSpace (sp38) :=
  propLogic66 _ _ _ fact15 Shared02.fact489 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact313 : ¬(PrespectralSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact314 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact334 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact317 : ¬(Finite (sp38)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact318 : ¬(Countable (sp38)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact319 : FirstCountableTopology (sp38) :=
  propLogic66 _ _ _ fact245 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact320 : SecondCountableTopology (sp38) :=
  propLogic66 _ _ _ fact295 Shared02.fact360 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact321 : ¬(BaireSpace (sp38)) :=
  propLogic67 _ _ _ Shared02.fact329 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact322 : T0Space (sp38) :=
  propLogic66 _ _ _ Shared03.fact280 Shared02.fact372 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic40 _ _ _ Shared00.fact1173 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact324 : ¬(T1Space (sp1)) :=
  propLogic38 _ _ _ Shared03.fact912 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact892 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact326 : ¬(T2Space (sp1)) :=
  propLogic38 _ _ _ Shared03.fact917 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact327 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact882 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact918 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact904 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact330 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic40 _ _ _ Shared00.fact1121 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact331 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic65 _ _ _ Shared03.fact900 Shared00.fact1163 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic40 _ _ _ Shared00.fact1122 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact333 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic40 _ _ _ Shared00.fact1133 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact334 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic65 _ _ _ Shared03.fact881 Shared00.fact1147 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact335 : ¬(CompactSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact874 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact336 : LocallyCompactSpace (sp1) :=
  propLogic65 _ _ _ Shared03.fact893 Shared00.fact1159 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact337 : PrespectralSpace (sp1) :=
  propLogic65 _ _ _ Shared03.fact878 Shared00.fact1142 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact338 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic40 _ _ _ Shared00.fact1136 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact895 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact340 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact919 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact341 : ¬(Finite (sp1)) :=
  propLogic38 _ _ _ Shared03.fact884 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact342 : ¬(Countable (sp1)) :=
  propLogic40 _ _ _ Shared00.fact1149 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact343 : FirstCountableTopology (sp1) :=
  propLogic65 _ _ _ Shared03.fact886 Shared00.fact1157 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact344 : SecondCountableTopology (sp1) :=
  propLogic65 _ _ _ Shared03.fact903 Shared00.fact1167 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact345 : ¬(BaireSpace (sp1)) :=
  propLogic38 _ _ _ Shared03.fact870 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact346 : T0Space (sp1) :=
  propLogic65 _ _ _ Shared03.fact907 Shared00.fact1176 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact534 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic59 _ _ _ fact347 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact349 : ¬(T1Space (sp6)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact351 : ¬(T2Space (sp6)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic57 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic59 _ _ _ fact352 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic57 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact355 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic59 _ _ _ fact354 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact356 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic57 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic59 _ _ _ fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact358 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic59 _ _ _ Shared03.fact506 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact359 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic59 _ _ _ fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact360 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact899 Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact361 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact898 fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact362 : TopologyByExample.BSpace (sp41) :=
  propLogic34 _ _ _ Shared03.fact285 Shared03.fact507 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact363 : TopologyByExample.BSpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact383 fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact364 : TopologyByExample.BSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact876 fact363 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact365 : TopologyByExample.CSpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact389 Shared03.fact514 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact366 : TopologyByExample.CSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact896 fact365 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact367 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact399 Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact368 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact880 fact367 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact369 : ¬(CompactSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact370 : LocallyCompactSpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact398 Shared03.fact528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact371 : LocallyCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact879 fact370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact372 : PrespectralSpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact396 Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact373 : PrespectralSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact877 fact372 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact374 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact515 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic59 _ _ _ fact374 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact378 : ¬(Finite (sp6)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact379 : ¬(Countable (sp17)) :=
  propLogic59 _ _ _ Shared03.fact522 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact380 : ¬(Countable (sp6)) :=
  propLogic59 _ _ _ fact379 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact381 : FirstCountableTopology (sp17) :=
  propLogic64 _ _ _ Shared03.fact404 Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact382 : FirstCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared03.fact885 fact381 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact383 : SecondCountableTopology (sp17) :=
  propLogic64 _ _ _ Shared03.fact641 Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact384 : SecondCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared03.fact902 fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact385 : ¬(BaireSpace (sp17)) :=
  propLogic57 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact386 : ¬(BaireSpace (sp6)) :=
  propLogic59 _ _ _ fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact387 : T0Space (sp17) :=
  propLogic64 _ _ _ Shared03.fact411 Shared03.fact535 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact388 : T0Space (sp6) :=
  propLogic64 _ _ _ Shared03.fact906 fact387 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp17)))
private theorem fact389 : ¬(T1Space (sp17)) :=
  propLogic57 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact390 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic57 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact391 : ¬(T2Space (sp17)) :=
  propLogic57 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact392 : CompactSpace (sp17) :=
  propLogic64 _ _ _ Shared03.fact394 Shared03.fact517 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic59 _ _ _ Shared03.fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact395 : ¬(Finite (sp17)) :=
  propLogic57 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp41)))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact397 : ¬(T1Space (sp60)) :=
  propLogic59 _ _ _ Shared02.fact397 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact399 : ¬(T2Space (sp60)) :=
  propLogic59 _ _ _ Shared02.fact402 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact400 : TopologyByExample.DSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact681 Shared03.fact510 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact401 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact689 Shared03.fact512 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact402 : TopologyByExample.SoberSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact678 Shared03.fact511 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic59 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact405 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact407 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact408 : ¬(CompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact409 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact410 : ¬(PrespectralSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact411 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact669 Shared02.fact390 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact413 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic59 _ _ _ Shared02.fact404 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact414 : ¬(Finite (sp60)) :=
  propLogic59 _ _ _ Shared02.fact394 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact415 : ¬(Countable (sp60)) :=
  propLogic59 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact416 : FirstCountableTopology (sp60) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact525 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact417 : SecondCountableTopology (sp60) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact501 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact418 : ¬(BaireSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact419 : T0Space (sp60) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact500 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact420 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic36 _ _ fact396 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty ℚ := by
  have h853 : Nonempty ℚ := inferInstance
  exact h853
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty (sp60) := by
  have h854 : Nonempty ℚ := condition421
  let : Nonempty ℚ := h854
  have h852 : Nonempty (sp60) := inferInstance
  exact h852
private theorem fact423 : ¬(T1Space (sp36)) :=
  have _h855 : Nonempty (sp60) := condition422
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact424 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h858 : Nonempty (sp60) := condition422
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact425 : ¬(T2Space (sp36)) :=
  have _h861 : Nonempty (sp60) := condition422
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact426 : TopologyByExample.DSpace (sp36) :=
  propLogic37 _ _ fact400 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact427 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic37 _ _ fact401 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact428 : TopologyByExample.SoberSpace (sp36) :=
  propLogic37 _ _ fact402 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact429 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic36 _ _ fact403 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact430 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic36 _ _ fact404 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact431 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic36 _ _ fact405 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact432 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic36 _ _ fact406 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact433 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic36 _ _ fact407 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact434 : CompactSpace (sp36) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact435 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic36 _ _ fact409 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact436 : ¬(PrespectralSpace (sp36)) :=
  propLogic36 _ _ fact410 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact437 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic37 _ _ fact411 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact438 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic36 _ _ fact412 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact439 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h890 : Nonempty (sp60) := condition422
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact440 : ¬(Finite (sp36)) :=
  propLogic36 _ _ fact414 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact441 : ¬(Countable (sp36)) :=
  propLogic36 _ _ fact415 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact442 : FirstCountableTopology (sp36) :=
  propLogic37 _ _ fact416 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact443 : SecondCountableTopology (sp36) :=
  propLogic37 _ _ fact417 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact444 : ¬(BaireSpace (sp36)) :=
  propLogic36 _ _ fact418 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact445 : T0Space (sp36) :=
  propLogic37 _ _ fact419 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact446 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact447 : ¬(T1Space (sp61)) :=
  propLogic59 _ _ _ Shared03.fact563 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic59 _ _ _ Shared00.fact917 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact449 : ¬(T2Space (sp61)) :=
  propLogic59 _ _ _ Shared00.fact923 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact450 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact548 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact451 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact557 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact452 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact453 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic57 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact454 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact455 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact456 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact457 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic64 _ _ _ fact12 Shared03.fact546 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact458 : ¬(CompactSpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact459 : LocallyCompactSpace (sp61) :=
  propLogic64 _ _ _ fact15 Shared03.fact545 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact460 : ¬(PrespectralSpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact461 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact262 Shared02.fact910 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact463 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic57 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact464 : ¬(Finite (sp61)) :=
  propLogic57 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact465 : ¬(Countable (sp61)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact466 : FirstCountableTopology (sp61) :=
  propLogic64 _ _ _ fact245 Shared03.fact551 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact467 : SecondCountableTopology (sp61) :=
  propLogic64 _ _ _ fact295 Shared03.fact550 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact468 : ¬(BaireSpace (sp61)) :=
  propLogic59 _ _ _ Shared03.fact540 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact469 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact556 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact470 : TopologyByExample.TDSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact412 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(T1Space (sp62)) :=
  propLogic59 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : ¬(T2Space (sp62)) :=
  propLogic59 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic57 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic57 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic57 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic57 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact481 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic64 _ _ _ fact12 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact482 : ¬(CompactSpace (sp62)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact483 : LocallyCompactSpace (sp62) :=
  propLogic64 _ _ _ fact15 Shared03.fact398 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact484 : ¬(PrespectralSpace (sp62)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact485 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact262 Shared02.fact841 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(Finite (sp62)) :=
  propLogic59 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(Countable (sp62)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : FirstCountableTopology (sp62) :=
  propLogic64 _ _ _ fact245 Shared03.fact404 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : SecondCountableTopology (sp62) :=
  propLogic64 _ _ _ fact295 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(BaireSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact411 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact439 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(T1Space (sp44)) :=
  propLogic67 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact434 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(T2Space (sp44)) :=
  propLogic67 _ _ _ Shared03.fact443 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : TopologyByExample.DSpace (sp44) :=
  propLogic66 _ _ _ Shared03.fact269 Shared03.fact430 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic66 _ _ _ fact12 Shared03.fact428 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(CompactSpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : LocallyCompactSpace (sp44) :=
  propLogic66 _ _ _ fact15 Shared03.fact435 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(PrespectralSpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic66 _ _ _ Shared03.fact262 Shared03.fact424 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : ¬(Finite (sp44)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(Countable (sp44)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : FirstCountableTopology (sp44) :=
  propLogic66 _ _ _ fact245 Shared03.fact432 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : SecondCountableTopology (sp44) :=
  propLogic66 _ _ _ fact295 Shared03.fact437 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(BaireSpace (sp44)) :=
  propLogic67 _ _ _ Shared03.fact421 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : T0Space (sp44) :=
  propLogic66 _ _ _ Shared03.fact280 Shared03.fact440 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : TopologyByExample.TDSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact150 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact519 : ¬(T1Space (sp50)) :=
  propLogic59 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact143 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact521 : ¬(T2Space (sp50)) :=
  propLogic59 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact522 : TopologyByExample.DSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact135 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact155 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact149 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact525 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic59 _ _ _ Shared03.fact111 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact526 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact147 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact118 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact125 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact529 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic64 _ _ _ fact12 Shared03.fact133 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact530 : ¬(CompactSpace (sp50)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact531 : LocallyCompactSpace (sp50) :=
  propLogic64 _ _ _ fact15 Shared03.fact144 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact532 : ¬(PrespectralSpace (sp50)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact533 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact128 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact156 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact536 : ¬(Finite (sp50)) :=
  propLogic59 _ _ _ Shared03.fact139 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact537 : ¬(Countable (sp50)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact538 : FirstCountableTopology (sp50) :=
  propLogic64 _ _ _ fact245 Shared03.fact142 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact539 : SecondCountableTopology (sp50) :=
  propLogic64 _ _ _ fact295 Shared03.fact148 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact540 : ¬(BaireSpace (sp50)) :=
  propLogic59 _ _ _ Shared03.fact124 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact541 : T0Space (sp50) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact152 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact542 : TopologyByExample.TDSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact145 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact543 : T1Space (sp66) :=
  propLogic64 _ _ _ Shared03.fact281 Shared03.fact112 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact433 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact545 : ¬(T2Space (sp66)) :=
  propLogic59 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : TopologyByExample.DSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact113 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact114 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact115 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic59 _ _ _ Shared03.fact110 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact146 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact117 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact116 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic64 _ _ _ fact12 Shared03.fact132 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : ¬(CompactSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : LocallyCompactSpace (sp66) :=
  propLogic64 _ _ _ fact15 Shared03.fact131 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(PrespectralSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact127 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact446 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(Finite (sp66)) :=
  propLogic59 _ _ _ Shared03.fact138 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(Countable (sp66)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : FirstCountableTopology (sp66) :=
  propLogic64 _ _ _ fact245 Shared03.fact141 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : SecondCountableTopology (sp66) :=
  propLogic64 _ _ _ fact295 Shared03.fact140 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : ¬(BaireSpace (sp66)) :=
  propLogic59 _ _ _ Shared03.fact123 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : T0Space (sp66) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact151 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic36 _ _ fact446 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition567 : Nonempty (sp61) := by
  have h1148 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h1148
  have h1147 : Nonempty (sp61) := inferInstance
  exact h1147
private theorem fact568 : ¬(T1Space (sp37)) :=
  have _h1149 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1152 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact570 : ¬(T2Space (sp37)) :=
  have _h1155 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact571 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic36 _ _ fact450 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic36 _ _ fact451 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic36 _ _ fact452 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact574 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic36 _ _ fact453 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic36 _ _ fact454 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic36 _ _ fact455 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic36 _ _ fact456 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact578 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic37 _ _ fact457 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact579 : CompactSpace (sp37) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact580 : LocallyCompactSpace (sp37) :=
  propLogic37 _ _ fact459 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact581 : ¬(PrespectralSpace (sp37)) :=
  propLogic36 _ _ fact460 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact582 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic37 _ _ fact461 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic36 _ _ fact462 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1184 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact585 : ¬(Finite (sp37)) :=
  propLogic36 _ _ fact464 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact586 : ¬(Countable (sp37)) :=
  propLogic36 _ _ fact465 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact587 : FirstCountableTopology (sp37) :=
  propLogic37 _ _ fact466 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact588 : SecondCountableTopology (sp37) :=
  propLogic37 _ _ fact467 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact589 : ¬(BaireSpace (sp37)) :=
  propLogic36 _ _ fact468 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact590 : T0Space (sp37) :=
  propLogic37 _ _ fact469 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact591 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ fact542 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition592 : Nonempty (sp66) := by
  have h1202 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h1202
  have h1201 : Nonempty (sp66) := inferInstance
  exact h1201
private theorem fact593 : ¬(T1Space (sp52)) :=
  have _h1203 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1206 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact595 : ¬(T2Space (sp52)) :=
  have _h1209 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact596 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ fact546 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic36 _ _ fact547 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic36 _ _ fact548 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact599 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic36 _ _ fact549 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic36 _ _ fact550 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic36 _ _ fact551 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic36 _ _ fact552 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ fact553 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact604 : CompactSpace (sp52) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact605 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ fact555 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact606 : ¬(PrespectralSpace (sp52)) :=
  propLogic36 _ _ fact556 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact607 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic37 _ _ fact557 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic36 _ _ fact558 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1238 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact610 : ¬(Finite (sp52)) :=
  propLogic36 _ _ fact560 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact611 : ¬(Countable (sp52)) :=
  propLogic36 _ _ fact561 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact612 : FirstCountableTopology (sp52) :=
  propLogic37 _ _ fact562 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact613 : SecondCountableTopology (sp52) :=
  propLogic37 _ _ fact563 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact614 : ¬(BaireSpace (sp52)) :=
  propLogic36 _ _ fact564 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact615 : T0Space (sp52) :=
  propLogic37 _ _ fact565 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact616 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic38 _ _ _ Shared02.fact770 («conditional_rule.sum-t-d» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact617 : ¬(T1Space (sp3)) :=
  propLogic38 _ _ _ Shared02.fact772 («conditional_rule.sum-t1» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic38 _ _ _ Shared02.fact766 («conditional_rule.sum-kc-space» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact619 : ¬(T2Space (sp3)) :=
  propLogic38 _ _ _ Shared02.fact773 («conditional_rule.sum-t2» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact620 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact852 («conditional_rule.sum-d-space» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact863 («conditional_rule.sum-well-filtered» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact860 («conditional_rule.sum-sober» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact623 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic38 _ _ _ Shared02.fact756 («conditional_rule.sum-alexandrov» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact624 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic65 _ _ _ Shared03.fact898 Shared02.fact401 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact625 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic65 _ _ _ fact624 Shared02.fact858 («conditional_rule.sum-scott» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact838 («conditional_rule.sum-b-space» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact840 («conditional_rule.sum-c-space» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact628 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact762 Shared02.fact851 («conditional_rule.sum-core-compact» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact629 : ¬(CompactSpace (sp3)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-compact» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact630 : LocallyCompactSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact767 Shared02.fact856 («conditional_rule.sum-locally-compact» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact631 : PrespectralSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact761 Shared02.fact848 («conditional_rule.sum-compact-open-basis» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact632 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic65 _ _ _ Shared02.fact759 Shared02.fact844 («conditional_rule.sum-coherent» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic38 _ _ _ Shared02.fact768 («conditional_rule.sum-noetherian» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic38 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact635 : ¬(Finite (sp3)) :=
  propLogic38 _ _ _ Shared02.fact764 («conditional_rule.sum-finite» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact636 : ¬(Countable (sp3)) :=
  propLogic38 _ _ _ Shared02.fact763 («conditional_rule.sum-countable» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact637 : FirstCountableTopology (sp3) :=
  propLogic65 _ _ _ Shared02.fact765 Shared02.fact855 («conditional_rule.sum-first-countable» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact638 : SecondCountableTopology (sp3) :=
  propLogic65 _ _ _ Shared02.fact769 Shared02.fact859 («conditional_rule.sum-second-countable» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact639 : ¬(BaireSpace (sp3)) :=
  propLogic40 _ _ _ Shared02.fact839 («conditional_rule.sum-baire» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact640 : T0Space (sp3) :=
  propLogic65 _ _ _ Shared02.fact771 Shared02.fact862 («conditional_rule.sum-t0» (X := (sp40)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact641 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic57 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic59 _ _ _ fact641 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact643 : ¬(T1Space (sp16)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact645 : ¬(T2Space (sp16)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact646 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic59 _ _ _ fact646 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic59 _ _ _ fact648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic59 _ _ _ fact650 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic57 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic59 _ _ _ fact652 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact654 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic64 _ _ _ Shared02.fact401 Shared03.fact899 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic64 _ _ _ Shared03.fact898 fact654 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact656 : TopologyByExample.BSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact507 Shared03.fact383 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : TopologyByExample.BSpace (sp16) :=
  propLogic64 _ _ _ Shared03.fact876 fact656 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact658 : TopologyByExample.CSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact508 Shared03.fact389 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : TopologyByExample.CSpace (sp16) :=
  propLogic64 _ _ _ Shared03.fact896 fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact520 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic64 _ _ _ Shared03.fact880 fact660 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact662 : ¬(CompactSpace (sp16)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact663 : LocallyCompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact509 Shared03.fact398 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : LocallyCompactSpace (sp16) :=
  propLogic64 _ _ _ Shared03.fact879 fact663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact665 : PrespectralSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact518 Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : PrespectralSpace (sp16) :=
  propLogic64 _ _ _ Shared03.fact877 fact665 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact667 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic64 _ _ _ Shared02.fact390 Shared02.fact841 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic64 _ _ _ Shared02.fact125 fact667 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact671 : ¬(Finite (sp16)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact672 : ¬(Countable (sp42)) :=
  propLogic57 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(Countable (sp16)) :=
  propLogic59 _ _ _ fact672 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact674 : FirstCountableTopology (sp42) :=
  propLogic64 _ _ _ Shared03.fact525 Shared03.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : FirstCountableTopology (sp16) :=
  propLogic64 _ _ _ Shared03.fact885 fact674 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact676 : SecondCountableTopology (sp42) :=
  propLogic64 _ _ _ Shared03.fact501 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : SecondCountableTopology (sp16) :=
  propLogic64 _ _ _ Shared03.fact902 fact676 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact678 : ¬(BaireSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(BaireSpace (sp16)) :=
  propLogic59 _ _ _ fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact680 : T0Space (sp42) :=
  propLogic64 _ _ _ Shared03.fact500 Shared03.fact411 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : T0Space (sp16) :=
  propLogic64 _ _ _ Shared03.fact906 fact680 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp42)))
private theorem fact682 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic68 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact683 : ¬(T1Space (sp23)) :=
  propLogic68 _ _ _ Shared02.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact684 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic68 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact685 : ¬(T2Space (sp23)) :=
  propLogic68 _ _ _ Shared02.fact402 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact686 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact519 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact688 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact527 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact689 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic68 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact690 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact524 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact691 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact502 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact692 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact504 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact693 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic66 _ _ _ Shared03.fact520 Shared02.fact515 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact694 : CompactSpace (sp23) :=
  propLogic66 _ _ _ Shared03.fact516 Shared02.fact509 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact695 : LocallyCompactSpace (sp23) :=
  propLogic66 _ _ _ Shared03.fact509 Shared02.fact522 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact696 : PrespectralSpace (sp23) :=
  propLogic66 _ _ _ Shared03.fact518 Shared02.fact511 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact697 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic66 _ _ _ Shared02.fact390 Shared02.fact507 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic68 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic68 _ _ _ Shared02.fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact700 : ¬(Finite (sp23)) :=
  propLogic68 _ _ _ Shared02.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact701 : ¬(Countable (sp23)) :=
  propLogic68 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact702 : FirstCountableTopology (sp23) :=
  propLogic66 _ _ _ Shared03.fact525 Shared02.fact521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact703 : SecondCountableTopology (sp23) :=
  propLogic66 _ _ _ Shared03.fact501 Shared02.fact526 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact704 : ¬(BaireSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact503 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact705 : T0Space (sp23) :=
  propLogic66 _ _ _ Shared03.fact500 Shared02.fact531 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact706 : ¬(T1Space (sp42)) :=
  propLogic59 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact708 : ¬(T2Space (sp42)) :=
  propLogic59 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact709 : CompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact516 Shared03.fact394 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact710 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic57 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic59 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact712 : ¬(Finite (sp42)) :=
  propLogic59 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact713 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (sp43))) :=
  propLogic59 _ _ _ Shared02.fact669 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact714 : ¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (sp43))) :=
  propLogic57 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp43)))
private theorem fact715 : TopologyByExample.TDSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact309 Shared03.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact716 : ¬(T1Space (sp45)) :=
  propLogic59 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact717 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic59 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact718 : ¬(T2Space (sp45)) :=
  propLogic59 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic59 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic59 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact721 : AlexandrovDiscrete (sp45) :=
  propLogic64 _ _ _ Shared03.fact284 Shared03.fact381 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact722 : TopologyByExample.BSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact285 Shared03.fact383 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : TopologyByExample.CSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact288 Shared03.fact389 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact724 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact294 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : CompactSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact290 Shared03.fact394 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : LocallyCompactSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact293 Shared03.fact398 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : PrespectralSpace (sp45) :=
  propLogic64 _ _ _ Shared03.fact291 Shared03.fact396 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic57 _ _ _ Shared03.fact302 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact729 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic59 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact730 : ¬(Finite (sp45)) :=
  propLogic59 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact731 : FirstCountableTopology (sp45) :=
  propLogic64 _ _ _ Shared03.fact298 Shared03.fact404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact732 : SecondCountableTopology (sp45) :=
  propLogic64 _ _ _ Shared03.fact306 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact733 : ¬(BaireSpace (sp45)) :=
  propLogic59 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact734 : TopologyByExample.TDSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact278 Shared02.fact567 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : TopologyByExample.TDSpace (sp19) :=
  propLogic37 _ _ fact734 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition736 : Nonempty (sp39) := by
  have h1494 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h1494
  have h1493 : Nonempty (sp39) := inferInstance
  exact h1493
private theorem fact737 : ¬(T1Space (sp19)) :=
  have _h1495 : Nonempty (sp39) := condition736
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1498 : Nonempty (sp39) := condition736
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact739 : ¬(T2Space (sp19)) :=
  have _h1501 : Nonempty (sp39) := condition736
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact740 : TopologyByExample.DSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact269 Shared02.fact553 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : TopologyByExample.DSpace (sp19) :=
  propLogic37 _ _ fact740 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact742 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic67 _ _ _ Shared02.fact572 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic36 _ _ fact742 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic67 _ _ _ Shared02.fact565 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic36 _ _ fact744 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact746 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic71 _ _ fact746 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact748 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic97 _ _ _ fact748 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact750 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic36 _ _ fact750 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact752 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic36 _ _ fact752 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact754 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic66 _ _ _ fact12 Shared02.fact549 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic37 _ _ fact754 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact756 : ¬(CompactSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : ¬(CompactSpace (sp19)) :=
  propLogic36 _ _ fact756 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact758 : LocallyCompactSpace (sp39) :=
  propLogic66 _ _ _ fact15 Shared02.fact558 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : LocallyCompactSpace (sp19) :=
  propLogic37 _ _ fact758 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact760 : ¬(PrespectralSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(PrespectralSpace (sp19)) :=
  propLogic36 _ _ fact760 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact762 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic67 _ _ _ Shared02.fact541 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic36 _ _ fact762 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact764 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic36 _ _ fact764 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1556 : Nonempty (sp39) := condition736
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact767 : ¬(Finite (sp39)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : ¬(Finite (sp19)) :=
  propLogic36 _ _ fact767 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact769 : ¬(Countable (sp39)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : ¬(Countable (sp19)) :=
  propLogic36 _ _ fact769 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact771 : ¬(FirstCountableTopology (sp39)) :=
  propLogic67 _ _ _ Shared02.fact556 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(FirstCountableTopology (sp19)) :=
  propLogic36 _ _ fact771 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact773 : ¬(SecondCountableTopology (sp39)) :=
  propLogic67 _ _ _ Shared02.fact562 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(SecondCountableTopology (sp19)) :=
  propLogic36 _ _ fact773 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact775 : BaireSpace (sp19) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact776 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared03.fact280 Shared02.fact569 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : T0Space (sp19) :=
  propLogic37 _ _ fact776 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact778 : T1Space (sp39) :=
  propLogic66 _ _ _ Shared03.fact281 Shared02.fact570 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic67 _ _ _ Shared02.fact557 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact780 : ¬(T2Space (sp39)) :=
  propLogic67 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : BaireSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact256 Shared02.fact539 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact783 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic36 _ _ fact27 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact784 : ¬(T1Space (sp29)) :=
  have _h1593 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1596 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact786 : ¬(T2Space (sp29)) :=
  have _h1599 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact787 : TopologyByExample.DSpace (sp29) :=
  propLogic37 _ _ fact31 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic36 _ _ fact32 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic36 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic71 _ _ fact34 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic97 _ _ _ fact35 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic36 _ _ fact36 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic36 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact794 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic36 _ _ fact38 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact795 : ¬(CompactSpace (sp29)) :=
  propLogic36 _ _ fact39 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact796 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic36 _ _ fact40 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact797 : ¬(PrespectralSpace (sp29)) :=
  propLogic36 _ _ fact41 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact798 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic37 _ _ fact42 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic36 _ _ fact43 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1628 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact801 : ¬(Finite (sp29)) :=
  propLogic36 _ _ fact45 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact802 : ¬(Countable (sp29)) :=
  propLogic36 _ _ fact46 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact803 : ¬(FirstCountableTopology (sp29)) :=
  propLogic36 _ _ fact47 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact804 : ¬(SecondCountableTopology (sp29)) :=
  propLogic36 _ _ fact48 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact805 : BaireSpace (sp29) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact806 : T0Space (sp29) :=
  propLogic37 _ _ fact50 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact807 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic13 _ _ fact51 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact808 : ¬(T1Space (sp13)) :=
  propLogic3 _ _ fact807 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp13)))
private theorem fact809 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic13 _ _ fact59 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic0 _ _ fact809 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp13)))
private theorem fact811 : TopologyByExample.PathPreconnectedSpace (sp13) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp31)))
private theorem fact812 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp31)) :=
  have _h1655 : Nonempty (sp58) := condition54
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact813 : ¬(TopologyByExample.ArcConnectedSpace (sp13)) :=
  propLogic12 _ _ fact812 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp31)))
private theorem fact814 : ¬(T2Space (sp13)) :=
  propLogic25 _ _ _ fact811 fact813 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp13)))
private theorem fact815 : TopologyByExample.DSpace (sp13) :=
  propLogic15 _ _ fact58 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact816 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic13 _ _ fact60 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact817 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic12 _ _ fact61 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact818 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic98 _ _ _ fact62 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact819 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic13 _ _ fact63 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact820 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic13 _ _ fact64 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact821 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic13 _ _ fact65 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact822 : CompactSpace (sp13) :=
  propLogic15 _ _ fact66 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact823 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic13 _ _ fact67 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact824 : ¬(PrespectralSpace (sp13)) :=
  propLogic13 _ _ fact68 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact825 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic15 _ _ fact69 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact826 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic13 _ _ fact70 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact827 : LocallyPathConnectedSpace (sp13) :=
  propLogic14 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp31)))
private theorem fact828 : LocallyConnectedSpace (sp13) :=
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp13)))
private theorem fact829 : CountablyCompactSpace (sp31) :=
  propLogic14 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact830 : CountablyCompactSpace (sp13) :=
  propLogic15 _ _ fact829 («conditional_rule.closed-extension-countably-compact» (X := (sp31)))
private theorem fact831 : ¬(FirstCountableTopology (sp13)) :=
  propLogic13 _ _ fact74 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact832 : ¬(PerfectlyNormalSpace (sp13)) :=
  propLogic23 _ _ _ fact830 fact831 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp13)))
private theorem fact833 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic23 _ _ _ fact828 fact832 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp13)))
private theorem fact834 : ¬(Finite (sp13)) :=
  propLogic13 _ _ fact72 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact835 : ¬(Countable (sp13)) :=
  propLogic13 _ _ fact73 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact836 : ¬(SecondCountableTopology (sp13)) :=
  propLogic13 _ _ fact75 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact837 : BaireSpace (sp13) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact838 : T0Space (sp13) :=
  propLogic15 _ _ fact77 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact839 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact496 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact840 : ¬(T1Space (sp25)) :=
  propLogic67 _ _ _ Shared01.fact499 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact490 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact842 : ¬(T2Space (sp25)) :=
  propLogic67 _ _ _ Shared01.fact501 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact843 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact484 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact844 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact502 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact845 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact494 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact846 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact847 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact848 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact849 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact850 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic66 _ _ _ fact12 Shared01.fact481 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact851 : ¬(CompactSpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact852 : LocallyCompactSpace (sp25) :=
  propLogic66 _ _ _ fact15 Shared01.fact491 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact853 : ¬(PrespectralSpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact854 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact262 Shared01.fact476 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact855 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact856 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact857 : ¬(Finite (sp25)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact858 : ¬(Countable (sp25)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact859 : ¬(FirstCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared01.fact488 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact860 : ¬(SecondCountableTopology (sp25)) :=
  propLogic67 _ _ _ Shared01.fact493 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact861 : BaireSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact256 Shared01.fact473 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact862 : T0Space (sp25) :=
  propLogic66 _ _ _ Shared03.fact280 Shared01.fact498 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact863 : TopologyByExample.TDSpace (sp22) :=
  propLogic37 _ _ fact102 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition864 : Nonempty (sp47) := by
  have h1759 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h1759
  have h1758 : Nonempty (sp47) := inferInstance
  exact h1758
private theorem fact865 : ¬(T1Space (sp22)) :=
  have _h1760 : Nonempty (sp47) := condition864
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact866 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1763 : Nonempty (sp47) := condition864
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact867 : ¬(T2Space (sp22)) :=
  have _h1766 : Nonempty (sp47) := condition864
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact868 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic36 _ _ fact106 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact869 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic36 _ _ fact107 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact870 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic36 _ _ fact108 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact871 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic71 _ _ fact109 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact872 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact110 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact873 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic36 _ _ fact111 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact874 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic36 _ _ fact112 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact875 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic37 _ _ fact113 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact876 : ¬(CompactSpace (sp22)) :=
  propLogic36 _ _ fact114 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact877 : LocallyCompactSpace (sp22) :=
  propLogic37 _ _ fact115 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact878 : ¬(PrespectralSpace (sp22)) :=
  propLogic36 _ _ fact116 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact879 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic37 _ _ fact117 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact880 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic36 _ _ fact118 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact881 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1795 : Nonempty (sp47) := condition864
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact882 : ¬(Finite (sp22)) :=
  propLogic36 _ _ fact120 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact883 : ¬(Countable (sp22)) :=
  propLogic36 _ _ fact121 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact884 : ¬(FirstCountableTopology (sp22)) :=
  propLogic36 _ _ fact122 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact885 : ¬(SecondCountableTopology (sp22)) :=
  propLogic36 _ _ fact123 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact886 : BaireSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact887 : T0Space (sp22) :=
  propLogic37 _ _ fact125 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact888 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic67 _ _ _ Shared00.fact699 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact889 : ¬(T1Space (sp48)) :=
  propLogic67 _ _ _ Shared00.fact702 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact890 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic67 _ _ _ Shared00.fact693 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact891 : ¬(T2Space (sp48)) :=
  propLogic67 _ _ _ Shared00.fact703 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact892 : TopologyByExample.DSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact269 Shared00.fact690 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact893 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic67 _ _ _ Shared00.fact704 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact894 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic67 _ _ _ Shared00.fact697 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact895 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact896 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact897 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact898 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact899 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic66 _ _ _ fact12 Shared00.fact686 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact900 : ¬(CompactSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact901 : LocallyCompactSpace (sp48) :=
  propLogic66 _ _ _ fact15 Shared00.fact694 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact902 : ¬(PrespectralSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact903 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact262 Shared00.fact681 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact904 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact906 : ¬(Finite (sp48)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact907 : ¬(Countable (sp48)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact908 : ¬(FirstCountableTopology (sp48)) :=
  propLogic67 _ _ _ Shared00.fact692 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact909 : ¬(SecondCountableTopology (sp48)) :=
  propLogic67 _ _ _ Shared00.fact696 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact910 : BaireSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact256 Shared00.fact678 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact911 : T0Space (sp48) :=
  propLogic66 _ _ _ Shared03.fact280 Shared00.fact700 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact912 : TopologyByExample.TDSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact278 Shared00.fact382 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact913 : ¬(T1Space (sp51)) :=
  propLogic59 _ _ _ Shared00.fact384 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact914 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact377 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact915 : ¬(T2Space (sp51)) :=
  propLogic59 _ _ _ Shared00.fact385 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact916 : TopologyByExample.DSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact269 Shared00.fact373 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact917 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact386 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact918 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact381 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact919 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic59 _ _ _ Shared00.fact365 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact379 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact921 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact366 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact922 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact368 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact923 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic64 _ _ _ fact12 Shared00.fact371 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact924 : ¬(CompactSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact925 : LocallyCompactSpace (sp51) :=
  propLogic64 _ _ _ fact15 Shared00.fact378 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact926 : ¬(PrespectralSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact927 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact262 Shared00.fact369 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact928 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact929 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic59 _ _ _ Shared00.fact387 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact930 : ¬(Finite (sp51)) :=
  propLogic59 _ _ _ Shared00.fact374 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact931 : ¬(Countable (sp51)) :=
  propLogic59 _ _ _ Shared00.fact372 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact932 : ¬(FirstCountableTopology (sp51)) :=
  propLogic59 _ _ _ Shared00.fact375 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact933 : ¬(SecondCountableTopology (sp51)) :=
  propLogic59 _ _ _ Shared00.fact380 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact934 : BaireSpace (sp51) :=
  propLogic64 _ _ _ Shared03.fact256 Shared00.fact367 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact935 : T0Space (sp51) :=
  propLogic64 _ _ _ Shared03.fact280 Shared00.fact383 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact936 : TopologyByExample.TDSpace (sp67) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact484 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact937 : T1Space (sp67) :=
  propLogic64 _ _ _ Shared03.fact281 Shared03.fact452 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact481 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact939 : ¬(T2Space (sp67)) :=
  propLogic59 _ _ _ Shared03.fact494 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact940 : TopologyByExample.DSpace (sp67) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact453 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact941 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact454 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact942 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact455 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact943 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic59 _ _ _ Shared03.fact449 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact944 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact945 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact457 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact946 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact456 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact947 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic64 _ _ _ fact12 Shared03.fact469 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact948 : ¬(CompactSpace (sp67)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact949 : LocallyCompactSpace (sp67) :=
  propLogic64 _ _ _ fact15 Shared03.fact468 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact950 : ¬(PrespectralSpace (sp67)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact951 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic64 _ _ _ Shared03.fact262 Shared00.fact108 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact952 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact498 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact954 : ¬(Finite (sp67)) :=
  propLogic59 _ _ _ Shared03.fact478 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact955 : ¬(Countable (sp67)) :=
  propLogic59 _ _ _ Shared03.fact473 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact956 : ¬(FirstCountableTopology (sp67)) :=
  propLogic59 _ _ _ Shared03.fact448 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact957 : ¬(SecondCountableTopology (sp67)) :=
  propLogic59 _ _ _ Shared03.fact477 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact958 : BaireSpace (sp67) :=
  propLogic64 _ _ _ Shared03.fact256 Shared02.fact536 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact959 : T0Space (sp67) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact490 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℝ)))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic59 _ _ _ Shared03.fact737 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact961 : ¬(T1Space (sp63)) :=
  propLogic59 _ _ _ Shared03.fact738 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic59 _ _ _ Shared03.fact734 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact963 : ¬(T2Space (sp63)) :=
  propLogic59 _ _ _ Shared03.fact739 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact964 : TopologyByExample.DSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact732 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact965 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact282 Shared03.fact731 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact966 : TopologyByExample.SoberSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact277 Shared03.fact730 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact967 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic57 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact968 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact970 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact971 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic64 _ _ _ fact12 Shared03.fact727 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact972 : ¬(CompactSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact973 : LocallyCompactSpace (sp63) :=
  propLogic64 _ _ _ fact15 Shared03.fact726 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact974 : ¬(PrespectralSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact975 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact723 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact978 : ¬(Finite (sp63)) :=
  propLogic57 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact979 : ¬(Countable (sp63)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact980 : ¬(FirstCountableTopology (sp63)) :=
  propLogic59 _ _ _ Shared03.fact717 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact981 : ¬(SecondCountableTopology (sp63)) :=
  propLogic59 _ _ _ Shared03.fact736 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact982 : BaireSpace (sp63) :=
  propLogic64 _ _ _ Shared03.fact256 Shared03.fact721 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact983 : T0Space (sp63) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact729 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact984 : TopologyByExample.TDSpace (sp53) :=
  propLogic37 _ _ fact936 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition985 : Nonempty (sp67) := by
  have h2005 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h2005
  have h2004 : Nonempty (sp67) := inferInstance
  exact h2004
private theorem fact986 : ¬(T1Space (sp53)) :=
  have _h2006 : Nonempty (sp67) := condition985
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2009 : Nonempty (sp67) := condition985
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact988 : ¬(T2Space (sp53)) :=
  have _h2012 : Nonempty (sp67) := condition985
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact989 : TopologyByExample.DSpace (sp53) :=
  propLogic37 _ _ fact940 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic36 _ _ fact941 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic36 _ _ fact942 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic36 _ _ fact943 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic36 _ _ fact944 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic36 _ _ fact945 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic36 _ _ fact946 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact996 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic37 _ _ fact947 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact997 : CompactSpace (sp53) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact998 : LocallyCompactSpace (sp53) :=
  propLogic37 _ _ fact949 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact999 : ¬(PrespectralSpace (sp53)) :=
  propLogic36 _ _ fact950 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact1000 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic37 _ _ fact951 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic36 _ _ fact952 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2041 : Nonempty (sp67) := condition985
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1003 : ¬(Finite (sp53)) :=
  propLogic36 _ _ fact954 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact1004 : ¬(Countable (sp53)) :=
  propLogic36 _ _ fact955 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact1005 : ¬(FirstCountableTopology (sp53)) :=
  propLogic36 _ _ fact956 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact1006 : ¬(SecondCountableTopology (sp53)) :=
  propLogic36 _ _ fact957 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact1007 : BaireSpace (sp53) :=
  propLogic37 _ _ fact958 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact1008 : T0Space (sp53) :=
  propLogic37 _ _ fact959 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact1009 : TopologyByExample.TDSpace (sp21) :=
  propLogic66 _ _ _ Shared03.fact278 Shared01.fact454 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1010 : ¬(T1Space (sp21)) :=
  propLogic67 _ _ _ Shared01.fact457 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic67 _ _ _ Shared01.fact442 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1012 : ¬(T2Space (sp21)) :=
  propLogic67 _ _ _ Shared01.fact458 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1013 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic67 _ _ _ Shared01.fact438 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic67 _ _ _ Shared01.fact459 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic67 _ _ _ Shared01.fact452 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic68 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic66 _ _ _ fact12 Shared01.fact435 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1021 : ¬(CompactSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1022 : LocallyCompactSpace (sp21) :=
  propLogic66 _ _ _ fact15 Shared01.fact443 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1023 : ¬(PrespectralSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1024 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic67 _ _ _ Shared01.fact426 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1027 : ¬(Finite (sp21)) :=
  propLogic68 _ _ _ Shared03.fact271 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1028 : ¬(Countable (sp21)) :=
  propLogic68 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1029 : FirstCountableTopology (sp21) :=
  propLogic66 _ _ _ fact245 Shared01.fact441 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1030 : ¬(SecondCountableTopology (sp21)) :=
  propLogic67 _ _ _ Shared01.fact448 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1031 : BaireSpace (sp21) :=
  propLogic66 _ _ _ Shared03.fact256 Shared01.fact424 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1032 : T0Space (sp21) :=
  propLogic66 _ _ _ Shared03.fact280 Shared01.fact455 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1033 : TopologyByExample.TDSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact278 Shared03.fact40 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1034 : ¬(T1Space (sp54)) :=
  propLogic59 _ _ _ Shared03.fact41 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic59 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1036 : ¬(T2Space (sp54)) :=
  propLogic59 _ _ _ Shared03.fact42 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1037 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic59 _ _ _ Shared03.fact32 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic59 _ _ _ Shared03.fact37 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1039 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic59 _ _ _ Shared03.fact39 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic57 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic59 _ _ _ Shared03.fact33 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic57 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic57 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic64 _ _ _ fact12 Shared03.fact30 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1045 : ¬(CompactSpace (sp54)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1046 : LocallyCompactSpace (sp54) :=
  propLogic64 _ _ _ fact15 Shared03.fact29 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1047 : ¬(PrespectralSpace (sp54)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1048 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact19 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic59 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1051 : ¬(Finite (sp54)) :=
  propLogic59 _ _ _ Shared03.fact34 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1052 : ¬(Countable (sp54)) :=
  propLogic59 _ _ _ Shared03.fact31 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1053 : FirstCountableTopology (sp54) :=
  propLogic64 _ _ _ fact245 Shared03.fact35 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1054 : ¬(SecondCountableTopology (sp54)) :=
  propLogic59 _ _ _ Shared03.fact26 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1055 : BaireSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact256 Shared03.fact16 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1056 : T0Space (sp54) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact36 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1057 : TopologyByExample.ScatteredSpace (sp55) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1058 : T0Space (sp55) :=
  propLogic2 _ _ fact1057 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp55)))
private theorem fact1059 : AlexandrovDiscrete (sp55) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1060 : TopologyByExample.TDSpace (sp55) :=
  propLogic7 _ _ _ fact1058 fact1059 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp55)))
private theorem fact1061 : PreirreducibleSpace (sp55) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1062 : ∀ S : Set (Set (sp55)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact1061 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp55)))
private theorem fact1063 : ¬(Countable (sp55)) :=
  have h2163 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2163
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2163
    exact (not_countable))
private theorem fact1064 : ¬(DiscreteTopology (sp55)) :=
  propLogic32 _ _ _ fact1062 fact1063 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp55)) (h1 := h1))
private theorem fact1065 : ¬(T1Space (sp55)) :=
  propLogic23 _ _ _ fact1059 fact1064 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp55)))
private theorem fact1066 : FirstCountableTopology (sp55) :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp55)))
private theorem fact1067 : ¬(Finite (sp55)) :=
  have h2173 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2173
  have h2174 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2173
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2174
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2173
    let h_infinite := h2174
    exact (Infinite.not_finite))
private theorem fact1068 : ¬(Subsingleton (sp55)) :=
  propLogic3 _ _ fact1067 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp55)))
private theorem fact1069 : ¬(T2Space (sp55)) :=
  propLogic23 _ _ _ fact1061 fact1068 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp55)))
private theorem fact1070 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp55)) :=
  propLogic23 _ _ _ fact1066 fact1069 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp55)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic0 _ _ fact1070 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp55)))
private theorem fact1072 : TopologyByExample.DSpace (sp55) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1073 : TopologyByExample.BSpace (sp55) :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp55)))
private theorem fact1074 : TopologyByExample.CSpace (sp55) :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp55)))
private theorem fact1075 : TopologyByExample.SoberSpace (sp55) :=
  propLogic24 _ _ _ fact1074 fact1072 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp55)))
private theorem fact1076 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic2 _ _ fact1075 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1077 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic24 _ _ _ fact1074 fact1072 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp55)))
private theorem fact1078 : LocallyCompactSpace (sp55) :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp55)))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic1 _ _ fact1078 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp55)))
private theorem fact1080 : ¬(LindelofSpace (sp55)) :=
  have h2196 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2196
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2196
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1081 : ¬(SigmaCompactSpace (sp55)) :=
  propLogic3 _ _ fact1080 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (sp55)))
private theorem fact1082 : ¬(CompactSpace (sp55)) :=
  propLogic0 _ _ fact1081 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp55)))
private theorem fact1083 : PrespectralSpace (sp55) :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp55)))
private theorem fact1084 : TopologyByExample.CoherentSpace (sp55) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic126 _ _ _ _ fact1059 fact1072 fact1067 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp55)))
private theorem fact1086 : LocallyConnectedSpace (sp55) :=
  propLogic2 _ _ fact1061 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp55)))
private theorem fact1087 : ¬(TopologyByExample.CountablyMetacompactSpace (sp55)) :=
  have h2209 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2209
  have h2210 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2209
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2210
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2209
    let h_infinite := h2210
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1088 : ¬(TopologyByExample.CountablyParacompactSpace (sp55)) :=
  propLogic3 _ _ fact1087 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp55)))
private theorem fact1089 : ¬(PerfectlyNormalSpace (sp55)) :=
  propLogic3 _ _ fact1088 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp55)))
private theorem fact1090 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic23 _ _ _ fact1086 fact1089 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp55)))
private theorem fact1091 : ¬(SecondCountableTopology (sp55)) :=
  propLogic3 _ _ fact1080 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp55)))
private theorem fact1092 : BaireSpace (sp55) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp55)))
private theorem fact1093 : TopologyByExample.TDSpace (sp18) :=
  propLogic37 _ _ fact299 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1094 : Nonempty (sp38) := by
  have h2222 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h2222
  have h2221 : Nonempty (sp38) := inferInstance
  exact h2221
private theorem fact1095 : ¬(T1Space (sp18)) :=
  have _h2223 : Nonempty (sp38) := condition1094
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2226 : Nonempty (sp38) := condition1094
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1097 : ¬(T2Space (sp18)) :=
  have _h2229 : Nonempty (sp38) := condition1094
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1098 : TopologyByExample.DSpace (sp18) :=
  propLogic37 _ _ fact303 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1099 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic36 _ _ fact304 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic36 _ _ fact305 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic71 _ _ fact306 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1102 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic97 _ _ _ fact307 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1103 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic36 _ _ fact308 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic36 _ _ fact309 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1105 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic37 _ _ fact310 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1106 : ¬(CompactSpace (sp18)) :=
  propLogic36 _ _ fact311 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1107 : LocallyCompactSpace (sp18) :=
  propLogic37 _ _ fact312 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1108 : ¬(PrespectralSpace (sp18)) :=
  propLogic36 _ _ fact313 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1109 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic36 _ _ fact314 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic36 _ _ fact315 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2258 : Nonempty (sp38) := condition1094
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1112 : ¬(Finite (sp18)) :=
  propLogic36 _ _ fact317 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1113 : ¬(Countable (sp18)) :=
  propLogic36 _ _ fact318 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1114 : FirstCountableTopology (sp18) :=
  propLogic37 _ _ fact319 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1115 : SecondCountableTopology (sp18) :=
  propLogic37 _ _ fact320 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1116 : BaireSpace (sp18) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1117 : T0Space (sp18) :=
  propLogic37 _ _ fact322 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1118 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact965 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1119 : ¬(T1Space (sp0)) :=
  propLogic38 _ _ _ Shared03.fact967 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1120 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact959 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1121 : ¬(T2Space (sp0)) :=
  propLogic38 _ _ _ Shared03.fact968 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1122 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic40 _ _ _ Shared01.fact962 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1123 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic40 _ _ _ Shared01.fact990 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1124 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic40 _ _ _ Shared01.fact982 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1125 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic38 _ _ _ Shared03.fact940 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1126 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact963 Shared01.fact975 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1127 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact943 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact947 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1129 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact954 Shared01.fact959 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1130 : ¬(CompactSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact948 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1131 : LocallyCompactSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact960 Shared01.fact969 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1132 : PrespectralSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact951 Shared01.fact956 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1133 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic40 _ _ _ Shared01.fact949 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1134 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact961 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1135 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic38 _ _ _ Shared03.fact969 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1136 : ¬(Finite (sp0)) :=
  propLogic38 _ _ _ Shared03.fact955 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1137 : ¬(Countable (sp0)) :=
  propLogic40 _ _ _ Shared01.fact961 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1138 : FirstCountableTopology (sp0) :=
  propLogic65 _ _ _ Shared03.fact958 Shared01.fact966 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1139 : SecondCountableTopology (sp0) :=
  propLogic65 _ _ _ Shared03.fact964 Shared01.fact981 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1140 : BaireSpace (sp0) :=
  propLogic65 _ _ _ Shared03.fact946 Shared01.fact947 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1141 : T0Space (sp0) :=
  propLogic65 _ _ _ Shared03.fact966 Shared01.fact987 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp12)))
private theorem fact1142 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic59 _ _ _ Shared00.fact1173 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1143 : ¬(T1Space (sp4)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1145 : ¬(T2Space (sp4)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1146 : TopologyByExample.DSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact897 Shared00.fact1153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1147 : TopologyByExample.WellFilteredSpace (sp4) :=
  propLogic64 _ _ _ Shared02.fact154 Shared00.fact1178 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1148 : TopologyByExample.SoberSpace (sp4) :=
  propLogic64 _ _ _ Shared02.fact147 Shared00.fact1170 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic59 _ _ _ Shared00.fact1121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1150 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact898 Shared00.fact1163 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic59 _ _ _ Shared00.fact1122 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic59 _ _ _ Shared00.fact1133 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1153 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact880 Shared00.fact1147 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1154 : ¬(CompactSpace (sp4)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1155 : LocallyCompactSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact879 Shared00.fact1159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1156 : PrespectralSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact877 Shared00.fact1142 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1157 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic59 _ _ _ Shared00.fact1136 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1160 : ¬(Finite (sp4)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1161 : ¬(Countable (sp4)) :=
  propLogic59 _ _ _ Shared00.fact1149 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1162 : FirstCountableTopology (sp4) :=
  propLogic64 _ _ _ Shared03.fact885 Shared00.fact1157 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1163 : SecondCountableTopology (sp4) :=
  propLogic64 _ _ _ Shared03.fact902 Shared00.fact1167 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1164 : BaireSpace (sp4) :=
  propLogic64 _ _ _ Shared03.fact944 Shared00.fact1132 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1165 : T0Space (sp4) :=
  propLogic64 _ _ _ Shared03.fact906 Shared00.fact1176 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (sp41))))
private theorem fact1166 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact985 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1167 : ¬(T1Space (sp5)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1168 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1169 : ¬(T2Space (sp5)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1170 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact962 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1171 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact990 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1172 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact982 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1173 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic59 _ _ _ Shared01.fact939 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1174 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact898 Shared01.fact975 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1175 : TopologyByExample.BSpace (sp12) :=
  propLogic64 _ _ _ Shared00.fact307 fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp41)))
private theorem fact1176 : TopologyByExample.BSpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact876 fact1175 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1177 : TopologyByExample.CSpace (sp12) :=
  propLogic64 _ _ _ Shared00.fact309 Shared03.fact514 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp41)))
private theorem fact1178 : TopologyByExample.CSpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact896 fact1177 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1179 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact880 Shared01.fact959 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1180 : ¬(CompactSpace (sp5)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1181 : LocallyCompactSpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact879 Shared01.fact969 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1182 : PrespectralSpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact877 Shared01.fact956 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1183 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic59 _ _ _ Shared01.fact949 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1186 : ¬(Finite (sp5)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1187 : ¬(Countable (sp5)) :=
  propLogic59 _ _ _ Shared01.fact961 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1188 : FirstCountableTopology (sp5) :=
  propLogic64 _ _ _ Shared03.fact885 Shared01.fact966 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1189 : SecondCountableTopology (sp5) :=
  propLogic64 _ _ _ Shared03.fact902 Shared01.fact981 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1190 : BaireSpace (sp5) :=
  propLogic64 _ _ _ Shared03.fact944 Shared01.fact947 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1191 : T0Space (sp5) :=
  propLogic64 _ _ _ Shared03.fact906 Shared01.fact987 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1192 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic59 _ _ _ Shared03.fact534 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1193 : ¬(T1Space (sp15)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1195 : ¬(T2Space (sp15)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1196 : TopologyByExample.DSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact897 Shared03.fact523 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1197 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic64 _ _ _ Shared02.fact154 Shared03.fact538 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1198 : TopologyByExample.SoberSpace (sp15) :=
  propLogic64 _ _ _ Shared02.fact147 Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1199 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic59 _ _ _ Shared03.fact506 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1200 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact898 Shared03.fact530 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1201 : TopologyByExample.BSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact876 fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1202 : TopologyByExample.CSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact896 Shared03.fact514 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1203 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact880 Shared03.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1204 : ¬(CompactSpace (sp15)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1205 : LocallyCompactSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact879 Shared03.fact528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1206 : PrespectralSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact877 Shared03.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1207 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic59 _ _ _ Shared03.fact515 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1210 : ¬(Finite (sp15)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1211 : ¬(Countable (sp15)) :=
  propLogic59 _ _ _ Shared03.fact522 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1212 : FirstCountableTopology (sp15) :=
  propLogic64 _ _ _ Shared03.fact885 Shared03.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1213 : SecondCountableTopology (sp15) :=
  propLogic64 _ _ _ Shared03.fact902 Shared03.fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1214 : BaireSpace (sp15) :=
  propLogic64 _ _ _ Shared03.fact944 Shared03.fact513 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1215 : T0Space (sp15) :=
  propLogic64 _ _ _ Shared03.fact906 Shared03.fact535 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1216 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic36 _ _ fact446 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1217 : ¬(T1Space (sp35)) :=
  have _h2471 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1218 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2474 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1219 : ¬(T2Space (sp35)) :=
  have _h2477 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1220 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic36 _ _ fact450 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1221 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic36 _ _ fact451 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1222 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic36 _ _ fact452 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1223 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic71 _ _ fact453 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1224 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic97 _ _ _ fact454 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1225 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic36 _ _ fact455 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1226 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic36 _ _ fact456 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1227 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic37 _ _ fact457 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1228 : ¬(CompactSpace (sp35)) :=
  propLogic36 _ _ fact458 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1229 : LocallyCompactSpace (sp35) :=
  propLogic37 _ _ fact459 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1230 : ¬(PrespectralSpace (sp35)) :=
  propLogic36 _ _ fact460 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1231 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic37 _ _ fact461 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1232 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic36 _ _ fact462 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1233 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2506 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1234 : ¬(Finite (sp35)) :=
  propLogic36 _ _ fact464 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1235 : ¬(Countable (sp35)) :=
  propLogic36 _ _ fact465 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1236 : FirstCountableTopology (sp35) :=
  propLogic37 _ _ fact466 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1237 : SecondCountableTopology (sp35) :=
  propLogic37 _ _ fact467 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1238 : BaireSpace (sp35) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1239 : T0Space (sp35) :=
  propLogic37 _ _ fact469 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1240 : TopologyByExample.TDSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact278 Shared00.fact326 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1241 : ¬(T1Space (sp57)) :=
  propLogic59 _ _ _ Shared03.fact1008 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1242 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact994 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(T2Space (sp57)) :=
  propLogic59 _ _ _ Shared03.fact1010 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact988 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact1003 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact1004 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic57 _ _ _ Shared03.fact243 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic64 _ _ _ fact12 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(CompactSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : LocallyCompactSpace (sp57) :=
  propLogic64 _ _ _ fact15 Shared03.fact985 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(PrespectralSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact977 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact1014 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(Finite (sp57)) :=
  propLogic59 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(Countable (sp57)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : FirstCountableTopology (sp57) :=
  propLogic64 _ _ _ fact245 Shared03.fact992 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : SecondCountableTopology (sp57) :=
  propLogic64 _ _ _ fact295 Shared03.fact1000 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : BaireSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact256 Shared03.fact972 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : T0Space (sp57) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact1002 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic36 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1265 : Nonempty (sp44) := by
  have h2572 : Nonempty (ℝ × ℝ) := condition53
  let : Nonempty (ℝ × ℝ) := h2572
  have h2571 : Nonempty (sp44) := inferInstance
  exact h2571
private theorem fact1266 : ¬(T1Space (sp20)) :=
  have _h2573 : Nonempty (sp44) := condition1265
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2576 : Nonempty (sp44) := condition1265
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1268 : ¬(T2Space (sp20)) :=
  have _h2579 : Nonempty (sp44) := condition1265
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1269 : TopologyByExample.DSpace (sp20) :=
  propLogic37 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic36 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic36 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic71 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1273 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic97 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic36 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic36 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1276 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic37 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1277 : ¬(CompactSpace (sp20)) :=
  propLogic36 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1278 : LocallyCompactSpace (sp20) :=
  propLogic37 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1279 : ¬(PrespectralSpace (sp20)) :=
  propLogic36 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1280 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic37 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic36 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2608 : Nonempty (sp44) := condition1265
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1283 : ¬(Finite (sp20)) :=
  propLogic36 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1284 : ¬(Countable (sp20)) :=
  propLogic36 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1285 : FirstCountableTopology (sp20) :=
  propLogic37 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1286 : SecondCountableTopology (sp20) :=
  propLogic37 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1287 : BaireSpace (sp20) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1288 : T0Space (sp20) :=
  propLogic37 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1289 : TopologyByExample.TDSpace (sp49) :=
  propLogic37 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1290 : ¬(T1Space (sp49)) :=
  have _h2625 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1291 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2628 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1292 : ¬(T2Space (sp49)) :=
  have _h2631 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1293 : TopologyByExample.DSpace (sp49) :=
  propLogic37 _ _ fact546 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1294 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic36 _ _ fact547 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1295 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic36 _ _ fact548 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1296 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic71 _ _ fact549 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1297 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic97 _ _ _ fact550 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1298 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic36 _ _ fact551 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1299 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic36 _ _ fact552 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1300 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic37 _ _ fact553 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1301 : ¬(CompactSpace (sp49)) :=
  propLogic36 _ _ fact554 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1302 : LocallyCompactSpace (sp49) :=
  propLogic37 _ _ fact555 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1303 : ¬(PrespectralSpace (sp49)) :=
  propLogic36 _ _ fact556 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1304 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic37 _ _ fact557 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1305 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic36 _ _ fact558 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2660 : Nonempty (sp66) := condition592
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1307 : ¬(Finite (sp49)) :=
  propLogic36 _ _ fact560 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1308 : ¬(Countable (sp49)) :=
  propLogic36 _ _ fact561 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1309 : FirstCountableTopology (sp49) :=
  propLogic37 _ _ fact562 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1310 : SecondCountableTopology (sp49) :=
  propLogic37 _ _ fact563 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1311 : BaireSpace (sp49) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1312 : T0Space (sp49) :=
  propLogic37 _ _ fact565 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1313 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic59 _ _ _ Shared03.fact83 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : ¬(T1Space (sp59)) :=
  propLogic59 _ _ _ Shared03.fact103 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic59 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : ¬(T2Space (sp59)) :=
  propLogic59 _ _ _ Shared03.fact104 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : TopologyByExample.DSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact269 Shared03.fact88 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact282 Shared03.fact90 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : TopologyByExample.SoberSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact277 Shared03.fact89 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic59 _ _ _ Shared03.fact84 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic57 _ _ _ Shared03.fact275 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic57 _ _ _ Shared03.fact250 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic57 _ _ _ Shared03.fact259 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic64 _ _ _ fact12 Shared03.fact96 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1325 : ¬(CompactSpace (sp59)) :=
  propLogic57 _ _ _ Shared03.fact263 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1326 : LocallyCompactSpace (sp59) :=
  propLogic64 _ _ _ fact15 Shared03.fact87 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1327 : ¬(PrespectralSpace (sp59)) :=
  propLogic57 _ _ _ Shared03.fact264 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1328 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact262 Shared03.fact93 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic57 _ _ _ Shared03.fact273 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic59 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1331 : ¬(Finite (sp59)) :=
  propLogic59 _ _ _ Shared03.fact98 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1332 : ¬(Countable (sp59)) :=
  propLogic57 _ _ _ Shared03.fact267 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1333 : FirstCountableTopology (sp59) :=
  propLogic64 _ _ _ fact245 Shared03.fact100 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1334 : SecondCountableTopology (sp59) :=
  propLogic64 _ _ _ fact295 Shared03.fact99 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : BaireSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact256 Shared03.fact91 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared03.fact280 Shared03.fact82 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : TopologyByExample.TDSpace (sp64) :=
  propLogic15 _ _ Shared03.fact278 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1338 : ¬(T1Space (sp64)) :=
  have _h2725 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1339 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2728 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1340 : ¬(T2Space (sp64)) :=
  have _h2731 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1341 : TopologyByExample.DSpace (sp64) :=
  propLogic15 _ _ Shared03.fact269 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1342 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic15 _ _ Shared03.fact282 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1343 : TopologyByExample.SoberSpace (sp64) :=
  propLogic15 _ _ Shared03.fact277 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic12 _ _ Shared03.fact243 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1345 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic98 _ _ _ Shared03.fact275 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1346 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic13 _ _ Shared03.fact250 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1347 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic13 _ _ Shared03.fact259 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1348 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic15 _ _ fact12 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1349 : ¬(CompactSpace (sp64)) :=
  propLogic13 _ _ Shared03.fact263 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1350 : LocallyCompactSpace (sp64) :=
  propLogic15 _ _ fact15 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1351 : ¬(PrespectralSpace (sp64)) :=
  propLogic13 _ _ Shared03.fact264 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1352 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic15 _ _ Shared03.fact262 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1353 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic13 _ _ Shared03.fact273 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1354 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2760 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1355 : ¬(Finite (sp64)) :=
  propLogic13 _ _ Shared03.fact271 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1356 : ¬(Countable (sp64)) :=
  propLogic13 _ _ Shared03.fact267 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1357 : FirstCountableTopology (sp64) :=
  propLogic15 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1358 : SecondCountableTopology (sp64) :=
  propLogic15 _ _ fact295 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1359 : BaireSpace (sp64) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1360 : T0Space (sp64) :=
  propLogic15 _ _ Shared03.fact280 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic13 _ _ fact566 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1362 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic13 _ _ fact571 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1363 : ¬(T1Space (sp14)) :=
  propLogic3 _ _ fact1362 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp14)))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic13 _ _ fact572 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1365 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic0 _ _ fact1364 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp14)))
private theorem fact1366 : TopologyByExample.PathPreconnectedSpace (sp14) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp37)))
private theorem fact1367 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp37)) :=
  have _h2789 : Nonempty (sp61) := condition567
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact1368 : ¬(TopologyByExample.ArcConnectedSpace (sp14)) :=
  propLogic12 _ _ fact1367 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp37)))
private theorem fact1369 : ¬(T2Space (sp14)) :=
  propLogic25 _ _ _ fact1366 fact1368 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp14)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic13 _ _ fact573 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic12 _ _ fact574 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic98 _ _ _ fact575 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic13 _ _ fact576 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic13 _ _ fact577 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic15 _ _ fact578 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1376 : CompactSpace (sp14) :=
  propLogic15 _ _ fact579 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1377 : LocallyCompactSpace (sp14) :=
  propLogic15 _ _ fact580 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1378 : ¬(PrespectralSpace (sp14)) :=
  propLogic13 _ _ fact581 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1379 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic15 _ _ fact582 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic13 _ _ fact583 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic25 _ _ _ fact1377 fact1378 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp14)))
private theorem fact1382 : ¬(Finite (sp14)) :=
  propLogic13 _ _ fact585 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1383 : ¬(Countable (sp14)) :=
  propLogic13 _ _ fact586 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1384 : FirstCountableTopology (sp14) :=
  propLogic15 _ _ fact587 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1385 : SecondCountableTopology (sp14) :=
  propLogic15 _ _ fact588 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1386 : BaireSpace (sp14) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1387 : T0Space (sp14) :=
  propLogic15 _ _ fact590 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1388 : TopologyByExample.TDSpace (sp65) :=
  propLogic15 _ _ Shared03.fact278 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1389 : ¬(T1Space (sp65)) :=
  have _h2832 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2835 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1391 : ¬(T2Space (sp65)) :=
  have _h2838 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1392 : TopologyByExample.DSpace (sp65) :=
  propLogic15 _ _ Shared03.fact269 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1393 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic15 _ _ Shared03.fact282 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1394 : TopologyByExample.SoberSpace (sp65) :=
  propLogic15 _ _ Shared03.fact277 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic13 _ _ Shared03.fact243 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic13 _ _ Shared03.fact275 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic13 _ _ Shared03.fact250 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic13 _ _ Shared03.fact259 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic15 _ _ fact12 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1400 : CompactSpace (sp65) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1401 : LocallyCompactSpace (sp65) :=
  propLogic15 _ _ fact15 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1402 : ¬(PrespectralSpace (sp65)) :=
  propLogic13 _ _ Shared03.fact264 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1403 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic15 _ _ Shared03.fact262 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic13 _ _ Shared03.fact273 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2867 : Nonempty (ℝ × ℝ) := condition53
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1406 : ¬(Finite (sp65)) :=
  propLogic13 _ _ Shared03.fact271 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1407 : ¬(Countable (sp65)) :=
  propLogic13 _ _ Shared03.fact267 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1408 : FirstCountableTopology (sp65) :=
  propLogic15 _ _ fact245 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1409 : SecondCountableTopology (sp65) :=
  propLogic15 _ _ fact295 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1410 : BaireSpace (sp65) :=
  propLogic15 _ _ Shared03.fact256 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1411 : T0Space (sp65) :=
  propLogic15 _ _ Shared03.fact280 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic38 _ _ _ Shared02.fact770 («conditional_rule.sum-t-d» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1413 : ¬(T1Space (sp2)) :=
  propLogic38 _ _ _ Shared02.fact772 («conditional_rule.sum-t1» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic38 _ _ _ Shared02.fact766 («conditional_rule.sum-kc-space» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1415 : ¬(T2Space (sp2)) :=
  propLogic38 _ _ _ Shared02.fact773 («conditional_rule.sum-t2» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1416 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact989 («conditional_rule.sum-d-space» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1417 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact1012 («conditional_rule.sum-well-filtered» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1418 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact1005 («conditional_rule.sum-sober» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic38 _ _ _ Shared02.fact756 («conditional_rule.sum-alexandrov» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1420 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic65 _ _ _ fact624 Shared03.fact998 («conditional_rule.sum-scott» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact971 («conditional_rule.sum-b-space» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic40 _ _ _ Shared03.fact974 («conditional_rule.sum-c-space» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact762 Shared03.fact987 («conditional_rule.sum-core-compact» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1424 : ¬(CompactSpace (sp2)) :=
  propLogic38 _ _ _ Shared02.fact760 («conditional_rule.sum-compact» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1425 : LocallyCompactSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact767 Shared03.fact996 («conditional_rule.sum-locally-compact» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1426 : PrespectralSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact761 Shared03.fact983 («conditional_rule.sum-compact-open-basis» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1427 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic65 _ _ _ Shared02.fact759 Shared03.fact978 («conditional_rule.sum-coherent» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic38 _ _ _ Shared02.fact768 («conditional_rule.sum-noetherian» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic38 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1430 : ¬(Finite (sp2)) :=
  propLogic38 _ _ _ Shared02.fact764 («conditional_rule.sum-finite» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1431 : ¬(Countable (sp2)) :=
  propLogic38 _ _ _ Shared02.fact763 («conditional_rule.sum-countable» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1432 : FirstCountableTopology (sp2) :=
  propLogic65 _ _ _ Shared02.fact765 Shared03.fact993 («conditional_rule.sum-first-countable» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1433 : SecondCountableTopology (sp2) :=
  propLogic65 _ _ _ Shared02.fact769 Shared03.fact1001 («conditional_rule.sum-second-countable» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1434 : BaireSpace (sp40) :=
  propLogic65 _ _ _ Shared03.fact944 Shared02.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1435 : BaireSpace (sp2) :=
  propLogic65 _ _ _ fact1434 Shared03.fact973 («conditional_rule.sum-baire» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1436 : T0Space (sp2) :=
  propLogic65 _ _ _ Shared02.fact771 Shared03.fact1007 («conditional_rule.sum-t0» (X := (sp40)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1437 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic38 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1438 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic59 _ _ _ fact1437 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1439 : ¬(T1Space (sp10)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1440 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1441 : ¬(T2Space (sp10)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1442 : TopologyByExample.DSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact510 Shared02.fact958 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1443 : TopologyByExample.DSpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact897 fact1442 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1444 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact512 Shared02.fact965 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1445 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic64 _ _ _ Shared02.fact154 fact1444 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1446 : TopologyByExample.SoberSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact511 Shared02.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1447 : TopologyByExample.SoberSpace (sp10) :=
  propLogic64 _ _ _ Shared02.fact147 fact1446 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1448 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic38 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic59 _ _ _ fact1448 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1450 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic65 _ _ _ Shared02.fact401 Shared03.fact962 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1451 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact898 fact1450 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic40 _ _ _ Shared03.fact942 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1453 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic59 _ _ _ fact1452 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1454 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic40 _ _ _ Shared03.fact941 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic59 _ _ _ fact1454 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1456 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact520 Shared03.fact953 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1457 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact880 fact1456 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1458 : ¬(CompactSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1459 : LocallyCompactSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact509 Shared03.fact952 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1460 : LocallyCompactSpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact879 fact1459 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1461 : PrespectralSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact518 Shared03.fact950 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1462 : PrespectralSpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact877 fact1461 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1463 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic65 _ _ _ Shared02.fact390 Shared03.fact975 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1464 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic64 _ _ _ Shared02.fact125 fact1463 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1466 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1467 : ¬(Finite (sp10)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1468 : ¬(Countable (sp30)) :=
  propLogic38 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1469 : ¬(Countable (sp10)) :=
  propLogic59 _ _ _ fact1468 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1470 : FirstCountableTopology (sp30) :=
  propLogic65 _ _ _ Shared03.fact525 Shared03.fact957 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1471 : FirstCountableTopology (sp10) :=
  propLogic64 _ _ _ Shared03.fact885 fact1470 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1472 : SecondCountableTopology (sp30) :=
  propLogic65 _ _ _ Shared03.fact501 Shared03.fact956 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1473 : SecondCountableTopology (sp10) :=
  propLogic64 _ _ _ Shared03.fact902 fact1472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1474 : BaireSpace (sp30) :=
  propLogic65 _ _ _ Shared02.fact389 Shared03.fact945 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1475 : BaireSpace (sp10) :=
  propLogic64 _ _ _ Shared03.fact944 fact1474 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1476 : T0Space (sp30) :=
  propLogic65 _ _ _ Shared03.fact500 Shared03.fact937 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1477 : T0Space (sp10) :=
  propLogic64 _ _ _ Shared03.fact906 fact1476 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp30)))
private theorem fact1478 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic57 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1479 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic59 _ _ _ fact1478 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1480 : ¬(T1Space (sp11)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1481 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1482 : ¬(T2Space (sp11)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1483 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic59 _ _ _ Shared03.fact988 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1484 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic59 _ _ _ fact1483 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1485 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic59 _ _ _ Shared03.fact1003 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1486 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic59 _ _ _ fact1485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1487 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic59 _ _ _ Shared03.fact1004 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1488 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic59 _ _ _ fact1487 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic57 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1490 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic59 _ _ _ fact1489 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1491 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic64 _ _ _ Shared02.fact401 Shared03.fact997 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1492 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact898 fact1491 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1493 : TopologyByExample.BSpace (sp34) :=
  propLogic64 _ _ _ Shared03.fact507 Shared00.fact307 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1494 : TopologyByExample.BSpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact876 fact1493 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1495 : TopologyByExample.CSpace (sp34) :=
  propLogic64 _ _ _ Shared03.fact508 Shared00.fact309 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : TopologyByExample.CSpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact896 fact1495 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1497 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic64 _ _ _ Shared03.fact520 Shared03.fact986 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact880 fact1497 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1499 : ¬(CompactSpace (sp11)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1500 : LocallyCompactSpace (sp34) :=
  propLogic64 _ _ _ Shared03.fact509 Shared03.fact985 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : LocallyCompactSpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact879 fact1500 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1502 : PrespectralSpace (sp34) :=
  propLogic64 _ _ _ Shared03.fact518 Shared03.fact982 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : PrespectralSpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact877 fact1502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1504 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic64 _ _ _ Shared02.fact390 Shared03.fact977 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic64 _ _ _ Shared02.fact125 fact1504 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1506 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1508 : ¬(Finite (sp11)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1509 : ¬(Countable (sp34)) :=
  propLogic57 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : ¬(Countable (sp11)) :=
  propLogic59 _ _ _ fact1509 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1511 : FirstCountableTopology (sp34) :=
  propLogic64 _ _ _ Shared03.fact525 Shared03.fact992 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : FirstCountableTopology (sp11) :=
  propLogic64 _ _ _ Shared03.fact885 fact1511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1513 : SecondCountableTopology (sp34) :=
  propLogic64 _ _ _ Shared03.fact501 Shared03.fact1000 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : SecondCountableTopology (sp11) :=
  propLogic64 _ _ _ Shared03.fact902 fact1513 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1515 : BaireSpace (sp34) :=
  propLogic64 _ _ _ Shared02.fact389 Shared03.fact972 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : BaireSpace (sp11) :=
  propLogic64 _ _ _ Shared03.fact944 fact1515 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1517 : T0Space (sp34) :=
  propLogic64 _ _ _ Shared03.fact500 Shared03.fact1002 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : T0Space (sp11) :=
  propLogic64 _ _ _ Shared03.fact906 fact1517 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp34)))
private theorem fact1519 : TopologyByExample.DSpace (sp40) :=
  propLogic65 _ _ _ Shared03.fact897 Shared03.fact510 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1520 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact154 Shared03.fact512 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1521 : TopologyByExample.SoberSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact147 Shared03.fact511 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1522 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic36 _ _ fact682 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1523 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h3105 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h3105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1524 : Nonempty (sp23) := by
  have h3106 : Nonempty TopologyByExample.PowerNatScottSpace := condition1523
  let : Nonempty TopologyByExample.PowerNatScottSpace := h3106
  have h3104 : Nonempty (sp23) := inferInstance
  exact h3104
private theorem fact1525 : ¬(T1Space (sp7)) :=
  have _h3107 : Nonempty (sp23) := condition1524
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3110 : Nonempty (sp23) := condition1524
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1527 : ¬(T2Space (sp7)) :=
  have _h3113 : Nonempty (sp23) := condition1524
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1528 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic36 _ _ fact686 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic36 _ _ fact687 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic36 _ _ fact688 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic71 _ _ fact689 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic97 _ _ _ fact690 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic36 _ _ fact691 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic36 _ _ fact692 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1535 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic37 _ _ fact693 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1536 : CompactSpace (sp7) :=
  propLogic37 _ _ fact694 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1537 : LocallyCompactSpace (sp7) :=
  propLogic37 _ _ fact695 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1538 : PrespectralSpace (sp7) :=
  propLogic37 _ _ fact696 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic37 _ _ fact697 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic36 _ _ fact698 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3142 : Nonempty (sp23) := condition1524
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1542 : ¬(Finite (sp7)) :=
  propLogic36 _ _ fact700 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1543 : ¬(Countable (sp7)) :=
  propLogic36 _ _ fact701 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1544 : FirstCountableTopology (sp7) :=
  propLogic37 _ _ fact702 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1545 : SecondCountableTopology (sp7) :=
  propLogic37 _ _ fact703 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1546 : BaireSpace (sp7) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1547 : T0Space (sp7) :=
  propLogic37 _ _ fact705 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1548 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic57 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1549 : ¬(T1Space (sp9)) :=
  propLogic57 _ _ _ Shared02.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic57 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1551 : ¬(T2Space (sp9)) :=
  propLogic57 _ _ _ Shared02.fact402 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1552 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact989 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact1012 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1554 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact1005 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic57 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1556 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic64 _ _ _ Shared02.fact401 Shared03.fact998 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1557 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact971 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic59 _ _ _ Shared03.fact974 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1559 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic64 _ _ _ Shared03.fact520 Shared03.fact987 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1560 : CompactSpace (sp9) :=
  propLogic64 _ _ _ Shared03.fact516 Shared03.fact981 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1561 : LocallyCompactSpace (sp9) :=
  propLogic64 _ _ _ Shared03.fact509 Shared03.fact996 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1562 : PrespectralSpace (sp9) :=
  propLogic64 _ _ _ Shared03.fact518 Shared03.fact983 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic64 _ _ _ Shared02.fact390 Shared03.fact978 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic57 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic57 _ _ _ Shared02.fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1566 : ¬(Finite (sp9)) :=
  propLogic57 _ _ _ Shared02.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1567 : ¬(Countable (sp9)) :=
  propLogic57 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1568 : FirstCountableTopology (sp9) :=
  propLogic64 _ _ _ Shared03.fact525 Shared03.fact993 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1569 : SecondCountableTopology (sp9) :=
  propLogic64 _ _ _ Shared03.fact501 Shared03.fact1001 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1570 : BaireSpace (sp9) :=
  propLogic64 _ _ _ Shared02.fact389 Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1571 : T0Space (sp9) :=
  propLogic64 _ _ _ Shared03.fact500 Shared03.fact1007 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1572 : ¬(T1Space (sp30)) :=
  propLogic38 _ _ _ Shared02.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic38 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1574 : ¬(T2Space (sp30)) :=
  propLogic38 _ _ _ Shared02.fact402 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1575 : CompactSpace (sp30) :=
  propLogic65 _ _ _ Shared03.fact516 Shared03.fact979 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1576 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic38 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic38 _ _ _ Shared02.fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1578 : ¬(Finite (sp30)) :=
  propLogic38 _ _ _ Shared02.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1579 : ¬(T1Space (sp34)) :=
  propLogic59 _ _ _ Shared03.fact1008 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1580 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic59 _ _ _ Shared03.fact994 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1581 : ¬(T2Space (sp34)) :=
  propLogic59 _ _ _ Shared03.fact1010 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1582 : CompactSpace (sp34) :=
  propLogic64 _ _ _ Shared03.fact516 Shared03.fact980 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1583 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic57 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1584 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic59 _ _ _ Shared03.fact1014 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1585 : ¬(Finite (sp34)) :=
  propLogic59 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact13, fact14, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_true fact13) (dec_false fact14) (dec_true fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact26, realises30⟩
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact50, realises61⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact51, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact51) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_true fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact77, realises78⟩
-- 00000000000101010000000: sum(plane, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43008 : Nat).testBit i.val) :=
  Core.mk_realises 43008 (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_true fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43008 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact101, realises90⟩
-- 10000000000101010000000: sum(plane, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (43009 : Nat).testBit i.val) :=
  Core.mk_realises 43009 (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_true fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43009 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact125, realises91⟩
-- 00001000000101010000000: sum(plane, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43024 : Nat).testBit i.val) :=
  Core.mk_realises 43024 (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43024 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact149, realises92⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact173, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact197, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact198, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact198) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact222, realises101⟩
-- 10000000000101010000100: sum(plane, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness280 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises280 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  Core.mk_realises 1091585 (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact246) (dec_false fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact249, realises280⟩
-- 00000000011111110000100: sum(power-nat-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness311 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises311 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  Core.mk_realises 1113600 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_true fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow311 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact273, realises311⟩
-- 10001000000101000000110: sum(plane, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness342 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises342 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  Core.mk_realises 3155985 (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_true fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_true fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow342 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact298, realises342⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_true fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact322, realises343⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact344) (dec_false fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact346, realises360⟩
-- 00000000111101100000110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness362 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact348, fact349, fact350, fact351, fact353, fact355, fact357, fact359, fact361, fact364, fact366, fact368, fact369, fact371, fact373, fact375, fact376, fact377, fact378, fact380, fact382, fact384, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises362 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  Core.mk_realises 3174144 (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_true fact361) (dec_true fact364) (dec_true fact366) (dec_true fact368) (dec_false fact369) (dec_true fact371) (dec_true fact373) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact380) (dec_true fact382) (dec_true fact384) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow362 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact388, realises362⟩
-- 00000000111111100000110: sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness370 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact347, fact389, fact390, fact391, fact352, fact354, fact356, fact358, fact360, fact363, fact365, fact367, fact392, fact370, fact372, fact374, fact393, fact394, fact395, fact379, fact381, fact383, fact385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises370 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  Core.mk_realises 3178240 (dec_false fact347) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact352) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_true fact360) (dec_true fact363) (dec_true fact365) (dec_true fact367) (dec_true fact392) (dec_true fact370) (dec_true fact372) (dec_false fact374) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact379) (dec_true fact381) (dec_true fact383) (dec_false fact385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact387, realises370⟩
-- 00001110000000010000110: sum(rationals, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness376 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) := ⟨fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises376 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  Core.mk_realises 3178608 (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_true fact400) (dec_true fact401) (dec_true fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_false fact418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow376 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, fact419, realises376⟩
-- 00001110000010010000110: open-extension(sum(rationals, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness384 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) := ⟨fact420, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises384 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  Core.mk_realises 3182704 (dec_false fact420) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_true fact443) (dec_false fact444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow384 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))), inferInstance, fact445, realises384⟩
-- 00000000000101010000110: sum(plane, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness387 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises387 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  Core.mk_realises 3188736 (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_true fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_true fact467) (dec_false fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow387 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact469, realises387⟩
-- 10000000000101010000110: sum(plane, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness388 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises388 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  Core.mk_realises 3188737 (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_true fact491) (dec_false fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow388 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact493, realises388⟩
-- 00001000000101010000110: sum(plane, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness389 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises389 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  Core.mk_realises 3188752 (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_true fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_true fact515) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow389 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact517, realises389⟩
-- 10001000000101010000110: sum(plane, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness390 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises390 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  Core.mk_realises 3188753 (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_true fact539) (dec_false fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow390 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact541, realises390⟩
-- 11001000000101010000110: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness391 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises391 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  Core.mk_realises 3188755 (dec_true fact542) (dec_true fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_true fact563) (dec_false fact564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow391 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact565, realises391⟩
-- 00000000000111010000110: open-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness395 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact566, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises395 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  Core.mk_realises 3192832 (dec_false fact566) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_true fact579) (dec_true fact580) (dec_false fact581) (dec_true fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_true fact588) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow395 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact590, realises395⟩
-- 10001000000111010000110: open-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness398 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact591, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises398 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  Core.mk_realises 3192849 (dec_true fact591) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_true fact604) (dec_true fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_true fact613) (dec_false fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow398 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact615, realises398⟩
-- 00000000100101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness408 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises408 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  Core.mk_realises 3205376 (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_false fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_false fact639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact640, realises408⟩
-- 00000000111101110000110: sum(khalimsky-line, sum(power-nat-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness410 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact642, fact643, fact644, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact659, fact661, fact662, fact664, fact666, fact668, fact669, fact670, fact671, fact673, fact675, fact677, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises410 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  Core.mk_realises 3206912 (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_false fact653) (dec_true fact655) (dec_true fact657) (dec_true fact659) (dec_true fact661) (dec_false fact662) (dec_true fact664) (dec_true fact666) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact673) (dec_true fact675) (dec_true fact677) (dec_false fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow410 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact681, realises410⟩
-- 00000000000111110000110: sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness411 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises411 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  Core.mk_realises 3209216 (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_true fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow411 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact705, realises411⟩
-- 00000000111111110000110: sum(power-nat-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness418 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact641, fact706, fact707, fact708, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact709, fact663, fact665, fact667, fact710, fact711, fact712, fact672, fact674, fact676, fact678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises418 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  Core.mk_realises 3211008 (dec_false fact641) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_true fact654) (dec_true fact656) (dec_true fact658) (dec_true fact660) (dec_true fact709) (dec_true fact663) (dec_true fact665) (dec_true fact667) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact672) (dec_true fact674) (dec_true fact676) (dec_false fact678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow418 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact680, realises418⟩
-- 00000000111111100001110: sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness452 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact824, Shared02.fact826, Shared02.fact818, Shared02.fact827, Shared02.fact816, Shared02.fact828, Shared02.fact823, Shared02.fact805, Shared02.fact821, Shared02.fact807, Shared02.fact810, Shared02.fact814, Shared02.fact812, Shared02.fact819, Shared02.fact813, Shared02.fact811, fact713, Shared02.fact831, fact714, Shared02.fact815, Shared02.fact817, Shared02.fact822, Shared02.fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises452 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  Core.mk_realises 3702528 (dec_false Shared02.fact824) (dec_false Shared02.fact826) (dec_false Shared02.fact818) (dec_false Shared02.fact827) (dec_false Shared02.fact816) (dec_false Shared02.fact828) (dec_false Shared02.fact823) (dec_false Shared02.fact805) (dec_true Shared02.fact821) (dec_true Shared02.fact807) (dec_true Shared02.fact810) (dec_true Shared02.fact814) (dec_true Shared02.fact812) (dec_true Shared02.fact819) (dec_true Shared02.fact813) (dec_false Shared02.fact811) (dec_false fact713) (dec_false Shared02.fact831) (dec_false fact714) (dec_true Shared02.fact815) (dec_true Shared02.fact817) (dec_true Shared02.fact822) (dec_false Shared02.fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow452 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact825, realises452⟩
-- 10000001111111100001110: sum(poset-two-zeros, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness453 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact715, fact716, fact717, fact718, Shared02.fact866, fact719, fact720, fact721, Shared02.fact868, fact722, fact723, fact724, fact725, fact726, fact727, Shared02.fact864, fact728, fact729, fact730, Shared02.fact865, fact731, fact732, fact733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises453 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  Core.mk_realises 3702657 (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false Shared02.fact866) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_true Shared02.fact868) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_false Shared02.fact864) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true Shared02.fact865) (dec_true fact731) (dec_true fact732) (dec_false fact733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow453 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact869, realises453⟩
-- 10001000000101000000001: closed-extension(sum(plane, product(cofinite-reals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness529 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact735, fact737, fact738, fact739, fact741, fact743, fact745, fact747, fact749, fact751, fact753, fact755, fact757, fact759, fact761, fact763, fact765, fact766, fact768, fact770, fact772, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises529 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  Core.mk_realises 4204561 (dec_true fact735) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact741) (dec_false fact743) (dec_false fact745) (dec_false fact747) (dec_false fact749) (dec_false fact751) (dec_false fact753) (dec_true fact755) (dec_false fact757) (dec_true fact759) (dec_false fact761) (dec_false fact763) (dec_false fact765) (dec_false fact766) (dec_false fact768) (dec_false fact770) (dec_false fact772) (dec_false fact774) (dec_true fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow529 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204561 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact777, realises529⟩
-- 11001000000101000000001: sum(plane, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness530 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact734, fact778, fact779, fact780, fact740, fact742, fact744, fact746, fact748, fact750, fact752, fact754, fact756, fact758, fact760, fact762, fact764, fact781, fact767, fact769, fact771, fact773, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises530 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  Core.mk_realises 4204563 (dec_true fact734) (dec_true fact778) (dec_false fact779) (dec_false fact780) (dec_true fact740) (dec_false fact742) (dec_false fact744) (dec_false fact746) (dec_false fact748) (dec_false fact750) (dec_false fact752) (dec_true fact754) (dec_false fact756) (dec_true fact758) (dec_false fact760) (dec_false fact762) (dec_false fact764) (dec_false fact781) (dec_false fact767) (dec_false fact769) (dec_false fact771) (dec_false fact773) (dec_true fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow530 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204563 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact776, realises530⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact806, realises580⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact807, fact808, fact810, fact814, fact815, fact809, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact833, fact834, fact835, fact831, fact836, fact837⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact807) (dec_false fact808) (dec_false fact810) (dec_false fact814) (dec_true fact815) (dec_false fact809) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact831) (dec_false fact836) (dec_true fact837)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact838, realises597⟩
-- 00000000000101010000001: sum(plane, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness609 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises609 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  Core.mk_realises 4237312 (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow609 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact862, realises609⟩
-- 10000000000101010000001: closed-extension(sum(plane, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness610 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact863, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises610 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  Core.mk_realises 4237313 (dec_true fact863) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow610 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237313 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact887, realises610⟩
-- 00001000000101010000001: sum(plane, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness611 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises611 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  Core.mk_realises 4237328 (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow611 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237328 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact911, realises611⟩
-- 10001000000101010000001: sum(plane, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness612 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises612 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  Core.mk_realises 4237329 (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow612 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237329 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact935, realises612⟩
-- 11001000000101010000001: sum(plane, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness613 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) := ⟨fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises613 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  Core.mk_realises 4237331 (dec_true fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow613 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237331 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)), inferInstance, fact959, realises613⟩
-- 00001110000101010000001: sum(plane, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness614 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises614 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  Core.mk_realises 4237424 (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964) (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow614 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact983, realises614⟩
-- 10001000000111010000001: open-extension(sum(plane, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness625 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ)))) := ⟨fact984, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises625 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  Core.mk_realises 4241425 (dec_true fact984) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow625 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℝ))), inferInstance, fact1008, realises625⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1032, realises757⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1056, realises826⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1060, fact1065, fact1071, fact1069, fact1072, fact1076, fact1075, fact1059, fact1077, fact1073, fact1074, fact1079, fact1082, fact1078, fact1083, fact1084, fact1085, fact1090, fact1067, fact1063, fact1066, fact1091, fact1092⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1060) (dec_false fact1065) (dec_false fact1071) (dec_false fact1069) (dec_true fact1072) (dec_true fact1076) (dec_true fact1075) (dec_true fact1059) (dec_true fact1077) (dec_true fact1073) (dec_true fact1074) (dec_true fact1079) (dec_false fact1082) (dec_true fact1078) (dec_true fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1090) (dec_false fact1067) (dec_false fact1063) (dec_true fact1066) (dec_false fact1091) (dec_true fact1092)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1058, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1093, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1093) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1117, realises906⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1141, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_true fact1147) (dec_true fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1165, realises935⟩
-- 00000000111101100000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness937 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1176, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises937 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  Core.mk_realises 7368448 (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1176) (dec_true fact1178) (dec_true fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188) (dec_true fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow937 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1191, realises937⟩
-- 00001110111101100000111: sum(khalimsky-line, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness938 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises938 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  Core.mk_realises 7368560 (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_true fact1197) (dec_true fact1198) (dec_false fact1199) (dec_true fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_false fact1204) (dec_true fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_true fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow938 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1215, realises938⟩
-- 00000000111111100000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness949 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨Shared01.fact985, Shared01.fact988, Shared01.fact967, Shared01.fact989, Shared01.fact962, Shared01.fact990, Shared01.fact982, Shared01.fact939, Shared01.fact975, fact1175, fact1177, Shared01.fact959, Shared01.fact953, Shared01.fact969, Shared01.fact956, Shared01.fact949, Shared01.fact971, Shared01.fact991, Shared01.fact963, Shared01.fact961, Shared01.fact966, Shared01.fact981, Shared01.fact947⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises949 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  Core.mk_realises 7372544 (dec_false Shared01.fact985) (dec_false Shared01.fact988) (dec_false Shared01.fact967) (dec_false Shared01.fact989) (dec_false Shared01.fact962) (dec_false Shared01.fact990) (dec_false Shared01.fact982) (dec_false Shared01.fact939) (dec_true Shared01.fact975) (dec_true fact1175) (dec_true fact1177) (dec_true Shared01.fact959) (dec_true Shared01.fact953) (dec_true Shared01.fact969) (dec_true Shared01.fact956) (dec_false Shared01.fact949) (dec_false Shared01.fact971) (dec_false Shared01.fact991) (dec_false Shared01.fact963) (dec_false Shared01.fact961) (dec_true Shared01.fact966) (dec_true Shared01.fact981) (dec_true Shared01.fact947)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow949 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, Shared01.fact987, realises949⟩
-- 00001110111111100000111: product(poset-two-zeros, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness950 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) := ⟨Shared03.fact534, Shared03.fact536, Shared03.fact527, Shared03.fact537, Shared03.fact523, Shared03.fact538, Shared03.fact532, Shared03.fact506, Shared03.fact530, fact362, Shared03.fact514, Shared03.fact521, Shared03.fact517, Shared03.fact528, Shared03.fact519, Shared03.fact515, Shared03.fact529, Shared03.fact539, Shared03.fact524, Shared03.fact522, Shared03.fact526, Shared03.fact531, Shared03.fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises950 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  Core.mk_realises 7372656 (dec_false Shared03.fact534) (dec_false Shared03.fact536) (dec_false Shared03.fact527) (dec_false Shared03.fact537) (dec_true Shared03.fact523) (dec_true Shared03.fact538) (dec_true Shared03.fact532) (dec_false Shared03.fact506) (dec_true Shared03.fact530) (dec_true fact362) (dec_true Shared03.fact514) (dec_true Shared03.fact521) (dec_true Shared03.fact517) (dec_true Shared03.fact528) (dec_true Shared03.fact519) (dec_false Shared03.fact515) (dec_false Shared03.fact529) (dec_false Shared03.fact539) (dec_false Shared03.fact524) (dec_false Shared03.fact522) (dec_true Shared03.fact526) (dec_true Shared03.fact531) (dec_true Shared03.fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow950 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared03.fact535, realises950⟩
-- 00000000000101010000111: closed-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness966 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises966 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  Core.mk_realises 7383040 (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow966 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1239, realises966⟩
-- 10000000000101010000111: sum(plane, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness967 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises967 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  Core.mk_realises 7383041 (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_true fact1261) (dec_true fact1262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow967 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1263, realises967⟩
-- 00001000000101010000111: closed-extension(sum(plane, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness968 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1264, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises968 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  Core.mk_realises 7383056 (dec_false fact1264) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow968 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1288, realises968⟩
-- 10001000000101010000111: closed-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness969 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises969 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  Core.mk_realises 7383057 (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_true fact1310) (dec_true fact1311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow969 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1312, realises969⟩
-- 00001110000101010000111: sum(plane, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness970 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises970 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  Core.mk_realises 7383152 (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_true fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_true fact1333) (dec_true fact1334) (dec_true fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow970 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1336, realises970⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_true fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_true fact1357) (dec_true fact1358) (dec_true fact1359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1360, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared03.fact278, Shared03.fact281, Shared03.fact261, Shared03.fact260, Shared03.fact269, Shared03.fact282, Shared03.fact277, Shared03.fact243, Shared03.fact275, Shared03.fact250, Shared03.fact259, fact12, Shared03.fact263, fact15, Shared03.fact264, Shared03.fact262, Shared03.fact273, Shared03.fact283, Shared03.fact271, Shared03.fact267, fact245, fact295, Shared03.fact256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared03.fact278) (dec_true Shared03.fact281) (dec_true Shared03.fact261) (dec_true Shared03.fact260) (dec_true Shared03.fact269) (dec_true Shared03.fact282) (dec_true Shared03.fact277) (dec_false Shared03.fact243) (dec_false Shared03.fact275) (dec_false Shared03.fact250) (dec_false Shared03.fact259) (dec_true fact12) (dec_false Shared03.fact263) (dec_true fact15) (dec_false Shared03.fact264) (dec_true Shared03.fact262) (dec_false Shared03.fact273) (dec_false Shared03.fact283) (dec_false Shared03.fact271) (dec_false Shared03.fact267) (dec_true fact245) (dec_true fact295) (dec_true Shared03.fact256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared03.fact280, realises972⟩
-- 00000000000111010000111: closed-extension(open-extension(sum(plane, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness978 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1361, fact1363, fact1365, fact1369, fact1362, fact1364, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises978 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  Core.mk_realises 7387136 (dec_false fact1361) (dec_false fact1363) (dec_false fact1365) (dec_false fact1369) (dec_false fact1362) (dec_false fact1364) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_true fact1376) (dec_true fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow978 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1387, realises978⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_true fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1411, realises983⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1436, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1438, fact1439, fact1440, fact1441, fact1443, fact1445, fact1447, fact1449, fact1451, fact1453, fact1455, fact1457, fact1458, fact1460, fact1462, fact1464, fact1465, fact1466, fact1467, fact1469, fact1471, fact1473, fact1475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_true fact1443) (dec_true fact1445) (dec_true fact1447) (dec_false fact1449) (dec_true fact1451) (dec_false fact1453) (dec_false fact1455) (dec_true fact1457) (dec_false fact1458) (dec_true fact1460) (dec_true fact1462) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1469) (dec_true fact1471) (dec_true fact1473) (dec_true fact1475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1477, realises997⟩
-- 00000000111101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness999 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1479, fact1480, fact1481, fact1482, fact1484, fact1486, fact1488, fact1490, fact1492, fact1494, fact1496, fact1498, fact1499, fact1501, fact1503, fact1505, fact1506, fact1507, fact1508, fact1510, fact1512, fact1514, fact1516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises999 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  Core.mk_realises 7401216 (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1484) (dec_false fact1486) (dec_false fact1488) (dec_false fact1490) (dec_true fact1492) (dec_true fact1494) (dec_true fact1496) (dec_true fact1498) (dec_false fact1499) (dec_true fact1501) (dec_true fact1503) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1510) (dec_true fact1512) (dec_true fact1514) (dec_true fact1516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow999 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1518, realises999⟩
-- 00001110111101110000111: sum(khalimsky-line, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1000 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) := ⟨Shared02.fact770, Shared02.fact772, Shared02.fact766, Shared02.fact773, fact1519, fact1520, fact1521, Shared02.fact756, fact624, Shared02.fact757, Shared02.fact758, Shared02.fact762, Shared02.fact760, Shared02.fact767, Shared02.fact761, Shared02.fact759, Shared02.fact768, Shared02.fact774, Shared02.fact764, Shared02.fact763, Shared02.fact765, Shared02.fact769, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1000 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  Core.mk_realises 7401328 (dec_false Shared02.fact770) (dec_false Shared02.fact772) (dec_false Shared02.fact766) (dec_false Shared02.fact773) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_false Shared02.fact756) (dec_true fact624) (dec_true Shared02.fact757) (dec_true Shared02.fact758) (dec_true Shared02.fact762) (dec_false Shared02.fact760) (dec_true Shared02.fact767) (dec_true Shared02.fact761) (dec_true Shared02.fact759) (dec_false Shared02.fact768) (dec_false Shared02.fact774) (dec_false Shared02.fact764) (dec_false Shared02.fact763) (dec_true Shared02.fact765) (dec_true Shared02.fact769) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1000 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared02.fact771, realises1000⟩
-- 00000000000111110000111: closed-extension(sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1001 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1522, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1001 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  Core.mk_realises 7403520 (dec_false fact1522) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1001 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1547, realises1001⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1571, realises1007⟩
-- 00001110100111110000111: sum(power-nat-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1008 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1437, fact1572, fact1573, fact1574, fact1442, fact1444, fact1446, fact1448, fact1450, fact1452, fact1454, fact1456, fact1575, fact1459, fact1461, fact1463, fact1576, fact1577, fact1578, fact1468, fact1470, fact1472, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1008 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  Core.mk_realises 7403888 (dec_false fact1437) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1442) (dec_true fact1444) (dec_true fact1446) (dec_false fact1448) (dec_true fact1450) (dec_false fact1452) (dec_false fact1454) (dec_true fact1456) (dec_true fact1575) (dec_true fact1459) (dec_true fact1461) (dec_true fact1463) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1468) (dec_true fact1470) (dec_true fact1472) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1008 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1476, realises1008⟩
-- 00000000111111110000111: sum(power-nat-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1010 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1478, fact1579, fact1580, fact1581, fact1483, fact1485, fact1487, fact1489, fact1491, fact1493, fact1495, fact1497, fact1582, fact1500, fact1502, fact1504, fact1583, fact1584, fact1585, fact1509, fact1511, fact1513, fact1515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1010 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  Core.mk_realises 7405312 (dec_false fact1478) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1483) (dec_false fact1485) (dec_false fact1487) (dec_false fact1489) (dec_true fact1491) (dec_true fact1493) (dec_true fact1495) (dec_true fact1497) (dec_true fact1582) (dec_true fact1500) (dec_true fact1502) (dec_true fact1504) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1509) (dec_true fact1511) (dec_true fact1513) (dec_true fact1515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1010 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1517, realises1010⟩
-- 00001110111111110000111: power-nat-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1011 : (¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T1Space TopologyByExample.PowerNatScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T2Space TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (CompactSpace TopologyByExample.PowerNatScottSpace) ∧ (LocallyCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (PrespectralSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(Finite TopologyByExample.PowerNatScottSpace)) ∧ (¬(Countable TopologyByExample.PowerNatScottSpace)) ∧ (FirstCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (SecondCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (BaireSpace TopologyByExample.PowerNatScottSpace) := ⟨Shared03.fact533, Shared02.fact397, Shared02.fact399, Shared02.fact402, Shared03.fact510, Shared03.fact512, Shared03.fact511, Shared03.fact503, Shared02.fact401, Shared03.fact507, Shared03.fact508, Shared03.fact520, Shared03.fact516, Shared03.fact509, Shared03.fact518, Shared02.fact390, Shared02.fact400, Shared02.fact404, Shared02.fact394, Shared03.fact502, Shared03.fact525, Shared03.fact501, Shared02.fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1011 : Core.studyRow (TopologyByExample.PowerNatScottSpace) = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  Core.mk_realises 7405424 (dec_false Shared03.fact533) (dec_false Shared02.fact397) (dec_false Shared02.fact399) (dec_false Shared02.fact402) (dec_true Shared03.fact510) (dec_true Shared03.fact512) (dec_true Shared03.fact511) (dec_false Shared03.fact503) (dec_true Shared02.fact401) (dec_true Shared03.fact507) (dec_true Shared03.fact508) (dec_true Shared03.fact520) (dec_true Shared03.fact516) (dec_true Shared03.fact509) (dec_true Shared03.fact518) (dec_true Shared02.fact390) (dec_false Shared02.fact400) (dec_false Shared02.fact404) (dec_false Shared02.fact394) (dec_false Shared03.fact502) (dec_true Shared03.fact525) (dec_true Shared03.fact501) (dec_true Shared02.fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1011 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PowerNatScottSpace), inferInstance, Shared03.fact500, realises1011⟩
-- 00001110111111100001111: product(poset-two-zeros, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1055 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared02.fact674, Shared02.fact677, Shared02.fact667, Shared02.fact679, Shared02.fact662, Shared02.fact680, Shared02.fact673, Shared02.fact652, Shared02.fact670, Shared02.fact653, Shared02.fact655, Shared02.fact660, Shared02.fact658, Shared02.fact668, Shared02.fact659, Shared02.fact656, Shared02.fact669, Shared02.fact683, Shared02.fact664, Shared02.fact661, Shared02.fact665, Shared02.fact672, Shared02.fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1055 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  Core.mk_realises 7896944 (dec_false Shared02.fact674) (dec_false Shared02.fact677) (dec_false Shared02.fact667) (dec_false Shared02.fact679) (dec_true Shared02.fact662) (dec_true Shared02.fact680) (dec_true Shared02.fact673) (dec_false Shared02.fact652) (dec_true Shared02.fact670) (dec_true Shared02.fact653) (dec_true Shared02.fact655) (dec_true Shared02.fact660) (dec_true Shared02.fact658) (dec_true Shared02.fact668) (dec_true Shared02.fact659) (dec_false Shared02.fact656) (dec_false Shared02.fact669) (dec_false Shared02.fact683) (dec_false Shared02.fact664) (dec_true Shared02.fact661) (dec_true Shared02.fact665) (dec_true Shared02.fact672) (dec_true Shared02.fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1055 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact675, realises1055⟩
-- 10001111111111100001111: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1057 : (TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros) ∧ (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.DSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros) ∧ (AlexandrovDiscrete TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.BSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (PrespectralSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(Finite TopologyByExample.PosetTwoZeros)) ∧ (Countable TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (SecondCountableTopology TopologyByExample.PosetTwoZeros) ∧ (BaireSpace TopologyByExample.PosetTwoZeros) := ⟨Shared03.fact309, Shared03.fact310, Shared03.fact300, Shared03.fact311, Shared03.fact296, Shared03.fact312, Shared03.fact307, Shared03.fact284, Shared03.fact305, Shared03.fact285, Shared03.fact288, Shared03.fact294, Shared03.fact290, Shared03.fact293, Shared03.fact291, Shared03.fact289, Shared03.fact302, Shared03.fact313, Shared03.fact297, Shared03.fact295, Shared03.fact298, Shared03.fact306, Shared03.fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1057 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  Core.mk_realises 7897073 (dec_true Shared03.fact309) (dec_false Shared03.fact310) (dec_false Shared03.fact300) (dec_false Shared03.fact311) (dec_true Shared03.fact296) (dec_true Shared03.fact312) (dec_true Shared03.fact307) (dec_true Shared03.fact284) (dec_true Shared03.fact305) (dec_true Shared03.fact285) (dec_true Shared03.fact288) (dec_true Shared03.fact294) (dec_true Shared03.fact290) (dec_true Shared03.fact293) (dec_true Shared03.fact291) (dec_false Shared03.fact289) (dec_false Shared03.fact302) (dec_false Shared03.fact313) (dec_false Shared03.fact297) (dec_true Shared03.fact295) (dec_true Shared03.fact298) (dec_true Shared03.fact306) (dec_true Shared03.fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1057 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PosetTwoZeros), inferInstance, Shared03.fact308, realises1057⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
