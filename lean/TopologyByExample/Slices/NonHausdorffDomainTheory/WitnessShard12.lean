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
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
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
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SimpleProducts
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalitySpaceCoverage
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
import TopologyByExample.Theorems.SpecializationPairs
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
Generated witness proof shard 12 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp2 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp14 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp24 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp25 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp31 := (ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp35 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))
private noncomputable abbrev sp37 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp39 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp42 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp47 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp49 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp51 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp55 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp56 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp57 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Pseudocircle) × (ℚ)
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp64 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp32) :=
  propLogic66 _ _ _ Shared03.fact685 Shared02.fact605 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp32)) :=
  propLogic67 _ _ _ Shared02.fact611 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact595 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp32)) :=
  propLogic67 _ _ _ Shared02.fact615 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp32) :=
  propLogic66 _ _ _ Shared03.fact681 Shared02.fact591 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact616 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact601 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic67 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact599 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact576 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact578 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp32)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact580 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact598 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact619 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp32)) :=
  propLogic67 _ _ _ Shared02.fact592 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : Countable (sp32) :=
  propLogic66 _ _ _ Shared03.fact663 Shared02.fact589 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp32)) :=
  propLogic67 _ _ _ Shared02.fact593 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp32)) :=
  propLogic67 _ _ _ Shared02.fact600 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact577 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp32) :=
  propLogic66 _ _ _ Shared03.fact688 Shared02.fact606 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact685 Shared00.fact410 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(T1Space (sp31)) :=
  propLogic67 _ _ _ Shared00.fact413 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact403 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(T2Space (sp31)) :=
  propLogic67 _ _ _ Shared00.fact414 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact400 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact415 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact406 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic67 _ _ _ Shared00.fact390 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact404 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact391 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact393 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(CompactSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic66 _ _ _ Shared03.fact669 Shared00.fact396 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact416 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(Finite (sp31)) :=
  propLogic67 _ _ _ Shared00.fact401 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : Countable (sp31) :=
  propLogic66 _ _ _ Shared03.fact663 Shared00.fact398 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp31)) :=
  propLogic67 _ _ _ Shared00.fact402 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp31)) :=
  propLogic67 _ _ _ Shared00.fact405 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(BaireSpace (sp31)) :=
  propLogic67 _ _ _ Shared00.fact392 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : T0Space (sp31) :=
  propLogic66 _ _ _ Shared03.fact688 Shared00.fact411 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp35) :=
  propLogic64 _ _ _ Shared03.fact685 Shared02.fact305 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(T1Space (sp35)) :=
  propLogic59 _ _ _ Shared02.fact308 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact295 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(T2Space (sp35)) :=
  propLogic59 _ _ _ Shared02.fact309 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : TopologyByExample.DSpace (sp35) :=
  propLogic64 _ _ _ Shared03.fact681 Shared02.fact290 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact310 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact303 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic59 _ _ _ Shared02.fact271 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact298 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact274 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact277 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(CompactSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : ¬(PrespectralSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic64 _ _ _ Shared03.fact669 Shared02.fact280 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact311 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(Finite (sp35)) :=
  propLogic59 _ _ _ Shared02.fact292 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : Countable (sp35) :=
  propLogic64 _ _ _ Shared03.fact663 Shared02.fact287 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(FirstCountableTopology (sp35)) :=
  propLogic59 _ _ _ Shared02.fact293 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(SecondCountableTopology (sp35)) :=
  propLogic59 _ _ _ Shared02.fact300 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(BaireSpace (sp35)) :=
  propLogic59 _ _ _ Shared02.fact276 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : T0Space (sp35) :=
  propLogic64 _ _ _ Shared03.fact688 Shared02.fact307 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : TopologyByExample.TDSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact685 Shared03.fact605 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact73 : T1Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact680 Shared03.fact342 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact594 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact75 : ¬(T2Space (sp56)) :=
  propLogic59 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact76 : TopologyByExample.DSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact681 Shared03.fact588 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact602 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact79 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic59 _ _ _ Shared03.fact315 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact599 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact320 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact319 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(CompactSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(PrespectralSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact669 Shared02.fact279 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(Finite (sp56)) :=
  propLogic59 _ _ _ Shared03.fact590 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : Countable (sp56) :=
  propLogic64 _ _ _ Shared03.fact663 Shared03.fact335 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(FirstCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared03.fact314 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(SecondCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared03.fact339 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(BaireSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact322 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : T0Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact343 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : TopologyByExample.TDSpace (sp63) :=
  propLogic15 _ _ Shared03.fact685 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact97 : TopologyByExample.TDSpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact40 fact96 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact98 : ¬(T1Space (sp34)) :=
  propLogic38 _ _ _ Shared03.fact41 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic38 _ _ _ Shared03.fact38 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact100 : ¬(T2Space (sp34)) :=
  propLogic38 _ _ _ Shared03.fact42 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact101 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic38 _ _ _ Shared03.fact32 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact102 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic38 _ _ _ Shared03.fact37 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic38 _ _ _ Shared03.fact39 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact104 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ Shared03.fact658 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact105 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic40 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact106 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic38 _ _ _ Shared03.fact33 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact107 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact660 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic40 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact659 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic40 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact679 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic40 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact113 : CompactSpace (sp63) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact114 : CompactSpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact20 fact113 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact115 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact657 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact116 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic40 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact117 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact671 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact118 : ¬(PrespectralSpace (sp34)) :=
  propLogic40 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic15 _ _ Shared03.fact669 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact120 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic65 _ _ _ Shared03.fact19 fact119 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact121 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact684 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic40 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic38 _ _ _ Shared03.fact43 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact124 : ¬(Finite (sp34)) :=
  propLogic38 _ _ _ Shared03.fact34 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact125 : ¬(Countable (sp34)) :=
  propLogic38 _ _ _ Shared03.fact31 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact126 : FirstCountableTopology (sp63) :=
  propLogic15 _ _ Shared03.fact683 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact127 : FirstCountableTopology (sp34) :=
  propLogic65 _ _ _ Shared03.fact35 fact126 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact128 : ¬(SecondCountableTopology (sp34)) :=
  propLogic38 _ _ _ Shared03.fact26 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact129 : ¬(BaireSpace (sp63)) :=
  propLogic13 _ _ Shared03.fact667 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact130 : ¬(BaireSpace (sp34)) :=
  propLogic40 _ _ _ fact129 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact131 : T0Space (sp63) :=
  propLogic15 _ _ Shared03.fact688 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact132 : T0Space (sp34) :=
  propLogic65 _ _ _ Shared03.fact36 fact131 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact133 : TopologyByExample.TDSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact685 Shared02.fact104 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact134 : T1Space (sp65) :=
  propLogic62 _ _ _ Shared03.fact680 Shared03.fact854 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact135 : T2Space (sp65) :=
  propLogic62 _ _ _ Shared03.fact666 Shared03.fact828 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact136 : TopologyByExample.KCSpace (sp65) :=
  propLogic1 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp65)))
private theorem fact137 : TopologyByExample.DSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact681 Shared03.fact855 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact138 : TopologyByExample.SoberSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact678 Shared02.fact102 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact139 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic2 _ _ fact138 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition140 : Nonempty ℚ := by
  have h282 : Nonempty ℚ := inferInstance
  exact h282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition141 : Nonempty (WithDiscreteTopology ℝ) := by
  have h285 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h285
  have h286 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h285
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h286
  have h284 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h285
    let h_infinite := h286
    exact (inferInstance))
  exact h284
private theorem fact142 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h283 : Nonempty ℚ := condition140
  have _h287 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic21 _ _ _ Shared03.fact658 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact143 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h290 : Nonempty ℚ := condition140
  have _h291 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic127 _ _ _ _ _ Shared03.fact686 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact144 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h294 : Nonempty ℚ := condition140
  have _h295 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic21 _ _ _ Shared03.fact660 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h298 : Nonempty ℚ := condition140
  have _h299 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic21 _ _ _ Shared03.fact659 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h302 : Nonempty ℚ := condition140
  have _h303 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic21 _ _ _ Shared03.fact679 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact147 : ¬(CompactSpace (sp65)) :=
  have _h306 : Nonempty ℚ := condition140
  have _h307 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact834 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact148 : ¬(LocallyCompactSpace (sp65)) :=
  have _h310 : Nonempty ℚ := condition140
  have _h311 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic129 _ _ _ Shared03.fact657 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact149 : ¬(PrespectralSpace (sp65)) :=
  have _h314 : Nonempty ℚ := condition140
  have _h315 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic21 _ _ _ Shared03.fact671 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact150 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic1 _ _ fact136 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp65)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h320 : Nonempty ℚ := condition140
  have _h321 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact852 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact152 : ZeroDimensionalSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact690 Shared03.fact822 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact153 : ¬(Finite (sp65)) :=
  have _h326 : Nonempty ℚ := condition140
  have _h327 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact833 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact154 : ¬(Countable (sp65)) :=
  have _h330 : Nonempty ℚ := condition140
  have _h331 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact843 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact155 : FirstCountableTopology (sp65) :=
  propLogic62 _ _ _ Shared03.fact683 Shared02.fact97 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact156 : ¬(SecondCountableTopology (sp65)) :=
  have _h336 : Nonempty ℚ := condition140
  propLogic71 _ _ Shared03.fact860 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact157 : ¬(BaireSpace (sp65)) :=
  have _h339 : Nonempty ℚ := condition140
  have _h340 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic130 _ _ _ _ _ _ _ Shared03.fact667 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact158 : T0Space (sp65) :=
  propLogic62 _ _ _ Shared03.fact688 Shared03.fact863 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact159 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact561 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp41)))
private theorem fact160 : ¬(T1Space (sp37)) :=
  propLogic67 _ _ _ Shared03.fact564 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp41)))
private theorem fact161 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact554 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact162 : ¬(T2Space (sp37)) :=
  propLogic67 _ _ _ Shared03.fact566 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp41)))
private theorem fact163 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact549 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact164 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact567 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp41)))
private theorem fact165 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact559 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty TopologyByExample.RealScottSpace := by
  have h360 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h362 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h362
private theorem fact168 : ¬(AlexandrovDiscrete (sp41)) :=
  have _h361 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h363 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared03.fact348 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic67 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp41)))
private theorem fact170 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  have _h368 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic86 _ _ _ _ _ Shared03.fact374 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic67 _ _ _ fact170 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp41)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp41)) :=
  have _h374 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared03.fact352 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic67 _ _ _ fact172 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp41)) :=
  have _h380 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared03.fact351 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic67 _ _ _ fact174 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp41)))
private theorem fact176 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp41)))
private theorem fact177 : ¬(CompactSpace (sp41)) :=
  have _h388 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic57 _ _ _ Shared02.fact912 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(CompactSpace (sp37)) :=
  propLogic67 _ _ _ fact177 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp41)))
private theorem fact179 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp41)))
private theorem fact180 : ¬(PrespectralSpace (sp41)) :=
  have _h396 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h397 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic57 _ _ _ Shared02.fact875 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(PrespectralSpace (sp37)) :=
  propLogic67 _ _ _ fact180 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp41)))
private theorem fact182 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact543 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp41)))
private theorem fact183 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  have _h404 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h405 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared02.fact354 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic67 _ _ _ fact183 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp41)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h410 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared03.fact346 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic67 _ _ _ fact185 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp41)))
private theorem fact187 : ¬(Finite (sp41)) :=
  have _h416 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared02.fact343 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact188 : ¬(Finite (sp37)) :=
  propLogic67 _ _ _ fact187 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp41)))
private theorem fact189 : ¬(Countable (sp41)) :=
  have _h422 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic59 _ _ _ Shared02.fact336 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact190 : ¬(Countable (sp37)) :=
  propLogic67 _ _ _ fact189 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp41)))
private theorem fact191 : FirstCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared03.fact683 Shared03.fact552 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp41)))
private theorem fact192 : SecondCountableTopology (sp41) :=
  propLogic35 _ _ _ Shared03.fact550 Shared03.fact370 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact193 : SecondCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared03.fact687 fact192 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp41)))
private theorem fact194 : ¬(BaireSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact542 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp41)))
private theorem fact195 : T0Space (sp37) :=
  propLogic66 _ _ _ Shared03.fact688 Shared03.fact562 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp41)))
private theorem fact196 : TopologyByExample.TDSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact685 Shared02.fact369 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact197 : ¬(T1Space (sp24)) :=
  propLogic59 _ _ _ Shared02.fact374 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact198 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact353 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact199 : ¬(T2Space (sp24)) :=
  propLogic59 _ _ _ Shared02.fact375 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact200 : TopologyByExample.DSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact681 Shared02.fact342 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact201 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact377 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact202 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact365 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact203 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic59 _ _ _ Shared02.fact319 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact204 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact359 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact205 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact323 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact206 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact332 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact207 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact208 : ¬(CompactSpace (sp24)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact209 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact210 : ¬(PrespectralSpace (sp24)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact211 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact335 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact356 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact378 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact214 : ¬(Finite (sp24)) :=
  propLogic59 _ _ _ Shared02.fact345 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact215 : ¬(Countable (sp24)) :=
  propLogic59 _ _ _ Shared02.fact338 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact216 : FirstCountableTopology (sp24) :=
  propLogic64 _ _ _ Shared03.fact683 Shared02.fact351 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact217 : SecondCountableTopology (sp24) :=
  propLogic64 _ _ _ Shared03.fact687 Shared02.fact361 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact218 : ¬(BaireSpace (sp24)) :=
  propLogic59 _ _ _ Shared02.fact330 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact219 : T0Space (sp24) :=
  propLogic64 _ _ _ Shared03.fact688 Shared02.fact373 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact220 : TopologyByExample.TDSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact685 Shared02.fact368 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : T1Space (sp47) :=
  propLogic66 _ _ _ Shared03.fact680 Shared02.fact490 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact488 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(T2Space (sp47)) :=
  propLogic67 _ _ _ Shared02.fact492 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : TopologyByExample.DSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact681 Shared02.fact341 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact376 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact364 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic67 _ _ _ Shared02.fact318 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact358 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact322 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact331 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(CompactSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(PrespectralSpace (sp47)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact334 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact355 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(Finite (sp47)) :=
  propLogic67 _ _ _ Shared02.fact344 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(Countable (sp47)) :=
  propLogic67 _ _ _ Shared02.fact337 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : FirstCountableTopology (sp47) :=
  propLogic66 _ _ _ Shared03.fact683 Shared02.fact350 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : SecondCountableTopology (sp47) :=
  propLogic66 _ _ _ Shared03.fact687 Shared02.fact360 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(BaireSpace (sp47)) :=
  propLogic67 _ _ _ Shared02.fact329 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : T0Space (sp47) :=
  propLogic66 _ _ _ Shared03.fact688 Shared02.fact372 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic36 _ _ fact159 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty (sp37) := by
  have h536 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h536
  have h535 : Nonempty (sp37) := inferInstance
  exact h535
private theorem fact246 : ¬(T1Space (sp15)) :=
  have _h537 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h540 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact248 : ¬(T2Space (sp15)) :=
  have _h543 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact249 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic36 _ _ fact163 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact250 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic36 _ _ fact164 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic36 _ _ fact165 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic36 _ _ fact169 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic36 _ _ fact171 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic36 _ _ fact173 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic36 _ _ fact175 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic36 _ _ fact176 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact257 : CompactSpace (sp15) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact258 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic36 _ _ fact179 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact259 : ¬(PrespectralSpace (sp15)) :=
  propLogic36 _ _ fact181 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic36 _ _ fact182 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic36 _ _ fact184 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h572 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact263 : ¬(Finite (sp15)) :=
  propLogic36 _ _ fact188 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact264 : ¬(Countable (sp15)) :=
  propLogic36 _ _ fact190 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact265 : FirstCountableTopology (sp15) :=
  propLogic37 _ _ fact191 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact266 : SecondCountableTopology (sp15) :=
  propLogic37 _ _ fact193 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact267 : ¬(BaireSpace (sp15)) :=
  propLogic36 _ _ fact194 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact268 : T0Space (sp15) :=
  propLogic37 _ _ fact195 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic36 _ _ Shared03.fact561 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition270 : Nonempty (sp41) := by
  have h590 : Nonempty TopologyByExample.RealScottSpace := condition166
  let : Nonempty TopologyByExample.RealScottSpace := h590
  have h591 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h591
  have h589 : Nonempty (sp41) := inferInstance
  exact h589
private theorem fact271 : ¬(T1Space (sp20)) :=
  have _h592 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact272 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h595 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact273 : ¬(T2Space (sp20)) :=
  have _h598 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact274 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic36 _ _ Shared03.fact549 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic36 _ _ Shared03.fact567 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact276 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic36 _ _ Shared03.fact559 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact277 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic36 _ _ fact168 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact278 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic36 _ _ fact170 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact279 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic36 _ _ fact172 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact280 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic36 _ _ fact174 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact281 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic37 _ _ Shared03.fact547 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact282 : CompactSpace (sp20) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact283 : LocallyCompactSpace (sp20) :=
  propLogic37 _ _ Shared03.fact555 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact284 : ¬(PrespectralSpace (sp20)) :=
  propLogic36 _ _ fact180 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact285 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic36 _ _ Shared03.fact543 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic36 _ _ fact183 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h627 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact288 : ¬(Finite (sp20)) :=
  propLogic36 _ _ fact187 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact289 : ¬(Countable (sp20)) :=
  propLogic36 _ _ fact189 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact290 : FirstCountableTopology (sp20) :=
  propLogic37 _ _ Shared03.fact552 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact291 : SecondCountableTopology (sp20) :=
  propLogic37 _ _ fact192 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact292 : ¬(BaireSpace (sp20)) :=
  propLogic36 _ _ Shared03.fact542 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact293 : T0Space (sp20) :=
  propLogic37 _ _ Shared03.fact562 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact294 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact903 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition295 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := by
  have h645 : Nonempty TopologyByExample.RealScottSpace := condition166
  let : Nonempty TopologyByExample.RealScottSpace := h645
  have h644 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := inferInstance
  exact h644
private theorem fact296 : ¬(T1Space (sp26)) :=
  have _h646 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition295
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact297 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h649 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition295
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact298 : ¬(T2Space (sp26)) :=
  have _h652 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition295
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact299 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact889 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact300 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact905 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact301 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact901 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact302 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic36 _ _ Shared02.fact874 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact303 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic37 _ _ Shared02.fact897 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact304 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact877 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact305 : TopologyByExample.CSpace (sp26) :=
  propLogic37 _ _ Shared02.fact881 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact306 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic37 _ _ Shared02.fact886 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact307 : CompactSpace (sp26) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact308 : LocallyCompactSpace (sp26) :=
  propLogic37 _ _ Shared02.fact894 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact309 : ¬(PrespectralSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact883 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact310 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact882 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact311 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact895 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact312 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h681 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) := condition295
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact313 : ¬(Finite (sp26)) :=
  propLogic36 _ _ Shared02.fact891 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact314 : ¬(Countable (sp26)) :=
  propLogic36 _ _ Shared02.fact887 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact315 : FirstCountableTopology (sp26) :=
  propLogic37 _ _ Shared02.fact893 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact316 : SecondCountableTopology (sp26) :=
  propLogic37 _ _ Shared02.fact898 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact317 : ¬(BaireSpace (sp26)) :=
  propLogic36 _ _ Shared02.fact879 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact318 : T0Space (sp26) :=
  propLogic37 _ _ Shared02.fact904 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))
private theorem fact319 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic59 _ _ _ Shared00.fact1173 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact320 : ¬(T1Space (sp2)) :=
  propLogic57 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact322 : ¬(T2Space (sp2)) :=
  propLogic57 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact323 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic59 _ _ _ Shared00.fact1121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact327 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact899 Shared00.fact1163 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic59 _ _ _ Shared00.fact1122 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact329 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic59 _ _ _ Shared00.fact1133 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact330 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact399 Shared00.fact1147 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact331 : CompactSpace (sp14) :=
  propLogic66 _ _ _ Shared03.fact979 Shared03.fact517 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact332 : CompactSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact394 fact331 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact333 : LocallyCompactSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact398 Shared00.fact1159 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact334 : PrespectralSpace (sp2) :=
  propLogic64 _ _ _ Shared03.fact396 Shared00.fact1142 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact335 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic59 _ _ _ Shared00.fact1136 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic67 _ _ _ Shared03.fact529 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact337 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic59 _ _ _ fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact338 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact339 : ¬(Finite (sp2)) :=
  propLogic57 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact340 : ¬(Countable (sp2)) :=
  propLogic59 _ _ _ Shared00.fact1149 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact341 : FirstCountableTopology (sp2) :=
  propLogic64 _ _ _ Shared03.fact404 Shared00.fact1157 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact342 : SecondCountableTopology (sp2) :=
  propLogic64 _ _ _ Shared03.fact641 Shared00.fact1167 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact343 : ¬(BaireSpace (sp2)) :=
  propLogic57 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact344 : T0Space (sp2) :=
  propLogic64 _ _ _ Shared03.fact411 Shared00.fact1176 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp14)))
private theorem fact345 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact560 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact346 : ¬(T1Space (sp58)) :=
  propLogic59 _ _ _ Shared03.fact563 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact347 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic59 _ _ _ Shared00.fact917 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact348 : ¬(T2Space (sp58)) :=
  propLogic59 _ _ _ Shared00.fact923 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact349 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact548 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact350 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact557 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact351 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic57 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact354 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact355 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact356 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact357 : ¬(CompactSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact358 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact359 : ¬(PrespectralSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact360 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact669 Shared02.fact910 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact361 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact362 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic59 _ _ _ Shared00.fact924 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact363 : ¬(Finite (sp58)) :=
  propLogic57 _ _ _ Shared03.fact682 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact364 : ¬(Countable (sp58)) :=
  propLogic59 _ _ _ Shared02.fact872 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact365 : FirstCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact551 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact366 : SecondCountableTopology (sp58) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact550 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact367 : ¬(BaireSpace (sp58)) :=
  propLogic57 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact368 : T0Space (sp58) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact556 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact369 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic36 _ _ fact345 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition370 : Nonempty (sp58) := by
  have h799 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h799
  have h798 : Nonempty (sp58) := inferInstance
  exact h798
private theorem fact371 : ¬(T1Space (sp45)) :=
  have _h800 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h803 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact373 : ¬(T2Space (sp45)) :=
  have _h806 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact374 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic36 _ _ fact349 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact375 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic36 _ _ fact350 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact376 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic36 _ _ fact351 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact377 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic36 _ _ fact352 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact378 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic36 _ _ fact353 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact379 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic36 _ _ fact354 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact380 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic36 _ _ fact355 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact381 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic36 _ _ fact356 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact382 : CompactSpace (sp45) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact383 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic36 _ _ fact358 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact384 : ¬(PrespectralSpace (sp45)) :=
  propLogic36 _ _ fact359 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact385 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic37 _ _ fact360 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic36 _ _ fact361 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h835 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact388 : ¬(Finite (sp45)) :=
  propLogic36 _ _ fact363 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact389 : ¬(Countable (sp45)) :=
  propLogic36 _ _ fact364 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact390 : FirstCountableTopology (sp45) :=
  propLogic37 _ _ fact365 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact391 : SecondCountableTopology (sp45) :=
  propLogic37 _ _ fact366 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact392 : ¬(BaireSpace (sp45)) :=
  propLogic36 _ _ fact367 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact393 : T0Space (sp45) :=
  propLogic37 _ _ fact368 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact394 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic13 _ _ Shared03.fact560 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact395 : ¬(T1Space (sp50)) :=
  have _h852 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h855 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact397 : ¬(T2Space (sp50)) :=
  have _h858 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact398 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic13 _ _ Shared03.fact548 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic13 _ _ Shared03.fact557 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic13 _ _ Shared03.fact558 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic13 _ _ Shared02.fact873 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact402 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic15 _ _ Shared02.fact896 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic13 _ _ Shared02.fact876 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact404 : TopologyByExample.CSpace (sp50) :=
  propLogic15 _ _ Shared03.fact544 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic15 _ _ Shared03.fact546 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact406 : CompactSpace (sp50) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact407 : LocallyCompactSpace (sp50) :=
  propLogic15 _ _ Shared03.fact545 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact408 : ¬(PrespectralSpace (sp50)) :=
  propLogic13 _ _ Shared02.fact875 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact409 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic15 _ _ Shared02.fact910 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic13 _ _ Shared00.fact918 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h887 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact412 : ¬(Finite (sp50)) :=
  propLogic13 _ _ Shared00.fact914 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact413 : ¬(Countable (sp50)) :=
  propLogic13 _ _ Shared02.fact872 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact414 : FirstCountableTopology (sp50) :=
  propLogic15 _ _ Shared03.fact551 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact415 : SecondCountableTopology (sp50) :=
  propLogic15 _ _ Shared03.fact550 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact416 : ¬(BaireSpace (sp50)) :=
  propLogic13 _ _ Shared03.fact540 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact417 : T0Space (sp50) :=
  propLogic15 _ _ Shared03.fact556 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic68 _ _ _ Shared03.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact419 : ¬(T1Space (sp13)) :=
  propLogic68 _ _ _ Shared02.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact399 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact421 : ¬(T2Space (sp13)) :=
  propLogic68 _ _ _ Shared02.fact402 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact422 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact852 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact863 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact424 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact860 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact425 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic68 _ _ _ Shared03.fact503 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact426 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact401 Shared02.fact858 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact427 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact838 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact428 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact840 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact429 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact520 Shared02.fact851 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact430 : CompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact516 Shared02.fact846 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact431 : LocallyCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact509 Shared02.fact856 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact432 : PrespectralSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact518 Shared02.fact848 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact433 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic66 _ _ _ Shared02.fact390 Shared02.fact844 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact400 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic68 _ _ _ Shared02.fact404 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact436 : ¬(Finite (sp13)) :=
  propLogic68 _ _ _ Shared02.fact394 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact437 : ¬(Countable (sp13)) :=
  propLogic68 _ _ _ Shared03.fact502 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact438 : FirstCountableTopology (sp13) :=
  propLogic66 _ _ _ Shared03.fact525 Shared02.fact855 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact439 : SecondCountableTopology (sp13) :=
  propLogic66 _ _ _ Shared03.fact501 Shared02.fact859 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact440 : ¬(BaireSpace (sp13)) :=
  propLogic67 _ _ _ Shared02.fact839 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact441 : T0Space (sp13) :=
  propLogic66 _ _ _ Shared03.fact500 Shared02.fact862 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact442 : T1Space (ℕ → ℚ) :=
  propLogic15 _ _ Shared03.fact680 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact443 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact444 : T2Space (ℕ → ℚ) :=
  propLogic15 _ _ Shared03.fact666 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact445 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact446 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact442 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact447 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic2 _ _ fact445 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact448 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact449 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact450 : ¬(Subsingleton ℚ) :=
  have _h968 : Nonempty ℚ := condition140
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact451 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic6 _ _ _ Shared03.fact663 fact450 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact452 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic11 _ _ _ Shared03.fact666 fact451 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact453 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic80 _ _ _ fact452 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact454 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact453 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact455 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic11 _ _ _ fact443 fact454 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact456 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared03.fact670 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact457 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact456 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact458 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact459 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact458 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact448 fact457 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact461 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic13 _ _ Shared03.fact670 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact462 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact463 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact445 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact464 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact461 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact465 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic15 _ _ Shared03.fact690 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact466 : ¬(Finite (ℕ → ℚ)) :=
  propLogic3 _ _ fact461 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact467 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared03.fact670 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact468 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact469 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic15 _ _ Shared03.fact683 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact470 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic15 _ _ Shared03.fact687 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact471 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic50 _ _ _ _ Shared03.fact663 Shared03.fact680 fact449 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact472 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic12 _ _ fact471 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition473 : Nonempty (ℕ → ℚ) := by
  have h1011 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1011
private theorem fact474 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1012 : Nonempty (ℕ → ℚ) := condition473
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact475 : T0Space (ℕ → ℚ) :=
  propLogic15 _ _ Shared03.fact688 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact476 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact824 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact477 : ¬(T1Space (sp16)) :=
  propLogic67 _ _ _ Shared02.fact826 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact478 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact818 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact479 : ¬(T2Space (sp16)) :=
  propLogic67 _ _ _ Shared02.fact827 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact480 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact816 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact828 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact823 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact483 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic68 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact485 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact486 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact487 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact488 : ¬(CompactSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact489 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact490 : ¬(PrespectralSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact491 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact811 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact492 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact493 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact831 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact494 : ¬(Finite (sp16)) :=
  propLogic68 _ _ _ Shared03.fact682 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact495 : Countable (sp16) :=
  propLogic66 _ _ _ Shared03.fact663 Shared02.fact815 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact496 : FirstCountableTopology (sp16) :=
  propLogic66 _ _ _ Shared03.fact683 Shared02.fact817 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact497 : SecondCountableTopology (sp16) :=
  propLogic66 _ _ _ Shared03.fact687 Shared02.fact822 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact498 : ¬(BaireSpace (sp16)) :=
  propLogic68 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact499 : T0Space (sp16) :=
  propLogic66 _ _ _ Shared03.fact688 Shared02.fact825 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact500 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact439 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(T1Space (sp25)) :=
  propLogic59 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact434 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(T2Space (sp25)) :=
  propLogic59 _ _ _ Shared03.fact443 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : TopologyByExample.DSpace (sp59) :=
  propLogic34 _ _ _ Shared03.fact296 Shared03.fact681 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact505 : TopologyByExample.DSpace (sp25) :=
  propLogic64 _ _ _ fact504 Shared03.fact430 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic59 _ _ _ Shared03.fact419 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact436 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact422 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1090 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1090
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h1091 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1092 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact679 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact514 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic57 _ _ _ fact513 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(CompactSpace (sp59)) :=
  have _h1097 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1098 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact670 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact516 : ¬(CompactSpace (sp25)) :=
  propLogic57 _ _ _ fact515 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(LocallyCompactSpace (sp59)) :=
  have _h1103 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1104 : Nonempty ℚ := condition140
  propLogic82 _ _ _ Shared03.fact657 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact518 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic57 _ _ _ fact517 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(PrespectralSpace (sp59)) :=
  have _h1109 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1110 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact671 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact520 : ¬(PrespectralSpace (sp25)) :=
  propLogic57 _ _ _ fact519 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h1115 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1116 : Nonempty ℚ := condition140
  propLogic44 _ _ _ _ _ Shared03.fact289 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic57 _ _ _ fact521 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h1121 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1122 : Nonempty ℚ := condition140
  propLogic38 _ _ _ Shared03.fact302 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic57 _ _ _ fact523 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact447 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(Finite (sp25)) :=
  propLogic59 _ _ _ Shared03.fact431 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : Countable (sp59) :=
  propLogic34 _ _ _ Shared03.fact295 Shared03.fact663 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact528 : Countable (sp25) :=
  propLogic64 _ _ _ fact527 Shared03.fact429 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : FirstCountableTopology (sp59) :=
  propLogic34 _ _ _ Shared03.fact298 Shared03.fact683 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact530 : FirstCountableTopology (sp25) :=
  propLogic64 _ _ _ fact529 Shared03.fact432 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : SecondCountableTopology (sp59) :=
  propLogic34 _ _ _ Shared03.fact306 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact532 : SecondCountableTopology (sp25) :=
  propLogic64 _ _ _ fact531 Shared03.fact437 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(BaireSpace (sp25)) :=
  propLogic59 _ _ _ Shared03.fact421 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : T0Space (sp59) :=
  propLogic34 _ _ _ Shared03.fact308 Shared03.fact688 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact535 : T0Space (sp25) :=
  propLogic64 _ _ _ fact534 Shared03.fact440 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : TopologyByExample.TDSpace (sp42) :=
  propLogic66 _ _ _ Shared03.fact685 Shared00.fact659 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact537 : ¬(T1Space (sp42)) :=
  propLogic67 _ _ _ Shared00.fact663 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact651 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact539 : ¬(T2Space (sp42)) :=
  propLogic67 _ _ _ Shared00.fact665 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact540 : TopologyByExample.DSpace (sp42) :=
  propLogic66 _ _ _ Shared03.fact681 Shared00.fact642 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact666 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact542 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact658 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact543 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic67 _ _ _ Shared00.fact618 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact656 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact625 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact631 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : ¬(CompactSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact550 : ¬(PrespectralSpace (sp42)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact551 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact632 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact653 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact669 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact554 : ¬(Finite (sp42)) :=
  propLogic67 _ _ _ Shared00.fact646 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact555 : Countable (sp42) :=
  propLogic66 _ _ _ Shared03.fact663 Shared00.fact641 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact556 : FirstCountableTopology (sp42) :=
  propLogic66 _ _ _ Shared03.fact683 Shared00.fact649 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact557 : SecondCountableTopology (sp42) :=
  propLogic66 _ _ _ Shared03.fact687 Shared00.fact657 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact558 : ¬(BaireSpace (sp42)) :=
  propLogic67 _ _ _ Shared00.fact630 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact559 : T0Space (sp42) :=
  propLogic66 _ _ _ Shared03.fact688 Shared00.fact661 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact560 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact674 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(T1Space (sp40)) :=
  propLogic67 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact667 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(T2Space (sp40)) :=
  propLogic67 _ _ _ Shared02.fact679 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : TopologyByExample.DSpace (sp40) :=
  propLogic66 _ _ _ Shared03.fact681 Shared02.fact662 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic66 _ _ _ Shared03.fact689 Shared02.fact680 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : TopologyByExample.SoberSpace (sp40) :=
  propLogic66 _ _ _ Shared03.fact678 Shared02.fact673 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic67 _ _ _ Shared02.fact652 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(CompactSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(PrespectralSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact656 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact669 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact683 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(Finite (sp40)) :=
  propLogic67 _ _ _ Shared02.fact664 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : Countable (sp40) :=
  propLogic66 _ _ _ Shared03.fact663 Shared02.fact661 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : FirstCountableTopology (sp40) :=
  propLogic66 _ _ _ Shared03.fact683 Shared02.fact665 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : SecondCountableTopology (sp40) :=
  propLogic66 _ _ _ Shared03.fact687 Shared02.fact672 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(BaireSpace (sp40)) :=
  propLogic68 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : T0Space (sp40) :=
  propLogic66 _ _ _ Shared03.fact688 Shared02.fact675 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : TopologyByExample.TDSpace (sp59) :=
  propLogic34 _ _ _ Shared03.fact309 Shared03.fact685 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact585 : ¬(T1Space (sp59)) :=
  have _h1246 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1247 : Nonempty ℚ := condition140
  propLogic38 _ _ _ Shared03.fact310 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1250 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1251 : Nonempty ℚ := condition140
  propLogic41 _ _ _ Shared03.fact300 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact587 : ¬(T2Space (sp59)) :=
  have _h1254 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1255 : Nonempty ℚ := condition140
  propLogic38 _ _ _ Shared03.fact311 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact588 : TopologyByExample.SoberSpace (sp59) :=
  propLogic34 _ _ _ Shared03.fact307 Shared03.fact678 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact589 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h1262 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1263 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact658 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h1266 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1267 : Nonempty ℚ := condition140
  propLogic45 _ _ _ _ _ Shared03.fact686 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h1270 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1271 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact660 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact593 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h1274 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1275 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact659 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1278 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1279 : Nonempty ℚ := condition140
  propLogic38 _ _ _ Shared03.fact313 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact595 : ¬(Finite (sp59)) :=
  have _h1282 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1283 : Nonempty ℚ := condition140
  propLogic38 _ _ _ Shared03.fact297 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact596 : ¬(BaireSpace (sp59)) :=
  have _h1286 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1287 : Nonempty ℚ := condition140
  propLogic43 _ _ _ _ _ _ _ Shared03.fact667 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact597 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic36 _ _ fact476 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition598 : Nonempty (sp16) := by
  have h1293 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1293
  have h1292 : Nonempty (sp16) := inferInstance
  exact h1292
private theorem fact599 : ¬(T1Space (sp4)) :=
  have _h1294 : Nonempty (sp16) := condition598
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact600 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1297 : Nonempty (sp16) := condition598
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact601 : ¬(T2Space (sp4)) :=
  have _h1300 : Nonempty (sp16) := condition598
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact602 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic36 _ _ fact480 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact603 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic36 _ _ fact481 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact604 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic36 _ _ fact482 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact605 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic36 _ _ fact483 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact606 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic36 _ _ fact484 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact607 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic36 _ _ fact485 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact608 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic36 _ _ fact486 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact609 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic36 _ _ fact487 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact610 : CompactSpace (sp4) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact611 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic36 _ _ fact489 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact612 : ¬(PrespectralSpace (sp4)) :=
  propLogic36 _ _ fact490 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact613 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic36 _ _ fact491 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact614 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic36 _ _ fact492 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact615 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1329 : Nonempty (sp16) := condition598
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact616 : ¬(Finite (sp4)) :=
  propLogic36 _ _ fact494 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact617 : Countable (sp4) :=
  propLogic37 _ _ fact495 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact618 : FirstCountableTopology (sp4) :=
  propLogic37 _ _ fact496 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact619 : SecondCountableTopology (sp4) :=
  propLogic37 _ _ fact497 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact620 : ¬(BaireSpace (sp4)) :=
  propLogic36 _ _ fact498 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact621 : T0Space (sp4) :=
  propLogic37 _ _ fact499 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact622 : TopologyByExample.TDSpace (sp46) :=
  propLogic37 _ _ fact584 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact623 : TopologyByExample.TDSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact412 fact622 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact624 : ¬(T1Space (sp21)) :=
  propLogic38 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic38 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact626 : ¬(T2Space (sp21)) :=
  propLogic38 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact627 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic38 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact628 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic38 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact629 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic38 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact630 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic36 _ _ fact590 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic40 _ _ _ fact630 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic36 _ _ fact591 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact633 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic40 _ _ _ fact632 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact634 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic36 _ _ fact592 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact635 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic40 _ _ _ fact634 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact636 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic36 _ _ fact593 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic40 _ _ _ fact636 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact638 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic36 _ _ fact513 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact639 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic40 _ _ _ fact638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact640 : CompactSpace (sp46) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact641 : CompactSpace (sp21) :=
  propLogic65 _ _ _ Shared03.fact394 fact640 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact642 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic36 _ _ fact517 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact643 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic40 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact644 : ¬(PrespectralSpace (sp46)) :=
  propLogic36 _ _ fact519 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact645 : ¬(PrespectralSpace (sp21)) :=
  propLogic40 _ _ _ fact644 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact646 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic36 _ _ fact521 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact647 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic40 _ _ _ fact646 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact648 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic36 _ _ fact523 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact649 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic40 _ _ _ fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact650 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic38 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact651 : ¬(Finite (sp21)) :=
  propLogic38 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact652 : Countable (sp46) :=
  propLogic37 _ _ fact527 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact653 : Countable (sp21) :=
  propLogic65 _ _ _ Shared03.fact630 fact652 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact654 : FirstCountableTopology (sp46) :=
  propLogic37 _ _ fact529 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact655 : FirstCountableTopology (sp21) :=
  propLogic65 _ _ _ Shared03.fact404 fact654 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact656 : SecondCountableTopology (sp46) :=
  propLogic37 _ _ fact531 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact657 : SecondCountableTopology (sp21) :=
  propLogic65 _ _ _ Shared03.fact641 fact656 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact658 : ¬(BaireSpace (sp21)) :=
  propLogic38 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact659 : T0Space (sp46) :=
  propLogic37 _ _ fact534 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact660 : T0Space (sp21) :=
  propLogic65 _ _ _ Shared03.fact411 fact659 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp46)))
private theorem fact661 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic36 _ _ fact500 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition662 : Nonempty (sp59) := by
  have h1426 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  let : Nonempty TopologyByExample.PosetTwoZeros := h1426
  have h1427 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1427
  have h1425 : Nonempty (sp59) := inferInstance
  exact h1425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition663 : Nonempty (sp25) := by
  have h1428 : Nonempty (sp59) := condition662
  let : Nonempty (sp59) := h1428
  have h1424 : Nonempty (sp25) := inferInstance
  exact h1424
private theorem fact664 : ¬(T1Space (sp7)) :=
  have _h1429 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact665 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1432 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact666 : ¬(T2Space (sp7)) :=
  have _h1435 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact667 : TopologyByExample.DSpace (sp7) :=
  propLogic37 _ _ fact505 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic36 _ _ fact506 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic36 _ _ fact507 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact670 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic36 _ _ fact508 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic36 _ _ fact509 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic36 _ _ fact510 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic36 _ _ fact511 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact674 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic36 _ _ fact514 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact675 : CompactSpace (sp7) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact676 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic36 _ _ fact518 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact677 : ¬(PrespectralSpace (sp7)) :=
  propLogic36 _ _ fact520 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact678 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic36 _ _ fact522 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic36 _ _ fact524 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact680 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1464 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact681 : ¬(Finite (sp7)) :=
  propLogic36 _ _ fact526 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact682 : Countable (sp7) :=
  propLogic37 _ _ fact528 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact683 : FirstCountableTopology (sp7) :=
  propLogic37 _ _ fact530 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact684 : SecondCountableTopology (sp7) :=
  propLogic37 _ _ fact532 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact685 : ¬(BaireSpace (sp7)) :=
  propLogic36 _ _ fact533 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact686 : T0Space (sp7) :=
  propLogic37 _ _ fact535 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact687 : TopologyByExample.TDSpace (sp29) :=
  propLogic65 _ _ _ Shared03.fact145 fact622 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact688 : ¬(T1Space (sp46)) :=
  have _h1482 : Nonempty (sp59) := condition662
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact689 : ¬(T1Space (sp29)) :=
  propLogic40 _ _ _ fact688 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact433 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact691 : ¬(T2Space (sp29)) :=
  propLogic38 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact692 : TopologyByExample.DSpace (sp46) :=
  propLogic37 _ _ fact504 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact693 : TopologyByExample.DSpace (sp29) :=
  propLogic65 _ _ _ Shared03.fact113 fact692 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact694 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact114 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact695 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact115 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact696 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic38 _ _ _ Shared03.fact110 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact697 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact146 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact698 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact117 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact699 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact116 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact700 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic40 _ _ _ fact638 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact701 : CompactSpace (sp29) :=
  propLogic65 _ _ _ Shared03.fact425 fact640 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact702 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic40 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact703 : ¬(PrespectralSpace (sp29)) :=
  propLogic40 _ _ _ fact644 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact704 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic40 _ _ _ fact646 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact705 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic40 _ _ _ fact648 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact706 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact446 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact707 : ¬(Finite (sp29)) :=
  propLogic38 _ _ _ Shared03.fact138 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact708 : Countable (sp29) :=
  propLogic65 _ _ _ Shared03.fact119 fact652 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact709 : FirstCountableTopology (sp29) :=
  propLogic65 _ _ _ Shared03.fact141 fact654 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact710 : SecondCountableTopology (sp29) :=
  propLogic65 _ _ _ Shared03.fact140 fact656 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact711 : ¬(BaireSpace (sp29)) :=
  propLogic38 _ _ _ Shared03.fact123 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact712 : T0Space (sp29) :=
  propLogic65 _ _ _ Shared03.fact151 fact659 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact713 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic36 _ _ fact560 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition714 : Nonempty (sp40) := by
  have h1535 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1535
  have h1534 : Nonempty (sp40) := inferInstance
  exact h1534
private theorem fact715 : ¬(T1Space (sp18)) :=
  have _h1536 : Nonempty (sp40) := condition714
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1539 : Nonempty (sp40) := condition714
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact717 : ¬(T2Space (sp18)) :=
  have _h1542 : Nonempty (sp40) := condition714
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact718 : TopologyByExample.DSpace (sp18) :=
  propLogic37 _ _ fact564 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact719 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic37 _ _ fact565 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact720 : TopologyByExample.SoberSpace (sp18) :=
  propLogic37 _ _ fact566 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact721 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic36 _ _ fact567 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic36 _ _ fact568 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic36 _ _ fact569 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic36 _ _ fact570 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact725 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic36 _ _ fact571 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact726 : CompactSpace (sp18) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact727 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic36 _ _ fact573 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact728 : ¬(PrespectralSpace (sp18)) :=
  propLogic36 _ _ fact574 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact729 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic36 _ _ fact575 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic36 _ _ fact576 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1571 : Nonempty (sp40) := condition714
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact732 : ¬(Finite (sp18)) :=
  propLogic36 _ _ fact578 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact733 : Countable (sp18) :=
  propLogic37 _ _ fact579 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact734 : FirstCountableTopology (sp18) :=
  propLogic37 _ _ fact580 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact735 : SecondCountableTopology (sp18) :=
  propLogic37 _ _ fact581 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact736 : ¬(BaireSpace (sp18)) :=
  propLogic36 _ _ fact582 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact737 : T0Space (sp18) :=
  propLogic37 _ _ fact583 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1586 : Nonempty (sp59) := condition662
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact739 : ¬(T2Space (sp46)) :=
  have _h1589 : Nonempty (sp59) := condition662
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact740 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic37 _ _ fact589 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact741 : TopologyByExample.SoberSpace (sp46) :=
  propLogic37 _ _ fact588 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1596 : Nonempty (sp59) := condition662
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact743 : ¬(Finite (sp46)) :=
  propLogic36 _ _ fact595 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact744 : ¬(BaireSpace (sp46)) :=
  propLogic36 _ _ fact596 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact745 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1071 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact746 : ¬(T1Space (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1073 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact747 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1064 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact748 : ¬(T2Space (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1074 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact749 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1062 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact750 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1075 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact751 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1070 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact752 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic68 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact753 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact754 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact755 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact756 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact757 : ¬(CompactSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact758 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact759 : ¬(PrespectralSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact760 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact669 Shared00.fact1056 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact761 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic67 _ _ _ Shared00.fact1076 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact763 : ¬(Finite (sp39)) :=
  propLogic68 _ _ _ Shared03.fact682 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact764 : Countable (sp39) :=
  propLogic66 _ _ _ Shared03.fact663 Shared00.fact1061 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact765 : FirstCountableTopology (sp39) :=
  propLogic66 _ _ _ Shared03.fact683 Shared00.fact1063 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact766 : SecondCountableTopology (sp39) :=
  propLogic66 _ _ _ Shared03.fact687 Shared00.fact1069 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact767 : ¬(BaireSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact768 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared03.fact688 Shared00.fact1072 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact769 : TopologyByExample.TDSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact685 Shared03.fact412 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(T1Space (sp60)) :=
  propLogic59 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : ¬(T2Space (sp60)) :=
  propLogic59 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic57 _ _ _ Shared03.fact658 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(CompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : ¬(PrespectralSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact669 Shared02.fact841 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact787 : ¬(Finite (sp60)) :=
  propLogic59 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact788 : Countable (sp60) :=
  propLogic64 _ _ _ Shared03.fact663 Shared03.fact630 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact789 : FirstCountableTopology (sp60) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact404 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact790 : SecondCountableTopology (sp60) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact791 : ¬(BaireSpace (sp60)) :=
  propLogic59 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact792 : T0Space (sp60) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact411 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact439 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(T1Space (sp49)) :=
  propLogic67 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact434 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : ¬(T2Space (sp49)) :=
  propLogic67 _ _ _ Shared03.fact443 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : TopologyByExample.DSpace (sp49) :=
  propLogic66 _ _ _ Shared03.fact681 Shared03.fact430 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic67 _ _ _ Shared03.fact419 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact436 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact422 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(CompactSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(PrespectralSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic66 _ _ _ Shared03.fact669 Shared03.fact424 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact447 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : ¬(Finite (sp49)) :=
  propLogic67 _ _ _ Shared03.fact431 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : Countable (sp49) :=
  propLogic66 _ _ _ Shared03.fact663 Shared03.fact429 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : FirstCountableTopology (sp49) :=
  propLogic66 _ _ _ Shared03.fact683 Shared03.fact432 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : SecondCountableTopology (sp49) :=
  propLogic66 _ _ _ Shared03.fact687 Shared03.fact437 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(BaireSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact421 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : T0Space (sp49) :=
  propLogic66 _ _ _ Shared03.fact688 Shared03.fact440 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact817 : TopologyByExample.TDSpace (sp53) :=
  propLogic64 _ _ _ Shared03.fact685 Shared03.fact150 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(T1Space (sp53)) :=
  propLogic59 _ _ _ Shared03.fact153 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact143 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : ¬(T2Space (sp53)) :=
  propLogic59 _ _ _ Shared03.fact154 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : TopologyByExample.DSpace (sp53) :=
  propLogic64 _ _ _ Shared03.fact681 Shared03.fact135 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact155 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact149 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic59 _ _ _ Shared03.fact111 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact147 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact118 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact125 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact829 : ¬(CompactSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact830 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact831 : ¬(PrespectralSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact832 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic64 _ _ _ Shared03.fact669 Shared03.fact128 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact156 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact835 : ¬(Finite (sp53)) :=
  propLogic59 _ _ _ Shared03.fact139 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact836 : Countable (sp53) :=
  propLogic64 _ _ _ Shared03.fact663 Shared03.fact134 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact837 : FirstCountableTopology (sp53) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact142 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact838 : SecondCountableTopology (sp53) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact148 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact839 : ¬(BaireSpace (sp53)) :=
  propLogic59 _ _ _ Shared03.fact124 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact840 : T0Space (sp53) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact152 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact841 : TopologyByExample.TDSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact685 Shared03.fact145 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : T1Space (sp64) :=
  propLogic64 _ _ _ Shared03.fact680 Shared03.fact112 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact433 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(T2Space (sp64)) :=
  propLogic59 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : TopologyByExample.DSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact681 Shared03.fact113 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact114 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact115 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic59 _ _ _ Shared03.fact110 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact146 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact117 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact116 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : ¬(CompactSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact854 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact855 : ¬(PrespectralSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact856 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact669 Shared03.fact127 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact446 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact859 : ¬(Finite (sp64)) :=
  propLogic59 _ _ _ Shared03.fact138 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact860 : Countable (sp64) :=
  propLogic64 _ _ _ Shared03.fact663 Shared03.fact119 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact861 : FirstCountableTopology (sp64) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact141 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact862 : SecondCountableTopology (sp64) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact140 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact863 : ¬(BaireSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact123 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact864 : T0Space (sp64) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact151 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact865 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact83 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact866 : ¬(T1Space (sp57)) :=
  propLogic59 _ _ _ Shared03.fact103 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact867 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact868 : ¬(T2Space (sp57)) :=
  propLogic59 _ _ _ Shared03.fact104 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact869 : TopologyByExample.DSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact681 Shared03.fact88 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact870 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact689 Shared03.fact90 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact871 : TopologyByExample.SoberSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact678 Shared03.fact89 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact872 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic59 _ _ _ Shared03.fact84 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact873 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact686 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact874 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact660 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact875 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact876 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact877 : ¬(CompactSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact670 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact878 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact657 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact879 : ¬(PrespectralSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact671 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact880 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact669 Shared03.fact93 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact881 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact684 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact882 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic59 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact883 : ¬(Finite (sp57)) :=
  propLogic59 _ _ _ Shared03.fact98 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact884 : Countable (sp57) :=
  propLogic64 _ _ _ Shared03.fact663 Shared03.fact97 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact885 : FirstCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact100 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact886 : SecondCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact687 Shared03.fact99 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact887 : ¬(BaireSpace (sp57)) :=
  propLogic57 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact888 : T0Space (sp57) :=
  propLogic64 _ _ _ Shared03.fact688 Shared03.fact82 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact889 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact890 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact891 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic7 _ _ _ fact889 fact890 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact892 : TopologyByExample.TDSpace (sp61) :=
  propLogic34 _ _ _ fact891 Shared03.fact685 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact893 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact894 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic28 _ _ _ fact893 fact889 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact895 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact896 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact897 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact896 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact898 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic23 _ _ _ fact895 fact897 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact899 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic49 _ _ _ fact894 fact898 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition900 : Nonempty TopologyByExample.Pseudocircle := by
  have h1903 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1903
private theorem fact901 : ¬(T1Space (sp61)) :=
  have _h1904 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1905 : Nonempty ℚ := condition140
  propLogic38 _ _ _ fact899 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact902 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact903 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact904 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact905 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact904 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact906 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic23 _ _ _ fact895 fact905 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact907 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic63 _ _ _ fact903 fact906 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact908 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1918 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1919 : Nonempty ℚ := condition140
  propLogic41 _ _ _ fact907 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact909 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact910 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact911 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic23 _ _ _ fact909 fact910 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact912 : ¬(T2Space (sp61)) :=
  have _h1926 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1927 : Nonempty ℚ := condition140
  propLogic38 _ _ _ fact911 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact913 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic28 _ _ _ fact893 fact889 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact914 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact913 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact915 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic34 _ _ _ fact889 fact914 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact916 : TopologyByExample.DSpace (sp61) :=
  propLogic34 _ _ _ fact915 Shared03.fact681 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact917 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h1938 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1939 : Nonempty ℚ := condition140
  propLogic131 _ _ _ _ _ fact893 Shared03.fact689 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact918 : TopologyByExample.SoberSpace (sp61) :=
  propLogic34 _ _ _ fact913 Shared03.fact678 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact919 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1944 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1945 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact658 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1948 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1949 : Nonempty ℚ := condition140
  propLogic45 _ _ _ _ _ Shared03.fact686 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact921 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1952 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1953 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact660 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact922 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1956 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1957 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact659 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact923 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1960 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1961 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact679 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact924 : ¬(CompactSpace (sp61)) :=
  have _h1964 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1965 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact670 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact925 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1968 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1969 : Nonempty ℚ := condition140
  propLogic82 _ _ _ Shared03.fact657 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact926 : ¬(PrespectralSpace (sp61)) :=
  have _h1972 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1973 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact671 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact927 : TopologyByExample.CoherentSpace (sp61) :=
  have _h1976 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1977 : Nonempty ℚ := condition140
  propLogic132 _ _ _ _ _ fact893 Shared03.fact669 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact928 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1980 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1981 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact684 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact929 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1984 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1985 : Nonempty ℚ := condition140
  propLogic38 _ _ _ fact906 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact930 : ¬(Finite (sp61)) :=
  have _h1988 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1989 : Nonempty ℚ := condition140
  propLogic40 _ _ _ Shared03.fact682 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact931 : Countable TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact932 : Countable (sp61) :=
  propLogic34 _ _ _ fact931 Shared03.fact663 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact933 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact934 : FirstCountableTopology (sp61) :=
  propLogic34 _ _ _ fact933 Shared03.fact683 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact935 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact936 : SecondCountableTopology (sp61) :=
  propLogic34 _ _ _ fact935 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact937 : ¬(BaireSpace (sp61)) :=
  have _h2004 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h2005 : Nonempty ℚ := condition140
  propLogic43 _ _ _ _ _ _ _ Shared03.fact667 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact938 : T0Space (sp61) :=
  propLogic34 _ _ _ fact889 Shared03.fact688 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact939 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact940 : ¬(T1Space (sp19)) :=
  propLogic57 _ _ _ Shared03.fact103 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact941 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact942 : ¬(T2Space (sp19)) :=
  propLogic57 _ _ _ Shared03.fact104 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact943 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact475 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact944 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic59 _ _ _ fact943 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact945 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic59 _ _ _ fact945 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact947 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic59 _ _ _ fact947 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic57 _ _ _ Shared03.fact84 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ Shared03.fact686 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic40 _ _ _ fact950 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact952 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic59 _ _ _ fact951 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic40 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic59 _ _ _ fact953 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic40 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic59 _ _ _ fact955 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact957 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic40 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact958 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic59 _ _ _ fact957 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact959 : CompactSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact394 fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact960 : CompactSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact94 fact959 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact961 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic40 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact962 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic59 _ _ _ fact961 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact963 : ¬(PrespectralSpace (sp48)) :=
  propLogic40 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact964 : ¬(PrespectralSpace (sp19)) :=
  propLogic59 _ _ _ fact963 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact965 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic65 _ _ _ Shared02.fact841 fact119 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact966 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact93 fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic40 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic59 _ _ _ fact967 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic57 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact970 : ¬(Finite (sp19)) :=
  propLogic57 _ _ _ Shared03.fact98 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact971 : Countable (sp63) :=
  propLogic15 _ _ Shared03.fact663 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact972 : Countable (sp48) :=
  propLogic65 _ _ _ Shared03.fact630 fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact973 : Countable (sp19) :=
  propLogic64 _ _ _ Shared03.fact97 fact972 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact974 : FirstCountableTopology (sp48) :=
  propLogic65 _ _ _ Shared03.fact404 fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact975 : FirstCountableTopology (sp19) :=
  propLogic64 _ _ _ Shared03.fact100 fact974 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact976 : SecondCountableTopology (sp63) :=
  propLogic15 _ _ Shared03.fact687 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact977 : SecondCountableTopology (sp48) :=
  propLogic65 _ _ _ Shared03.fact641 fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact978 : SecondCountableTopology (sp19) :=
  propLogic64 _ _ _ Shared03.fact99 fact977 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact979 : ¬(BaireSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact385 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact980 : ¬(BaireSpace (sp19)) :=
  propLogic59 _ _ _ fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact981 : T0Space (sp48) :=
  propLogic65 _ _ _ Shared03.fact411 fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact982 : T0Space (sp19) :=
  propLogic64 _ _ _ Shared03.fact82 fact981 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact983 : TopologyByExample.TDSpace (sp48) :=
  propLogic65 _ _ _ Shared03.fact412 fact96 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact984 : ¬(T1Space (sp48)) :=
  propLogic38 _ _ _ Shared03.fact492 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact986 : ¬(T2Space (sp48)) :=
  propLogic38 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact987 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic40 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic38 _ _ _ Shared03.fact653 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact989 : ¬(Finite (sp48)) :=
  propLogic38 _ _ _ Shared03.fact635 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact990 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact439 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(T1Space (sp28)) :=
  propLogic67 _ _ _ Shared03.fact441 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact434 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(T2Space (sp28)) :=
  propLogic67 _ _ _ Shared03.fact443 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : TopologyByExample.DSpace (sp63) :=
  propLogic15 _ _ Shared03.fact681 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact995 : TopologyByExample.DSpace (sp28) :=
  propLogic66 _ _ _ fact994 Shared03.fact430 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact444 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact438 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic67 _ _ _ Shared03.fact419 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact436 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact420 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact422 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic68 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : CompactSpace (sp28) :=
  propLogic66 _ _ _ fact113 Shared03.fact426 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic68 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(PrespectralSpace (sp28)) :=
  propLogic68 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic66 _ _ _ fact119 Shared03.fact424 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic68 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact447 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(Finite (sp28)) :=
  propLogic67 _ _ _ Shared03.fact431 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : Countable (sp28) :=
  propLogic66 _ _ _ fact971 Shared03.fact429 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : FirstCountableTopology (sp28) :=
  propLogic66 _ _ _ fact126 Shared03.fact432 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : SecondCountableTopology (sp28) :=
  propLogic66 _ _ _ fact976 Shared03.fact437 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(BaireSpace (sp28)) :=
  propLogic67 _ _ _ Shared03.fact421 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : T0Space (sp28) :=
  propLogic66 _ _ _ fact131 Shared03.fact440 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : TopologyByExample.TDSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact145 fact96 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1016 : ¬(T1Space (sp63)) :=
  have _h2165 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1017 : ¬(T1Space (sp54)) :=
  propLogic40 _ _ _ fact1016 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact433 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1019 : ¬(T2Space (sp54)) :=
  propLogic38 _ _ _ Shared03.fact442 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1020 : TopologyByExample.DSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact113 fact994 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact114 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact115 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic38 _ _ _ Shared03.fact110 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact146 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1025 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact117 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1026 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact116 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1027 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic40 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1028 : CompactSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact425 fact113 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1029 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic40 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1030 : ¬(PrespectralSpace (sp54)) :=
  propLogic40 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1031 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic65 _ _ _ Shared03.fact127 fact119 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic40 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact446 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1034 : ¬(Finite (sp54)) :=
  propLogic38 _ _ _ Shared03.fact138 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1035 : Countable (sp54) :=
  propLogic65 _ _ _ Shared03.fact119 fact971 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1036 : FirstCountableTopology (sp54) :=
  propLogic65 _ _ _ Shared03.fact141 fact126 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1037 : SecondCountableTopology (sp54) :=
  propLogic65 _ _ _ Shared03.fact140 fact976 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1038 : ¬(BaireSpace (sp54)) :=
  propLogic38 _ _ _ Shared03.fact123 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1039 : T0Space (sp54) :=
  propLogic65 _ _ _ Shared03.fact151 fact131 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact1040 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact83 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1041 : ¬(T1Space (sp44)) :=
  propLogic38 _ _ _ Shared03.fact103 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1043 : ¬(T2Space (sp44)) :=
  propLogic38 _ _ _ Shared03.fact104 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1044 : TopologyByExample.DSpace (sp44) :=
  propLogic65 _ _ _ Shared03.fact88 fact994 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1045 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic15 _ _ Shared03.fact689 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1046 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic65 _ _ _ Shared03.fact90 fact1045 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1047 : TopologyByExample.SoberSpace (sp63) :=
  propLogic15 _ _ Shared03.fact678 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1048 : TopologyByExample.SoberSpace (sp44) :=
  propLogic65 _ _ _ Shared03.fact89 fact1047 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1049 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic38 _ _ _ Shared03.fact84 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic40 _ _ _ fact950 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1051 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic40 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic40 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1053 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic40 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1054 : CompactSpace (sp44) :=
  propLogic65 _ _ _ Shared03.fact94 fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1055 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic40 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1056 : ¬(PrespectralSpace (sp44)) :=
  propLogic40 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1057 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic65 _ _ _ Shared03.fact93 fact119 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic40 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic38 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1060 : ¬(Finite (sp44)) :=
  propLogic38 _ _ _ Shared03.fact98 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1061 : Countable (sp44) :=
  propLogic65 _ _ _ Shared03.fact97 fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1062 : FirstCountableTopology (sp44) :=
  propLogic65 _ _ _ Shared03.fact100 fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1063 : SecondCountableTopology (sp44) :=
  propLogic65 _ _ _ Shared03.fact99 fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1064 : ¬(BaireSpace (sp44)) :=
  propLogic40 _ _ _ fact129 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1065 : T0Space (sp44) :=
  propLogic65 _ _ _ Shared03.fact82 fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2265 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1067 : ¬(T2Space (sp63)) :=
  have _h2268 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2271 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1069 : ¬(Finite (sp63)) :=
  propLogic13 _ _ Shared03.fact682 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1070 : TopologyByExample.TDSpace (sp11) :=
  propLogic37 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1071 : Nonempty (sp32) := by
  have h2279 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2279
  have h2278 : Nonempty (sp32) := inferInstance
  exact h2278
private theorem fact1072 : ¬(T1Space (sp11)) :=
  have _h2280 : Nonempty (sp32) := condition1071
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2283 : Nonempty (sp32) := condition1071
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1074 : ¬(T2Space (sp11)) :=
  have _h2286 : Nonempty (sp32) := condition1071
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1075 : TopologyByExample.DSpace (sp11) :=
  propLogic37 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1076 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic36 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1077 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic36 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1078 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic71 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1079 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic97 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1080 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic36 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1081 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic36 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1082 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic36 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1083 : ¬(CompactSpace (sp11)) :=
  propLogic36 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1084 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic36 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1085 : ¬(PrespectralSpace (sp11)) :=
  propLogic36 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1086 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic36 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic36 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2315 : Nonempty (sp32) := condition1071
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1089 : ¬(Finite (sp11)) :=
  propLogic36 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1090 : Countable (sp11) :=
  propLogic37 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1091 : ¬(FirstCountableTopology (sp11)) :=
  propLogic36 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1092 : ¬(SecondCountableTopology (sp11)) :=
  propLogic36 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1093 : BaireSpace (sp11) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1094 : T0Space (sp11) :=
  propLogic37 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1095 : TopologyByExample.TDSpace (sp10) :=
  propLogic37 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1096 : Nonempty (sp31) := by
  have h2333 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2333
  have h2332 : Nonempty (sp31) := inferInstance
  exact h2332
private theorem fact1097 : ¬(T1Space (sp10)) :=
  have _h2334 : Nonempty (sp31) := condition1096
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2337 : Nonempty (sp31) := condition1096
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1099 : ¬(T2Space (sp10)) :=
  have _h2340 : Nonempty (sp31) := condition1096
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1100 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic36 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic36 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1102 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic36 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic71 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1104 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic97 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic36 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic36 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1107 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic36 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1108 : ¬(CompactSpace (sp10)) :=
  propLogic36 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1109 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic36 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1110 : ¬(PrespectralSpace (sp10)) :=
  propLogic36 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1111 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic37 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic36 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2369 : Nonempty (sp31) := condition1096
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1114 : ¬(Finite (sp10)) :=
  propLogic36 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1115 : Countable (sp10) :=
  propLogic37 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1116 : ¬(FirstCountableTopology (sp10)) :=
  propLogic36 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1117 : ¬(SecondCountableTopology (sp10)) :=
  propLogic36 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1118 : BaireSpace (sp10) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1119 : T0Space (sp10) :=
  propLogic37 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1120 : TopologyByExample.TDSpace (sp33) :=
  propLogic37 _ _ fact72 («conditional_rule.closed-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1121 : Nonempty (sp56) := by
  have h2387 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2387
  have h2386 : Nonempty (sp56) := inferInstance
  exact h2386
private theorem fact1122 : ¬(T1Space (sp33)) :=
  have _h2388 : Nonempty (sp56) := condition1121
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2391 : Nonempty (sp56) := condition1121
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1124 : ¬(T2Space (sp33)) :=
  have _h2394 : Nonempty (sp56) := condition1121
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1125 : TopologyByExample.DSpace (sp33) :=
  propLogic37 _ _ fact76 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1126 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic36 _ _ fact77 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1127 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic36 _ _ fact78 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic71 _ _ fact79 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic97 _ _ _ fact80 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic36 _ _ fact81 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic36 _ _ fact82 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1132 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic36 _ _ fact83 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1133 : ¬(CompactSpace (sp33)) :=
  propLogic36 _ _ fact84 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1134 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic36 _ _ fact85 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1135 : ¬(PrespectralSpace (sp33)) :=
  propLogic36 _ _ fact86 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1136 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic37 _ _ fact87 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic36 _ _ fact88 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2423 : Nonempty (sp56) := condition1121
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1139 : ¬(Finite (sp33)) :=
  propLogic36 _ _ fact90 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1140 : Countable (sp33) :=
  propLogic37 _ _ fact91 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1141 : ¬(FirstCountableTopology (sp33)) :=
  propLogic36 _ _ fact92 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1142 : ¬(SecondCountableTopology (sp33)) :=
  propLogic36 _ _ fact93 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1143 : BaireSpace (sp33) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1144 : T0Space (sp33) :=
  propLogic37 _ _ fact95 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1145 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact1146 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic59 _ _ _ fact1145 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1147 : ¬(T1Space (sp38)) :=
  propLogic57 _ _ _ Shared00.fact188 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic57 _ _ _ Shared00.fact168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1149 : ¬(T2Space (sp38)) :=
  propLogic57 _ _ _ Shared00.fact190 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1150 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact1151 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact1152 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic2 _ _ fact1151 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact1153 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic34 _ _ _ fact1150 fact1152 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1154 : TopologyByExample.DSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact156 fact1153 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1155 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact194 fact1152 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1156 : TopologyByExample.SoberSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact180 fact1151 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1157 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic10 _ _ _ fact1150 fact1145 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic59 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1160 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic59 _ _ _ fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1161 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1162 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1161 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic59 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic59 _ _ _ fact1161 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1165 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1166 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1165 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1167 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic2 _ _ fact1166 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1168 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1167 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1169 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact153 fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1170 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1171 : CompactSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact144 fact1170 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1172 : LocallyCompactSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact169 fact1167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1173 : PrespectralSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact148 fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1174 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1165 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1175 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact141 fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic57 _ _ _ Shared00.fact157 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic57 _ _ _ Shared00.fact201 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1178 : ¬(Finite (sp38)) :=
  propLogic57 _ _ _ Shared00.fact158 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1179 : ¬(Countable (sp38)) :=
  propLogic57 _ _ _ Shared00.fact155 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1180 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1181 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1180 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1182 : FirstCountableTopology (sp38) :=
  propLogic64 _ _ _ Shared00.fact163 fact1181 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1183 : ¬(SecondCountableTopology (sp38)) :=
  propLogic57 _ _ _ Shared00.fact175 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1184 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1185 : BaireSpace (sp38) :=
  propLogic64 _ _ _ Shared00.fact137 fact1184 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1186 : T0Space (sp38) :=
  propLogic64 _ _ _ Shared00.fact187 fact1150 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1187 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic36 _ _ fact159 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1188 : ¬(T1Space (sp12)) :=
  have _h2506 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1189 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2509 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1190 : ¬(T2Space (sp12)) :=
  have _h2512 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1191 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic36 _ _ fact163 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1192 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic36 _ _ fact164 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1193 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic36 _ _ fact165 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic71 _ _ fact169 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact171 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic36 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic36 _ _ fact175 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1198 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic36 _ _ fact176 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1199 : ¬(CompactSpace (sp12)) :=
  propLogic36 _ _ fact178 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1200 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic36 _ _ fact179 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1201 : ¬(PrespectralSpace (sp12)) :=
  propLogic36 _ _ fact181 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1202 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic36 _ _ fact182 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1203 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic36 _ _ fact184 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1204 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2541 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1205 : ¬(Finite (sp12)) :=
  propLogic36 _ _ fact188 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1206 : ¬(Countable (sp12)) :=
  propLogic36 _ _ fact190 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1207 : FirstCountableTopology (sp12) :=
  propLogic37 _ _ fact191 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1208 : SecondCountableTopology (sp12) :=
  propLogic37 _ _ fact193 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1209 : BaireSpace (sp12) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1210 : T0Space (sp12) :=
  propLogic37 _ _ fact195 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1211 : TopologyByExample.TDSpace (sp23) :=
  propLogic37 _ _ fact220 («conditional_rule.closed-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1212 : Nonempty (sp47) := by
  have h2559 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2559
  have h2558 : Nonempty (sp47) := inferInstance
  exact h2558
private theorem fact1213 : ¬(T1Space (sp23)) :=
  have _h2560 : Nonempty (sp47) := condition1212
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2563 : Nonempty (sp47) := condition1212
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1215 : ¬(T2Space (sp23)) :=
  have _h2566 : Nonempty (sp47) := condition1212
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1216 : TopologyByExample.DSpace (sp23) :=
  propLogic37 _ _ fact224 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic36 _ _ fact225 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic36 _ _ fact226 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic71 _ _ fact227 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic97 _ _ _ fact228 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic36 _ _ fact229 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic36 _ _ fact230 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1223 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic36 _ _ fact231 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1224 : ¬(CompactSpace (sp23)) :=
  propLogic36 _ _ fact232 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic36 _ _ fact233 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1226 : ¬(PrespectralSpace (sp23)) :=
  propLogic36 _ _ fact234 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1227 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic36 _ _ fact235 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic36 _ _ fact236 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2595 : Nonempty (sp47) := condition1212
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1230 : ¬(Finite (sp23)) :=
  propLogic36 _ _ fact238 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1231 : ¬(Countable (sp23)) :=
  propLogic36 _ _ fact239 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1232 : FirstCountableTopology (sp23) :=
  propLogic37 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1233 : SecondCountableTopology (sp23) :=
  propLogic37 _ _ fact241 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1234 : BaireSpace (sp23) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1235 : T0Space (sp23) :=
  propLogic37 _ _ fact243 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1236 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic13 _ _ fact244 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1237 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic13 _ _ fact249 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1238 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact1237 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact1239 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic13 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact1239 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact1241 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact1242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h2624 : Nonempty (sp37) := condition245
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1243 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic12 _ _ fact1242 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact1244 : ¬(T2Space (sp3)) :=
  propLogic25 _ _ _ fact1241 fact1243 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic13 _ _ fact250 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic13 _ _ fact251 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ fact252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1248 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact253 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic13 _ _ fact254 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic13 _ _ fact255 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1251 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic13 _ _ fact256 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1252 : CompactSpace (sp3) :=
  propLogic15 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1253 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic13 _ _ fact258 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1254 : ¬(PrespectralSpace (sp3)) :=
  propLogic13 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic13 _ _ fact261 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1256 : PreconnectedSpace (sp3) :=
  propLogic1 _ _ fact1241 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1257 : ¬(IndiscreteTopology (sp3)) :=
  propLogic0 _ _ fact1255 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1258 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic23 _ _ _ fact1256 fact1257 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1259 : ¬(Finite (sp3)) :=
  propLogic13 _ _ fact263 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1260 : ¬(Countable (sp3)) :=
  propLogic13 _ _ fact264 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1261 : FirstCountableTopology (sp3) :=
  propLogic15 _ _ fact265 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1262 : SecondCountableTopology (sp3) :=
  propLogic15 _ _ fact266 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1263 : BaireSpace (sp3) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1264 : T0Space (sp3) :=
  propLogic15 _ _ fact268 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1265 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic36 _ _ Shared03.fact561 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1266 : ¬(T1Space (sp17)) :=
  have _h2671 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2674 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1268 : ¬(T2Space (sp17)) :=
  have _h2677 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1269 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic36 _ _ Shared03.fact549 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic36 _ _ Shared03.fact567 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic36 _ _ Shared03.fact559 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic71 _ _ fact168 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1273 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic97 _ _ _ fact170 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic36 _ _ fact172 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic36 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1276 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic37 _ _ Shared03.fact547 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1277 : ¬(CompactSpace (sp17)) :=
  propLogic36 _ _ fact177 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1278 : LocallyCompactSpace (sp17) :=
  propLogic37 _ _ Shared03.fact555 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1279 : ¬(PrespectralSpace (sp17)) :=
  propLogic36 _ _ fact180 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1280 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic36 _ _ Shared03.fact543 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic36 _ _ fact183 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2706 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1283 : ¬(Finite (sp17)) :=
  propLogic36 _ _ fact187 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1284 : ¬(Countable (sp17)) :=
  propLogic36 _ _ fact189 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1285 : FirstCountableTopology (sp17) :=
  propLogic37 _ _ Shared03.fact552 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1286 : SecondCountableTopology (sp17) :=
  propLogic37 _ _ fact192 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1287 : BaireSpace (sp17) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1288 : T0Space (sp17) :=
  propLogic37 _ _ Shared03.fact562 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1289 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic13 _ _ fact269 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1290 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic13 _ _ fact274 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1291 : ¬(T1Space (sp5)) :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1292 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic13 _ _ fact285 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1293 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic3 _ _ fact1292 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1294 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2735 : Nonempty (sp41) := condition270
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1296 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic12 _ _ fact1295 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1297 : ¬(T2Space (sp5)) :=
  propLogic25 _ _ _ fact1294 fact1296 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic13 _ _ fact275 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic13 _ _ fact276 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic12 _ _ fact277 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic98 _ _ _ fact278 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic13 _ _ fact279 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic13 _ _ fact280 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic15 _ _ fact281 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1305 : CompactSpace (sp5) :=
  propLogic15 _ _ fact282 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1306 : LocallyCompactSpace (sp5) :=
  propLogic15 _ _ fact283 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1307 : ¬(PrespectralSpace (sp5)) :=
  propLogic13 _ _ fact284 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic13 _ _ fact286 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic25 _ _ _ fact1306 fact1307 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp5)))
private theorem fact1310 : ¬(Finite (sp5)) :=
  propLogic13 _ _ fact288 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1311 : ¬(Countable (sp5)) :=
  propLogic13 _ _ fact289 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1312 : FirstCountableTopology (sp5) :=
  propLogic15 _ _ fact290 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1313 : SecondCountableTopology (sp5) :=
  propLogic15 _ _ fact291 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1314 : BaireSpace (sp5) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1315 : T0Space (sp5) :=
  propLogic15 _ _ fact293 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1316 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact985 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1317 : ¬(T1Space (sp1)) :=
  propLogic67 _ _ _ Shared01.fact988 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1318 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact967 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1319 : ¬(T2Space (sp1)) :=
  propLogic67 _ _ _ Shared01.fact989 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1320 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact962 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1321 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact990 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact982 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic67 _ _ _ Shared01.fact939 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1324 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact962 Shared01.fact975 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1325 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic68 _ _ _ Shared03.fact942 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1326 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic68 _ _ _ Shared03.fact941 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1327 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact953 Shared01.fact959 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1328 : CompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact979 Shared01.fact953 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1329 : LocallyCompactSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact952 Shared01.fact969 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1330 : PrespectralSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact950 Shared01.fact956 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1331 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact949 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1332 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact971 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1333 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic67 _ _ _ Shared01.fact991 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1334 : ¬(Finite (sp1)) :=
  propLogic67 _ _ _ Shared01.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1335 : ¬(Countable (sp1)) :=
  propLogic67 _ _ _ Shared01.fact961 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1336 : FirstCountableTopology (sp1) :=
  propLogic66 _ _ _ Shared03.fact957 Shared01.fact966 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1337 : SecondCountableTopology (sp1) :=
  propLogic66 _ _ _ Shared03.fact956 Shared01.fact981 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1338 : BaireSpace (sp1) :=
  propLogic66 _ _ _ Shared03.fact945 Shared01.fact947 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1339 : T0Space (sp1) :=
  propLogic66 _ _ _ Shared03.fact937 Shared01.fact987 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact1340 : ¬(T1Space (sp14)) :=
  propLogic67 _ _ _ Shared03.fact536 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic67 _ _ _ Shared03.fact527 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1342 : ¬(T2Space (sp14)) :=
  propLogic67 _ _ _ Shared03.fact537 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1343 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic67 _ _ _ Shared03.fact539 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1344 : ¬(Finite (sp14)) :=
  propLogic67 _ _ _ Shared03.fact524 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1345 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic36 _ _ fact345 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1346 : ¬(T1Space (sp43)) :=
  have _h2836 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1347 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2839 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1348 : ¬(T2Space (sp43)) :=
  have _h2842 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1349 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic36 _ _ fact349 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1350 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic36 _ _ fact350 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1351 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic36 _ _ fact351 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic71 _ _ fact352 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1353 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic97 _ _ _ fact353 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1354 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic36 _ _ fact354 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1355 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic36 _ _ fact355 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1356 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic36 _ _ fact356 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1357 : ¬(CompactSpace (sp43)) :=
  propLogic36 _ _ fact357 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1358 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic36 _ _ fact358 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1359 : ¬(PrespectralSpace (sp43)) :=
  propLogic36 _ _ fact359 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1360 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic37 _ _ fact360 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic36 _ _ fact361 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2871 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1363 : ¬(Finite (sp43)) :=
  propLogic36 _ _ fact363 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1364 : ¬(Countable (sp43)) :=
  propLogic36 _ _ fact364 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1365 : FirstCountableTopology (sp43) :=
  propLogic37 _ _ fact365 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1366 : SecondCountableTopology (sp43) :=
  propLogic37 _ _ fact366 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1367 : BaireSpace (sp43) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1368 : T0Space (sp43) :=
  propLogic37 _ _ fact368 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1369 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic13 _ _ fact369 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1370 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic13 _ _ fact374 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1371 : ¬(T1Space (sp22)) :=
  propLogic3 _ _ fact1370 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp22)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic13 _ _ fact375 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1372 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1374 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1375 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h2900 : Nonempty (sp58) := condition370
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1376 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic12 _ _ fact1375 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1377 : ¬(T2Space (sp22)) :=
  propLogic25 _ _ _ fact1374 fact1376 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1378 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic13 _ _ fact376 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1379 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ fact377 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1380 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact378 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1381 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic13 _ _ fact379 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1382 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic13 _ _ fact380 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1383 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic13 _ _ fact381 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1384 : CompactSpace (sp22) :=
  propLogic15 _ _ fact382 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1385 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic13 _ _ fact383 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1386 : ¬(PrespectralSpace (sp22)) :=
  propLogic13 _ _ fact384 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1387 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic15 _ _ fact385 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1388 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic13 _ _ fact386 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1389 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1374 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1390 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1388 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic23 _ _ _ fact1389 fact1390 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1392 : ¬(Finite (sp22)) :=
  propLogic13 _ _ fact388 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1393 : ¬(Countable (sp22)) :=
  propLogic13 _ _ fact389 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1394 : FirstCountableTopology (sp22) :=
  propLogic15 _ _ fact390 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1395 : SecondCountableTopology (sp22) :=
  propLogic15 _ _ fact391 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1396 : BaireSpace (sp22) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1397 : T0Space (sp22) :=
  propLogic15 _ _ fact393 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1398 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic36 _ _ fact500 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1399 : ¬(T1Space (sp6)) :=
  have _h2947 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1400 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2950 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1401 : ¬(T2Space (sp6)) :=
  have _h2953 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1402 : TopologyByExample.DSpace (sp6) :=
  propLogic37 _ _ fact505 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1403 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic36 _ _ fact506 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1404 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic36 _ _ fact507 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1405 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic71 _ _ fact508 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact509 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1407 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic36 _ _ fact510 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1408 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic36 _ _ fact511 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1409 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic36 _ _ fact514 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1410 : ¬(CompactSpace (sp6)) :=
  propLogic36 _ _ fact516 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1411 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic36 _ _ fact518 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1412 : ¬(PrespectralSpace (sp6)) :=
  propLogic36 _ _ fact520 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1413 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic36 _ _ fact522 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1414 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic36 _ _ fact524 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1415 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2982 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1416 : ¬(Finite (sp6)) :=
  propLogic36 _ _ fact526 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1417 : Countable (sp6) :=
  propLogic37 _ _ fact528 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1418 : FirstCountableTopology (sp6) :=
  propLogic37 _ _ fact530 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1419 : SecondCountableTopology (sp6) :=
  propLogic37 _ _ fact532 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1420 : BaireSpace (sp6) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1421 : T0Space (sp6) :=
  propLogic37 _ _ fact535 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1422 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic13 _ _ fact661 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1423 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1422 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1424 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic13 _ _ fact678 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1425 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1424 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1426 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic14 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1427 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h3009 : Nonempty (sp25) := condition663
  propLogic16 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1428 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic12 _ _ fact1427 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1429 : ¬(T2Space (sp0)) :=
  propLogic25 _ _ _ fact1426 fact1428 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1430 : TopologyByExample.DSpace (sp0) :=
  propLogic15 _ _ fact667 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1431 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic13 _ _ fact668 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1432 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic13 _ _ fact669 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1433 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic12 _ _ fact670 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1434 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact671 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1435 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic13 _ _ fact672 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1436 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic13 _ _ fact673 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1437 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic13 _ _ fact674 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1438 : CompactSpace (sp0) :=
  propLogic15 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1439 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic13 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1440 : ¬(PrespectralSpace (sp0)) :=
  propLogic13 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic13 _ _ fact679 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1442 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact1426 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1443 : ¬(IndiscreteTopology (sp0)) :=
  propLogic0 _ _ fact1441 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1444 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic23 _ _ _ fact1442 fact1443 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1445 : ¬(Finite (sp0)) :=
  propLogic13 _ _ fact681 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1446 : Countable (sp0) :=
  propLogic15 _ _ fact682 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1447 : FirstCountableTopology (sp0) :=
  propLogic15 _ _ fact683 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1448 : SecondCountableTopology (sp0) :=
  propLogic15 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1449 : BaireSpace (sp0) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1450 : T0Space (sp0) :=
  propLogic15 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1451 : TopologyByExample.TDSpace (sp9) :=
  propLogic37 _ _ fact687 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1452 : Nonempty (CofiniteTopology ℕ) := by
  have h3060 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3060
  have h3059 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3060
    exact (inferInstance))
  exact h3059
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1453 : Nonempty (sp29) := by
  have h3061 : Nonempty (CofiniteTopology ℕ) := condition1452
  let : Nonempty (CofiniteTopology ℕ) := h3061
  have h3058 : Nonempty (sp29) := inferInstance
  exact h3058
private theorem fact1454 : ¬(T1Space (sp9)) :=
  have _h3062 : Nonempty (sp29) := condition1453
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3065 : Nonempty (sp29) := condition1453
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1456 : ¬(T2Space (sp9)) :=
  have _h3068 : Nonempty (sp29) := condition1453
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1457 : TopologyByExample.DSpace (sp9) :=
  propLogic37 _ _ fact693 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1458 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic36 _ _ fact694 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1459 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic36 _ _ fact695 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1460 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic71 _ _ fact696 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1461 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic97 _ _ _ fact697 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1462 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic36 _ _ fact698 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1463 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic36 _ _ fact699 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1464 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic36 _ _ fact700 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1465 : CompactSpace (sp9) :=
  propLogic37 _ _ fact701 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1466 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic36 _ _ fact702 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1467 : ¬(PrespectralSpace (sp9)) :=
  propLogic36 _ _ fact703 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1468 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic36 _ _ fact704 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic36 _ _ fact705 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3097 : Nonempty (sp29) := condition1453
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1471 : ¬(Finite (sp9)) :=
  propLogic36 _ _ fact707 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1472 : Countable (sp9) :=
  propLogic37 _ _ fact708 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1473 : FirstCountableTopology (sp9) :=
  propLogic37 _ _ fact709 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1474 : SecondCountableTopology (sp9) :=
  propLogic37 _ _ fact710 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1475 : BaireSpace (sp9) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1476 : T0Space (sp9) :=
  propLogic37 _ _ fact712 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1477 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic36 _ _ fact793 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1478 : Nonempty (sp49) := by
  have h3115 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h3115
  have h3114 : Nonempty (sp49) := inferInstance
  exact h3114
private theorem fact1479 : ¬(T1Space (sp27)) :=
  have _h3116 : Nonempty (sp49) := condition1478
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1480 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3119 : Nonempty (sp49) := condition1478
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1481 : ¬(T2Space (sp27)) :=
  have _h3122 : Nonempty (sp49) := condition1478
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1482 : TopologyByExample.DSpace (sp27) :=
  propLogic37 _ _ fact797 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1483 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic36 _ _ fact798 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1484 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic36 _ _ fact799 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1485 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic71 _ _ fact800 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1486 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic97 _ _ _ fact801 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1487 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic36 _ _ fact802 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1488 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic36 _ _ fact803 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1489 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic36 _ _ fact804 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1490 : ¬(CompactSpace (sp27)) :=
  propLogic36 _ _ fact805 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1491 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic36 _ _ fact806 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1492 : ¬(PrespectralSpace (sp27)) :=
  propLogic36 _ _ fact807 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1493 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic37 _ _ fact808 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1494 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic36 _ _ fact809 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1495 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3151 : Nonempty (sp49) := condition1478
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1496 : ¬(Finite (sp27)) :=
  propLogic36 _ _ fact811 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1497 : Countable (sp27) :=
  propLogic37 _ _ fact812 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1498 : FirstCountableTopology (sp27) :=
  propLogic37 _ _ fact813 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1499 : SecondCountableTopology (sp27) :=
  propLogic37 _ _ fact814 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1500 : BaireSpace (sp27) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1501 : T0Space (sp27) :=
  propLogic37 _ _ fact816 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1502 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ fact841 («conditional_rule.closed-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1503 : Nonempty (sp64) := by
  have h3169 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h3169
  have h3168 : Nonempty (sp64) := inferInstance
  exact h3168
private theorem fact1504 : ¬(T1Space (sp52)) :=
  have _h3170 : Nonempty (sp64) := condition1503
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1505 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3173 : Nonempty (sp64) := condition1503
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1506 : ¬(T2Space (sp52)) :=
  have _h3176 : Nonempty (sp64) := condition1503
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1507 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ fact845 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1508 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic36 _ _ fact846 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1509 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic36 _ _ fact847 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1510 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic71 _ _ fact848 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1511 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic97 _ _ _ fact849 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1512 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic36 _ _ fact850 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1513 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic36 _ _ fact851 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1514 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic36 _ _ fact852 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1515 : ¬(CompactSpace (sp52)) :=
  propLogic36 _ _ fact853 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1516 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic36 _ _ fact854 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1517 : ¬(PrespectralSpace (sp52)) :=
  propLogic36 _ _ fact855 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1518 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic37 _ _ fact856 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1519 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic36 _ _ fact857 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1520 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3205 : Nonempty (sp64) := condition1503
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1521 : ¬(Finite (sp52)) :=
  propLogic36 _ _ fact859 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1522 : Countable (sp52) :=
  propLogic37 _ _ fact860 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1523 : FirstCountableTopology (sp52) :=
  propLogic37 _ _ fact861 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1524 : SecondCountableTopology (sp52) :=
  propLogic37 _ _ fact862 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1525 : BaireSpace (sp52) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1526 : T0Space (sp52) :=
  propLogic37 _ _ fact864 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1527 : TopologyByExample.TDSpace (sp62) :=
  propLogic15 _ _ Shared03.fact685 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1528 : ¬(T1Space (sp62)) :=
  have _h3222 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3225 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1530 : ¬(T2Space (sp62)) :=
  have _h3228 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1531 : TopologyByExample.DSpace (sp62) :=
  propLogic15 _ _ Shared03.fact681 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1532 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic15 _ _ Shared03.fact689 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1533 : TopologyByExample.SoberSpace (sp62) :=
  propLogic15 _ _ Shared03.fact678 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic12 _ _ Shared03.fact658 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic98 _ _ _ Shared03.fact686 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact660 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact659 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1538 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact679 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1539 : ¬(CompactSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact670 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact657 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1541 : ¬(PrespectralSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact671 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic15 _ _ Shared03.fact669 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ Shared03.fact684 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3257 : Nonempty ℚ := condition140
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1545 : ¬(Finite (sp62)) :=
  propLogic13 _ _ Shared03.fact682 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1546 : Countable (sp62) :=
  propLogic15 _ _ Shared03.fact663 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1547 : FirstCountableTopology (sp62) :=
  propLogic15 _ _ Shared03.fact683 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1548 : SecondCountableTopology (sp62) :=
  propLogic15 _ _ Shared03.fact687 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1549 : BaireSpace (sp62) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1550 : T0Space (sp62) :=
  propLogic15 _ _ Shared03.fact688 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic36 _ _ fact990 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1552 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3277 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1553 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3276 : Nonempty (CofiniteTopology ℕ) := condition1452
  let : Nonempty (CofiniteTopology ℕ) := h3276
  have h3278 : Nonempty TopologyByExample.NatTopScottSpace := condition1552
  let : Nonempty TopologyByExample.NatTopScottSpace := h3278
  have h3275 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1554 : Nonempty (sp28) := by
  have h3279 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1553
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3279
  have h3274 : Nonempty (sp28) := inferInstance
  exact h3274
private theorem fact1555 : ¬(T1Space (sp8)) :=
  have _h3280 : Nonempty (sp28) := condition1554
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3283 : Nonempty (sp28) := condition1554
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1557 : ¬(T2Space (sp8)) :=
  have _h3286 : Nonempty (sp28) := condition1554
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1558 : TopologyByExample.DSpace (sp8) :=
  propLogic37 _ _ fact995 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1559 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic36 _ _ fact996 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic36 _ _ fact997 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1561 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic71 _ _ fact998 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1562 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact999 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1563 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic36 _ _ fact1000 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1564 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic36 _ _ fact1001 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1565 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic36 _ _ fact1002 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1566 : CompactSpace (sp8) :=
  propLogic37 _ _ fact1003 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1567 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic36 _ _ fact1004 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1568 : ¬(PrespectralSpace (sp8)) :=
  propLogic36 _ _ fact1005 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1569 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic37 _ _ fact1006 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic36 _ _ fact1007 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1571 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3315 : Nonempty (sp28) := condition1554
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1572 : ¬(Finite (sp8)) :=
  propLogic36 _ _ fact1009 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1573 : Countable (sp8) :=
  propLogic37 _ _ fact1010 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1574 : FirstCountableTopology (sp8) :=
  propLogic37 _ _ fact1011 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1575 : SecondCountableTopology (sp8) :=
  propLogic37 _ _ fact1012 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1576 : BaireSpace (sp8) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1577 : T0Space (sp8) :=
  propLogic37 _ _ fact1014 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1578 : TopologyByExample.TDSpace (sp30) :=
  propLogic37 _ _ fact1015 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1579 : Nonempty (sp54) := by
  have h3333 : Nonempty (CofiniteTopology ℕ) := condition1452
  let : Nonempty (CofiniteTopology ℕ) := h3333
  have h3332 : Nonempty (sp54) := inferInstance
  exact h3332
private theorem fact1580 : ¬(T1Space (sp30)) :=
  have _h3334 : Nonempty (sp54) := condition1579
  propLogic16 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3337 : Nonempty (sp54) := condition1579
  propLogic16 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1582 : ¬(T2Space (sp30)) :=
  have _h3340 : Nonempty (sp54) := condition1579
  propLogic16 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1583 : TopologyByExample.DSpace (sp30) :=
  propLogic37 _ _ fact1020 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1584 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic36 _ _ fact1021 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1585 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic36 _ _ fact1022 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1586 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic71 _ _ fact1023 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1587 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic97 _ _ _ fact1024 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1588 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic36 _ _ fact1025 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1589 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic36 _ _ fact1026 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1590 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic36 _ _ fact1027 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1591 : CompactSpace (sp30) :=
  propLogic37 _ _ fact1028 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1592 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic36 _ _ fact1029 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1593 : ¬(PrespectralSpace (sp30)) :=
  propLogic36 _ _ fact1030 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1594 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic37 _ _ fact1031 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic36 _ _ fact1032 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1596 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3369 : Nonempty (sp54) := condition1579
  propLogic16 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1597 : ¬(Finite (sp30)) :=
  propLogic36 _ _ fact1034 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1598 : Countable (sp30) :=
  propLogic37 _ _ fact1035 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1599 : FirstCountableTopology (sp30) :=
  propLogic37 _ _ fact1036 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1600 : SecondCountableTopology (sp30) :=
  propLogic37 _ _ fact1037 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1601 : BaireSpace (sp30) :=
  propLogic14 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1602 : T0Space (sp30) :=
  propLogic37 _ _ fact1039 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1603 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic59 _ _ _ fact1145 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1604 : ¬(T1Space (sp55)) :=
  propLogic57 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1605 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1606 : ¬(T2Space (sp55)) :=
  propLogic57 _ _ _ Shared03.fact916 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1607 : TopologyByExample.DSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact897 fact1153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1608 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic64 _ _ _ Shared02.fact154 fact1152 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1609 : TopologyByExample.SoberSpace (sp55) :=
  propLogic64 _ _ _ Shared02.fact147 fact1151 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1610 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic59 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1611 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic59 _ _ _ fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1612 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic59 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1613 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic59 _ _ _ fact1161 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1614 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact880 fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1615 : ¬(CompactSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact873 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1616 : LocallyCompactSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact879 fact1167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1617 : PrespectralSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact877 fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1618 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic64 _ _ _ Shared02.fact125 fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1619 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact894 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1620 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact890 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1621 : ¬(Finite (sp55)) :=
  propLogic57 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1622 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1623 : Countable (sp55) :=
  propLogic64 _ _ _ Shared03.fact901 fact1622 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1624 : FirstCountableTopology (sp55) :=
  propLogic64 _ _ _ Shared03.fact885 fact1181 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1625 : SecondCountableTopology (sp55) :=
  propLogic64 _ _ _ Shared03.fact902 fact1180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1626 : BaireSpace (sp55) :=
  propLogic64 _ _ _ Shared03.fact944 fact1184 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1627 : T0Space (sp55) :=
  propLogic64 _ _ _ Shared03.fact906 fact1150 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1628 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic38 _ _ _ fact1145 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1629 : ¬(T1Space (sp51)) :=
  propLogic40 _ _ _ Shared02.fact72 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1630 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact68 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1631 : ¬(T2Space (sp51)) :=
  propLogic40 _ _ _ Shared02.fact73 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1632 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact63 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1633 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact67 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1634 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact70 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1635 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic38 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1636 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact69 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1637 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic38 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1638 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic38 _ _ _ fact1161 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1639 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic65 _ _ _ fact1168 Shared02.fact59 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1640 : CompactSpace (sp51) :=
  propLogic65 _ _ _ fact1170 Shared02.fact50 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1641 : LocallyCompactSpace (sp51) :=
  propLogic65 _ _ _ fact1167 Shared02.fact58 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1642 : PrespectralSpace (sp51) :=
  propLogic65 _ _ _ fact1166 Shared02.fact51 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1643 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic65 _ _ _ fact1174 Shared02.fact49 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1644 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact54 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1645 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic40 _ _ _ Shared02.fact74 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1646 : ¬(Finite (sp51)) :=
  propLogic40 _ _ _ Shared02.fact65 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1647 : Countable (sp51) :=
  propLogic65 _ _ _ fact1622 Shared02.fact62 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1648 : FirstCountableTopology (sp51) :=
  propLogic65 _ _ _ fact1181 Shared02.fact66 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1649 : SecondCountableTopology (sp51) :=
  propLogic65 _ _ _ fact1180 Shared02.fact61 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1650 : BaireSpace (sp51) :=
  propLogic65 _ _ _ fact1184 Shared02.fact47 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1651 : T0Space (sp51) :=
  propLogic65 _ _ _ fact1150 Shared02.fact60 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1652 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic36 _ _ fact1603 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1653 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3483 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1654 : Nonempty (sp55) := by
  have h3484 : Nonempty TopologyByExample.KhalimskyLine := condition1653
  let : Nonempty TopologyByExample.KhalimskyLine := h3484
  have h3482 : Nonempty (sp55) := inferInstance
  exact h3482
private theorem fact1655 : ¬(T1Space (sp36)) :=
  have _h3485 : Nonempty (sp55) := condition1654
  propLogic16 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1656 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3488 : Nonempty (sp55) := condition1654
  propLogic16 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1657 : ¬(T2Space (sp36)) :=
  have _h3491 : Nonempty (sp55) := condition1654
  propLogic16 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1658 : TopologyByExample.DSpace (sp36) :=
  propLogic37 _ _ fact1607 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1659 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic37 _ _ fact1608 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1660 : TopologyByExample.SoberSpace (sp36) :=
  propLogic37 _ _ fact1609 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1661 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic36 _ _ fact1610 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1662 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic36 _ _ fact1611 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1663 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic36 _ _ fact1612 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1664 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic36 _ _ fact1613 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1665 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic37 _ _ fact1614 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1666 : CompactSpace (sp36) :=
  propLogic14 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1667 : LocallyCompactSpace (sp36) :=
  propLogic37 _ _ fact1616 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1668 : PrespectralSpace (sp36) :=
  propLogic37 _ _ fact1617 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1669 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic37 _ _ fact1618 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1670 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic36 _ _ fact1619 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1671 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3520 : Nonempty (sp55) := condition1654
  propLogic16 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1672 : ¬(Finite (sp36)) :=
  propLogic36 _ _ fact1621 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1673 : Countable (sp36) :=
  propLogic37 _ _ fact1623 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1674 : FirstCountableTopology (sp36) :=
  propLogic37 _ _ fact1624 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1675 : SecondCountableTopology (sp36) :=
  propLogic37 _ _ fact1625 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1676 : BaireSpace (sp36) :=
  propLogic37 _ _ fact1626 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1677 : T0Space (sp36) :=
  propLogic37 _ _ fact1627 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1678 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1679 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic3 _ _ fact1678 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1680 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1159 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1681 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic11 _ _ _ fact1165 fact1680 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1682 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1683 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic23 _ _ _ fact1170 fact1682 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1684 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1685 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1684 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1686 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1678 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1687 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic23 _ _ _ fact1685 fact1686 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1688 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1689 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1690 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact890 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1691 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1690 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1692 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1693 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1692 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1694 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact894 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
-- 10001000000000000001000: sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524305 : Nat).testBit i.val) :=
  Core.mk_realises 524305 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_true fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524305 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact23, realises134⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact47, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_true fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact71, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact95, realises170⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact123, fact124, fact125, fact127, fact128, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact105) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_false fact118) (dec_true fact120) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact127) (dec_false fact128) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact132, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact133, fact134, fact136, fact135, fact137, fact139, fact138, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact133) (dec_true fact134) (dec_true fact136) (dec_true fact135) (dec_true fact137) (dec_true fact139) (dec_true fact138) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact158, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact169, fact171, fact173, fact175, fact176, fact178, fact179, fact181, fact182, fact184, fact186, fact188, fact190, fact191, fact193, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact169) (dec_false fact171) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact182) (dec_false fact184) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_true fact191) (dec_true fact193) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact195, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_true fact217) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact219, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_false fact242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact243, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact244, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact244) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact268, realises332⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact561, Shared03.fact564, Shared03.fact554, Shared03.fact566, Shared03.fact549, Shared03.fact567, Shared03.fact559, fact168, fact170, fact172, fact174, Shared03.fact547, fact177, Shared03.fact555, fact180, Shared03.fact543, fact183, fact185, fact187, fact189, Shared03.fact552, fact192, Shared03.fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared03.fact561) (dec_false Shared03.fact564) (dec_false Shared03.fact554) (dec_false Shared03.fact566) (dec_false Shared03.fact549) (dec_false Shared03.fact567) (dec_false Shared03.fact559) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_true Shared03.fact547) (dec_false fact177) (dec_true Shared03.fact555) (dec_false fact180) (dec_false Shared03.fact543) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_true Shared03.fact552) (dec_true fact192) (dec_false Shared03.fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact562, realises339⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact269, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact269) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_true fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact293, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact294, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact294) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact318, realises354⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact332, fact333, fact334, fact335, fact337, fact338, fact339, fact340, fact341, fact342, fact343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_true fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_false fact343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact344, realises368⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact368, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact369, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact369) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_true fact391) (dec_false fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact393, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact560, Shared03.fact563, Shared00.fact917, Shared00.fact923, Shared03.fact548, Shared03.fact557, Shared03.fact558, Shared02.fact873, Shared02.fact896, Shared02.fact876, Shared03.fact544, Shared03.fact546, Shared02.fact912, Shared03.fact545, Shared02.fact875, Shared02.fact910, Shared00.fact918, Shared00.fact924, Shared00.fact914, Shared02.fact872, Shared03.fact551, Shared03.fact550, Shared03.fact540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact560) (dec_false Shared03.fact563) (dec_false Shared00.fact917) (dec_false Shared00.fact923) (dec_false Shared03.fact548) (dec_false Shared03.fact557) (dec_false Shared03.fact558) (dec_false Shared02.fact873) (dec_true Shared02.fact896) (dec_false Shared02.fact876) (dec_true Shared03.fact544) (dec_true Shared03.fact546) (dec_false Shared02.fact912) (dec_true Shared03.fact545) (dec_false Shared02.fact875) (dec_true Shared02.fact910) (dec_false Shared00.fact918) (dec_false Shared00.fact924) (dec_false Shared00.fact914) (dec_false Shared02.fact872) (dec_true Shared03.fact551) (dec_true Shared03.fact550) (dec_false Shared03.fact540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact556, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_true fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact417, realises402⟩
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact441, realises416⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact443, fact442, fact445, fact444, fact446, fact447, fact448, fact454, fact455, fact459, fact458, fact460, fact461, fact457, fact462, fact463, fact464, fact465, fact466, fact468, fact469, fact470, fact474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact443) (dec_true fact442) (dec_true fact445) (dec_true fact444) (dec_true fact446) (dec_true fact447) (dec_true fact448) (dec_false fact454) (dec_false fact455) (dec_false fact459) (dec_false fact458) (dec_false fact460) (dec_false fact461) (dec_false fact457) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact468) (dec_true fact469) (dec_true fact470) (dec_false fact474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact475, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_true fact496) (dec_true fact497) (dec_false fact498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact499, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact500, fact501, fact502, fact503, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact514, fact516, fact518, fact520, fact522, fact524, fact525, fact526, fact528, fact530, fact532, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact514) (dec_false fact516) (dec_false fact518) (dec_false fact520) (dec_false fact522) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact528) (dec_true fact530) (dec_true fact532) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact535, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_true fact556) (dec_true fact557) (dec_false fact558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact559, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_true fact565) (dec_true fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_true fact580) (dec_true fact581) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact583, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact584, fact585, fact586, fact587, fact504, fact589, fact588, fact590, fact591, fact592, fact593, fact513, fact515, fact517, fact519, fact521, fact523, fact594, fact595, fact527, fact529, fact531, fact596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact504) (dec_true fact589) (dec_true fact588) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact513) (dec_false fact515) (dec_false fact517) (dec_false fact519) (dec_false fact521) (dec_false fact523) (dec_false fact594) (dec_false fact595) (dec_true fact527) (dec_true fact529) (dec_true fact531) (dec_false fact596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact534, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact597, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact597) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_true fact617) (dec_true fact618) (dec_true fact619) (dec_false fact620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact621, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact631, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact647, fact649, fact650, fact651, fact653, fact655, fact657, fact658⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_true fact641) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact653) (dec_true fact655) (dec_true fact657) (dec_false fact658)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact660, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact661, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact661) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_true fact683) (dec_true fact684) (dec_false fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact686, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact687, fact689, fact690, fact691, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact687) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_false fact711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact712, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact713, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact713) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_false fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact737, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact622, fact688, fact738, fact739, fact692, fact740, fact741, fact630, fact632, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact648, fact742, fact743, fact652, fact654, fact656, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact622) (dec_false fact688) (dec_false fact738) (dec_false fact739) (dec_true fact692) (dec_true fact740) (dec_true fact741) (dec_false fact630) (dec_false fact632) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_true fact640) (dec_false fact642) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_false fact742) (dec_false fact743) (dec_true fact652) (dec_true fact654) (dec_true fact656) (dec_false fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact659, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_false fact767)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact768, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_false fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact792, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact816, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_false fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact840, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_true fact861) (dec_true fact862) (dec_false fact863)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact864, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_true fact869) (dec_true fact870) (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_false fact887)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact888, realises459⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact892, fact901, fact908, fact912, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact932, fact934, fact936, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact892) (dec_false fact901) (dec_false fact908) (dec_false fact912) (dec_true fact916) (dec_true fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact932) (dec_true fact934) (dec_true fact936) (dec_false fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact938, realises460⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact939, fact940, fact941, fact942, fact944, fact946, fact948, fact949, fact952, fact954, fact956, fact958, fact960, fact962, fact964, fact966, fact968, fact969, fact970, fact973, fact975, fact978, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact944) (dec_false fact946) (dec_false fact948) (dec_false fact949) (dec_false fact952) (dec_false fact954) (dec_false fact956) (dec_false fact958) (dec_true fact960) (dec_false fact962) (dec_false fact964) (dec_true fact966) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact973) (dec_true fact975) (dec_true fact978) (dec_false fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact982, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact983, fact984, fact985, fact986, fact943, fact945, fact947, fact987, fact951, fact953, fact955, fact957, fact959, fact961, fact963, fact965, fact967, fact988, fact989, fact972, fact974, fact977, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact943) (dec_false fact945) (dec_false fact947) (dec_false fact987) (dec_false fact951) (dec_false fact953) (dec_false fact955) (dec_false fact957) (dec_true fact959) (dec_false fact961) (dec_false fact963) (dec_true fact965) (dec_false fact967) (dec_false fact988) (dec_false fact989) (dec_true fact972) (dec_true fact974) (dec_true fact977) (dec_false fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact981, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact990, fact991, fact992, fact993, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_true fact1011) (dec_true fact1012) (dec_false fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1014, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1015, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1015) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_false fact1038)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1039, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1046, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1046) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1065, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact96, fact1016, fact1066, fact1067, fact994, fact1045, fact1047, fact104, fact950, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact1068, fact1069, fact971, fact126, fact976, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact96) (dec_false fact1016) (dec_false fact1066) (dec_false fact1067) (dec_true fact994) (dec_true fact1045) (dec_true fact1047) (dec_false fact104) (dec_false fact950) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_true fact113) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_false fact1068) (dec_false fact1069) (dec_true fact971) (dec_true fact126) (dec_true fact976) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact131, realises467⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared03.fact685, Shared03.fact680, Shared03.fact668, Shared03.fact666, Shared03.fact681, Shared03.fact689, Shared03.fact678, Shared03.fact658, Shared03.fact686, Shared03.fact660, Shared03.fact659, Shared03.fact679, Shared03.fact670, Shared03.fact657, Shared03.fact671, Shared03.fact669, Shared03.fact684, Shared03.fact690, Shared03.fact682, Shared03.fact663, Shared03.fact683, Shared03.fact687, Shared03.fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared03.fact685) (dec_true Shared03.fact680) (dec_true Shared03.fact668) (dec_true Shared03.fact666) (dec_true Shared03.fact681) (dec_true Shared03.fact689) (dec_true Shared03.fact678) (dec_false Shared03.fact658) (dec_false Shared03.fact686) (dec_false Shared03.fact660) (dec_false Shared03.fact659) (dec_false Shared03.fact679) (dec_false Shared03.fact670) (dec_false Shared03.fact657) (dec_false Shared03.fact671) (dec_true Shared03.fact669) (dec_false Shared03.fact684) (dec_true Shared03.fact690) (dec_false Shared03.fact682) (dec_true Shared03.fact663) (dec_true Shared03.fact683) (dec_true Shared03.fact687) (dec_false Shared03.fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared03.fact688, realises498⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1070, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact1070) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1094, realises676⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1095, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1095) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1119, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1120, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1120) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1144, realises706⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1146, fact1147, fact1148, fact1149, fact1154, fact1155, fact1156, fact1158, fact1160, fact1163, fact1164, fact1169, fact1171, fact1172, fact1173, fact1175, fact1176, fact1177, fact1178, fact1179, fact1182, fact1183, fact1185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1158) (dec_false fact1160) (dec_false fact1163) (dec_false fact1164) (dec_true fact1169) (dec_true fact1171) (dec_true fact1172) (dec_true fact1173) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1182) (dec_false fact1183) (dec_true fact1185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1186, realises867⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1210, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1211, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1211) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_true fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1235, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1236, fact1238, fact1240, fact1244, fact1237, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1239, fact1255, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1236) (dec_false fact1238) (dec_false fact1240) (dec_false fact1244) (dec_false fact1237) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1239) (dec_false fact1255) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1264, realises896⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1288, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1289, fact1291, fact1293, fact1297, fact1290, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1292, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1289) (dec_false fact1291) (dec_false fact1293) (dec_false fact1297) (dec_false fact1290) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1292) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_true fact1313) (dec_true fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1315, realises915⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_true fact1337) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1339, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨Shared00.fact1173, fact1340, fact1341, fact1342, Shared00.fact1153, Shared00.fact1178, Shared00.fact1170, Shared00.fact1121, Shared00.fact1163, Shared00.fact1122, Shared00.fact1133, Shared00.fact1147, fact331, Shared00.fact1159, Shared00.fact1142, Shared00.fact1136, fact336, fact1343, fact1344, Shared00.fact1149, Shared00.fact1157, Shared00.fact1167, Shared00.fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false Shared00.fact1173) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true Shared00.fact1153) (dec_true Shared00.fact1178) (dec_true Shared00.fact1170) (dec_false Shared00.fact1121) (dec_true Shared00.fact1163) (dec_false Shared00.fact1122) (dec_false Shared00.fact1133) (dec_true Shared00.fact1147) (dec_true fact331) (dec_true Shared00.fact1159) (dec_true Shared00.fact1142) (dec_false Shared00.fact1136) (dec_false fact336) (dec_false fact1343) (dec_false fact1344) (dec_false Shared00.fact1149) (dec_true Shared00.fact1157) (dec_true Shared00.fact1167) (dec_true Shared00.fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, Shared00.fact1176, realises947⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1368, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1369, fact1371, fact1373, fact1377, fact1370, fact1372, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1369) (dec_false fact1371) (dec_false fact1373) (dec_false fact1377) (dec_false fact1370) (dec_false fact1372) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1397, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1421, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1422, fact1423, fact1425, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1424, fact1441, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1422) (dec_false fact1423) (dec_false fact1425) (dec_false fact1429) (dec_true fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1424) (dec_false fact1441) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448) (dec_true fact1449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1450, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1451, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1451) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1476, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1477, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1477) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1501, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1502, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1502) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_true fact1523) (dec_true fact1524) (dec_true fact1525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1526, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1550, realises1063⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1551, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1551) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1577, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1578, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1578) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1602, realises1068⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1623, fact1624, fact1625, fact1626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1627, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1651, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1652, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1652) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1677, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact1145, fact1679, fact1681, fact1683, fact1153, fact1152, fact1151, fact1157, fact1159, fact1162, fact1161, fact1168, fact1170, fact1167, fact1166, fact1174, fact1165, fact1687, fact1680, fact1622, fact1181, fact1180, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact1145) (dec_false fact1679) (dec_false fact1681) (dec_false fact1683) (dec_true fact1153) (dec_true fact1152) (dec_true fact1151) (dec_false fact1157) (dec_false fact1159) (dec_false fact1162) (dec_false fact1161) (dec_true fact1168) (dec_true fact1170) (dec_true fact1167) (dec_true fact1166) (dec_true fact1174) (dec_true fact1165) (dec_false fact1687) (dec_false fact1680) (dec_true fact1622) (dec_true fact1181) (dec_true fact1180) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact1150, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact891, fact899, fact907, fact911, fact915, fact914, fact913, fact890, fact1688, fact902, fact1689, fact1691, fact909, fact1690, fact903, fact1693, fact1692, fact906, fact893, fact931, fact933, fact935, fact1694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact891) (dec_false fact899) (dec_false fact907) (dec_false fact911) (dec_true fact915) (dec_true fact914) (dec_true fact913) (dec_true fact890) (dec_true fact1688) (dec_true fact902) (dec_true fact1689) (dec_true fact1691) (dec_true fact909) (dec_true fact1690) (dec_true fact903) (dec_true fact1693) (dec_true fact1692) (dec_false fact906) (dec_true fact893) (dec_true fact931) (dec_true fact933) (dec_true fact935) (dec_true fact1694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact889, realises1115⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
