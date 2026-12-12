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
private noncomputable abbrev sp1 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp2 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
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
private noncomputable abbrev sp37 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp38 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp48 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp50 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp51 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp52 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp53 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp58 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp59 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp62 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Pseudocircle) × (ℚ)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp66 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact868 Shared00.fact787 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp32)) :=
  propLogic58 _ _ _ Shared00.fact793 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact776 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp32)) :=
  propLogic58 _ _ _ Shared00.fact796 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp32) :=
  propLogic59 _ _ _ Shared03.fact864 Shared00.fact770 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact797 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact784 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic58 _ _ _ Shared00.fact757 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact781 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact758 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact761 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact762 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact779 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact800 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp32)) :=
  propLogic58 _ _ _ Shared00.fact772 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : Countable (sp32) :=
  propLogic59 _ _ _ Shared03.fact846 Shared00.fact768 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp32)) :=
  propLogic58 _ _ _ Shared00.fact773 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp32)) :=
  propLogic58 _ _ _ Shared00.fact782 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp32)) :=
  propLogic58 _ _ _ Shared00.fact760 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp32) :=
  propLogic59 _ _ _ Shared03.fact871 Shared00.fact788 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp31) :=
  propLogic59 _ _ _ Shared03.fact868 Shared02.fact513 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(T1Space (sp31)) :=
  propLogic58 _ _ _ Shared02.fact515 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic58 _ _ _ Shared02.fact511 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(T2Space (sp31)) :=
  propLogic58 _ _ _ Shared02.fact516 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic58 _ _ _ Shared03.fact59 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic58 _ _ _ Shared03.fact109 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic58 _ _ _ Shared03.fact90 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic58 _ _ _ Shared03.fact4 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic58 _ _ _ Shared03.fact81 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic58 _ _ _ Shared03.fact9 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic58 _ _ _ Shared03.fact13 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(CompactSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic59 _ _ _ Shared03.fact852 Shared03.fact1056 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic56 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic58 _ _ _ Shared02.fact517 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(Finite (sp31)) :=
  propLogic58 _ _ _ Shared03.fact63 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : Countable (sp31) :=
  propLogic59 _ _ _ Shared03.fact846 Shared03.fact55 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp31)) :=
  propLogic58 _ _ _ Shared03.fact66 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp31)) :=
  propLogic58 _ _ _ Shared03.fact85 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(BaireSpace (sp31)) :=
  propLogic58 _ _ _ Shared02.fact504 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : T0Space (sp31) :=
  propLogic59 _ _ _ Shared03.fact871 Shared03.fact104 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact868 Shared02.fact423 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(T1Space (sp35)) :=
  propLogic13 _ _ _ Shared02.fact425 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact418 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(T2Space (sp35)) :=
  propLogic13 _ _ _ Shared02.fact426 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : TopologyByExample.DSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact864 Shared02.fact415 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact427 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact422 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic13 _ _ _ Shared02.fact407 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact420 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact408 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact410 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(CompactSpace (sp35)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : ¬(PrespectralSpace (sp35)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic18 _ _ _ Shared03.fact852 Shared02.fact411 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact428 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(Finite (sp35)) :=
  propLogic13 _ _ _ Shared02.fact416 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : Countable (sp35) :=
  propLogic18 _ _ _ Shared03.fact846 Shared02.fact414 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(FirstCountableTopology (sp35)) :=
  propLogic13 _ _ _ Shared02.fact417 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(SecondCountableTopology (sp35)) :=
  propLogic13 _ _ _ Shared02.fact421 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(BaireSpace (sp35)) :=
  propLogic13 _ _ _ Shared02.fact409 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : T0Space (sp35) :=
  propLogic18 _ _ _ Shared03.fact871 Shared02.fact424 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : TopologyByExample.TDSpace (sp58) :=
  propLogic18 _ _ _ Shared03.fact868 Shared03.fact797 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact73 : T1Space (sp58) :=
  propLogic18 _ _ _ Shared03.fact863 Shared03.fact101 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact788 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact75 : ¬(T2Space (sp58)) :=
  propLogic13 _ _ _ Shared03.fact803 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact76 : TopologyByExample.DSpace (sp58) :=
  propLogic18 _ _ _ Shared03.fact864 Shared03.fact784 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact88 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact89 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact79 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic13 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact80 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact8 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact7 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(CompactSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(PrespectralSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic18 _ _ _ Shared03.fact852 Shared02.fact6 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact807 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(Finite (sp58)) :=
  propLogic13 _ _ _ Shared03.fact62 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : Countable (sp58) :=
  propLogic18 _ _ _ Shared03.fact846 Shared03.fact53 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(FirstCountableTopology (sp58)) :=
  propLogic13 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(SecondCountableTopology (sp58)) :=
  propLogic13 _ _ _ Shared03.fact84 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(BaireSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact468 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : T0Space (sp58) :=
  propLogic18 _ _ _ Shared03.fact871 Shared03.fact102 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : TopologyByExample.TDSpace (sp65) :=
  propLogic46 _ _ Shared03.fact868 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact97 : TopologyByExample.TDSpace (sp34) :=
  propLogic82 _ _ _ Shared03.fact608 fact96 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact98 : ¬(T1Space (sp34)) :=
  propLogic12 _ _ _ Shared03.fact611 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic12 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact100 : ¬(T2Space (sp34)) :=
  propLogic12 _ _ _ Shared03.fact613 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact101 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic12 _ _ _ Shared03.fact589 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact102 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic12 _ _ _ Shared03.fact597 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic12 _ _ _ Shared03.fact606 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact104 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic84 _ _ Shared03.fact841 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact105 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic27 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact106 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic12 _ _ _ Shared03.fact591 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact107 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact843 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic27 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact842 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic27 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact862 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic27 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact113 : CompactSpace (sp65) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact114 : CompactSpace (sp34) :=
  propLogic82 _ _ _ Shared03.fact578 fact113 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact115 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact840 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact116 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic27 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact117 : ¬(PrespectralSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact854 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact118 : ¬(PrespectralSpace (sp34)) :=
  propLogic27 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic46 _ _ Shared03.fact852 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact120 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic82 _ _ _ Shared01.fact207 fact119 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact121 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact867 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic27 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic12 _ _ _ Shared03.fact621 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact124 : ¬(Finite (sp34)) :=
  propLogic12 _ _ _ Shared03.fact592 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact125 : ¬(Countable (sp34)) :=
  propLogic12 _ _ _ Shared03.fact587 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact126 : FirstCountableTopology (sp65) :=
  propLogic46 _ _ Shared03.fact866 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact127 : FirstCountableTopology (sp34) :=
  propLogic82 _ _ _ Shared03.fact594 fact126 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact128 : ¬(SecondCountableTopology (sp34)) :=
  propLogic12 _ _ _ Shared03.fact604 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact129 : ¬(BaireSpace (sp65)) :=
  propLogic84 _ _ Shared03.fact850 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact130 : ¬(BaireSpace (sp34)) :=
  propLogic27 _ _ _ fact129 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact131 : T0Space (sp65) :=
  propLogic46 _ _ Shared03.fact871 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact132 : T0Space (sp34) :=
  propLogic82 _ _ _ Shared03.fact596 fact131 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact133 : TopologyByExample.TDSpace (sp67) :=
  propLogic40 _ _ _ Shared03.fact868 Shared02.fact267 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact134 : T1Space (sp67) :=
  propLogic40 _ _ _ Shared03.fact863 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact135 : T2Space (sp67) :=
  propLogic40 _ _ _ Shared03.fact849 Shared03.fact438 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact136 : TopologyByExample.KCSpace (sp67) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp67)))
private theorem fact137 : TopologyByExample.DSpace (sp67) :=
  propLogic40 _ _ _ Shared03.fact864 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact138 : TopologyByExample.SoberSpace (sp67) :=
  propLogic40 _ _ _ Shared03.fact861 Shared02.fact265 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact139 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp67)))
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
private theorem fact142 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h283 : Nonempty ℚ := condition140
  have _h287 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic30 _ _ _ Shared03.fact841 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact143 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h290 : Nonempty ℚ := condition140
  have _h291 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic127 _ _ _ _ _ Shared03.fact869 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact144 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h294 : Nonempty ℚ := condition140
  have _h295 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic30 _ _ _ Shared03.fact843 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h298 : Nonempty ℚ := condition140
  have _h299 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic30 _ _ _ Shared03.fact842 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h302 : Nonempty ℚ := condition140
  have _h303 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic30 _ _ _ Shared03.fact862 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact147 : ¬(CompactSpace (sp67)) :=
  have _h306 : Nonempty ℚ := condition140
  have _h307 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact879 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact148 : ¬(LocallyCompactSpace (sp67)) :=
  have _h310 : Nonempty ℚ := condition140
  have _h311 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic129 _ _ _ Shared03.fact840 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact149 : ¬(PrespectralSpace (sp67)) :=
  have _h314 : Nonempty ℚ := condition140
  have _h315 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic30 _ _ _ Shared03.fact854 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact150 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp67)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h320 : Nonempty ℚ := condition140
  have _h321 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact898 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact152 : ZeroDimensionalSpace (sp67) :=
  propLogic40 _ _ _ Shared03.fact873 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact153 : ¬(Finite (sp67)) :=
  have _h326 : Nonempty ℚ := condition140
  have _h327 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact878 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact154 : ¬(Countable (sp67)) :=
  have _h330 : Nonempty ℚ := condition140
  have _h331 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact447 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact155 : FirstCountableTopology (sp67) :=
  propLogic40 _ _ _ Shared03.fact866 Shared03.fact422 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact156 : ¬(SecondCountableTopology (sp67)) :=
  have _h336 : Nonempty ℚ := condition140
  propLogic14 _ _ Shared03.fact448 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact157 : ¬(BaireSpace (sp67)) :=
  have _h339 : Nonempty ℚ := condition140
  have _h340 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic130 _ _ _ _ _ _ _ Shared03.fact850 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact158 : T0Space (sp67) :=
  propLogic40 _ _ _ Shared03.fact871 Shared03.fact459 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact159 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact857 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp42)))
private theorem fact160 : ¬(T1Space (sp38)) :=
  propLogic58 _ _ _ Shared00.fact860 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp42)))
private theorem fact161 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact850 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact162 : ¬(T2Space (sp38)) :=
  propLogic58 _ _ _ Shared00.fact861 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp42)))
private theorem fact163 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact846 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact164 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact862 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp42)))
private theorem fact165 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact855 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp42)))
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
private theorem fact168 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h361 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h363 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact486 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic58 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp42)))
private theorem fact170 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h368 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic71 _ _ _ _ _ Shared03.fact516 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic58 _ _ _ fact170 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp42)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h374 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact490 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic58 _ _ _ fact172 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h380 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact489 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic58 _ _ _ fact174 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact176 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact177 : ¬(CompactSpace (sp42)) :=
  have _h388 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic21 _ _ _ Shared03.fact1162 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(CompactSpace (sp38)) :=
  propLogic58 _ _ _ fact177 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact179 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact180 : ¬(PrespectralSpace (sp42)) :=
  have _h396 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h397 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic21 _ _ _ Shared03.fact1147 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(PrespectralSpace (sp38)) :=
  propLogic58 _ _ _ fact180 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp42)))
private theorem fact182 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact840 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp42)))
private theorem fact183 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h404 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h405 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact514 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic58 _ _ _ fact183 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp42)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h410 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact484 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic58 _ _ _ fact185 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp42)))
private theorem fact187 : ¬(Finite (sp42)) :=
  have _h416 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact506 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact188 : ¬(Finite (sp38)) :=
  propLogic58 _ _ _ fact187 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp42)))
private theorem fact189 : ¬(Countable (sp42)) :=
  have _h422 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic13 _ _ _ Shared03.fact503 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact190 : ¬(Countable (sp38)) :=
  propLogic58 _ _ _ fact189 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact191 : FirstCountableTopology (sp38) :=
  propLogic59 _ _ _ Shared03.fact866 Shared00.fact849 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact192 : SecondCountableTopology (sp42) :=
  propLogic28 _ _ _ Shared03.fact415 Shared03.fact508 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact193 : SecondCountableTopology (sp38) :=
  propLogic59 _ _ _ Shared03.fact870 fact192 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact194 : ¬(BaireSpace (sp38)) :=
  propLogic58 _ _ _ Shared00.fact839 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp42)))
private theorem fact195 : T0Space (sp38) :=
  propLogic59 _ _ _ Shared03.fact871 Shared00.fact858 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp42)))
private theorem fact196 : TopologyByExample.TDSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact868 Shared00.fact516 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact197 : ¬(T1Space (sp24)) :=
  propLogic13 _ _ _ Shared00.fact521 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact198 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact500 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact199 : ¬(T2Space (sp24)) :=
  propLogic13 _ _ _ Shared00.fact522 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact200 : TopologyByExample.DSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact864 Shared00.fact489 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact201 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact524 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact202 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact512 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact203 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic13 _ _ _ Shared00.fact466 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact204 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact506 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact205 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact470 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact206 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact479 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact207 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact208 : ¬(CompactSpace (sp24)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact209 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact210 : ¬(PrespectralSpace (sp24)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact211 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact482 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact503 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact525 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact214 : ¬(Finite (sp24)) :=
  propLogic13 _ _ _ Shared00.fact492 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact215 : ¬(Countable (sp24)) :=
  propLogic13 _ _ _ Shared00.fact485 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact216 : FirstCountableTopology (sp24) :=
  propLogic18 _ _ _ Shared03.fact866 Shared00.fact498 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact217 : SecondCountableTopology (sp24) :=
  propLogic18 _ _ _ Shared03.fact870 Shared00.fact508 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact218 : ¬(BaireSpace (sp24)) :=
  propLogic13 _ _ _ Shared00.fact477 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact219 : T0Space (sp24) :=
  propLogic18 _ _ _ Shared03.fact871 Shared00.fact520 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact220 : TopologyByExample.TDSpace (sp48) :=
  propLogic59 _ _ _ Shared03.fact868 Shared00.fact515 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : T1Space (sp48) :=
  propLogic59 _ _ _ Shared03.fact863 Shared00.fact648 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact646 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(T2Space (sp48)) :=
  propLogic58 _ _ _ Shared00.fact650 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : TopologyByExample.DSpace (sp48) :=
  propLogic59 _ _ _ Shared03.fact864 Shared00.fact488 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact523 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact511 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic58 _ _ _ Shared00.fact465 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact505 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact469 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact478 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(CompactSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(PrespectralSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact481 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact502 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact651 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(Finite (sp48)) :=
  propLogic58 _ _ _ Shared00.fact491 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(Countable (sp48)) :=
  propLogic58 _ _ _ Shared00.fact484 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : FirstCountableTopology (sp48) :=
  propLogic59 _ _ _ Shared03.fact866 Shared00.fact497 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : SecondCountableTopology (sp48) :=
  propLogic59 _ _ _ Shared03.fact870 Shared00.fact507 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(BaireSpace (sp48)) :=
  propLogic58 _ _ _ Shared00.fact476 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : T0Space (sp48) :=
  propLogic59 _ _ _ Shared03.fact871 Shared00.fact519 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ fact159 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty (sp38) := by
  have h536 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h536
  have h535 : Nonempty (sp38) := inferInstance
  exact h535
private theorem fact246 : ¬(T1Space (sp14)) :=
  have _h537 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h540 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact248 : ¬(T2Space (sp14)) :=
  have _h543 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact249 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic15 _ _ fact163 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact250 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic15 _ _ fact164 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic15 _ _ fact165 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact169 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic15 _ _ fact171 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic15 _ _ fact173 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic15 _ _ fact175 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic15 _ _ fact176 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact257 : CompactSpace (sp14) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact258 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic15 _ _ fact179 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact259 : ¬(PrespectralSpace (sp14)) :=
  propLogic15 _ _ fact181 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic15 _ _ fact182 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic15 _ _ fact184 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h572 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact263 : ¬(Finite (sp14)) :=
  propLogic15 _ _ fact188 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact264 : ¬(Countable (sp14)) :=
  propLogic15 _ _ fact190 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact265 : FirstCountableTopology (sp14) :=
  propLogic19 _ _ fact191 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact266 : SecondCountableTopology (sp14) :=
  propLogic19 _ _ fact193 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact267 : ¬(BaireSpace (sp14)) :=
  propLogic15 _ _ fact194 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact268 : T0Space (sp14) :=
  propLogic19 _ _ fact195 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1170 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact270 : ¬(T1Space (sp50)) :=
  propLogic13 _ _ _ Shared03.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic13 _ _ _ Shared03.fact745 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact272 : ¬(T2Space (sp50)) :=
  propLogic13 _ _ _ Shared03.fact757 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact273 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact412 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact274 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact454 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact275 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact455 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact276 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1145 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact277 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic18 _ _ _ Shared03.fact427 Shared02.fact1104 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1148 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact279 : TopologyByExample.CSpace (sp50) :=
  propLogic18 _ _ _ Shared03.fact1155 Shared03.fact430 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact280 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic18 _ _ _ Shared03.fact1157 Shared03.fact35 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact281 : ¬(CompactSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1162 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact282 : LocallyCompactSpace (sp50) :=
  propLogic18 _ _ _ Shared03.fact1156 Shared03.fact34 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact283 : ¬(PrespectralSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1147 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic13 _ _ _ Shared03.fact16 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic13 _ _ _ Shared03.fact76 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic13 _ _ _ Shared03.fact762 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact287 : ¬(Finite (sp50)) :=
  propLogic13 _ _ _ Shared01.fact502 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact288 : ¬(Countable (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1144 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact289 : FirstCountableTopology (sp50) :=
  propLogic18 _ _ _ Shared03.fact416 Shared03.fact419 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact290 : SecondCountableTopology (sp50) :=
  propLogic18 _ _ _ Shared03.fact415 Shared03.fact1137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact291 : ¬(BaireSpace (sp50)) :=
  propLogic21 _ _ _ Shared03.fact1150 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact292 : T0Space (sp50) :=
  propLogic18 _ _ _ Shared03.fact453 Shared03.fact98 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact293 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic15 _ _ Shared00.fact857 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition294 : Nonempty (sp42) := by
  have h638 : Nonempty TopologyByExample.RealScottSpace := condition166
  let : Nonempty TopologyByExample.RealScottSpace := h638
  have h639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h639
  have h637 : Nonempty (sp42) := inferInstance
  exact h637
private theorem fact295 : ¬(T1Space (sp20)) :=
  have _h640 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h643 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact297 : ¬(T2Space (sp20)) :=
  have _h646 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact298 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic15 _ _ Shared00.fact846 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact299 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic15 _ _ Shared00.fact862 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic15 _ _ Shared00.fact855 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact168 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact302 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic15 _ _ fact170 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic15 _ _ fact172 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic15 _ _ fact174 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact305 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic19 _ _ Shared00.fact844 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact306 : CompactSpace (sp20) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact307 : LocallyCompactSpace (sp20) :=
  propLogic19 _ _ Shared00.fact851 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact308 : ¬(PrespectralSpace (sp20)) :=
  propLogic15 _ _ fact180 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact309 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic15 _ _ Shared00.fact840 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic15 _ _ fact183 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h675 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact312 : ¬(Finite (sp20)) :=
  propLogic15 _ _ fact187 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact313 : ¬(Countable (sp20)) :=
  propLogic15 _ _ fact189 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact314 : FirstCountableTopology (sp20) :=
  propLogic19 _ _ Shared00.fact849 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact315 : SecondCountableTopology (sp20) :=
  propLogic19 _ _ fact192 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact316 : ¬(BaireSpace (sp20)) :=
  propLogic15 _ _ Shared00.fact839 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact317 : T0Space (sp20) :=
  propLogic19 _ _ Shared00.fact858 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact318 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic15 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty (sp50) := by
  have h693 : Nonempty TopologyByExample.RealScottSpace := condition166
  let : Nonempty TopologyByExample.RealScottSpace := h693
  have h692 : Nonempty (sp50) := inferInstance
  exact h692
private theorem fact320 : ¬(T1Space (sp26)) :=
  have _h694 : Nonempty (sp50) := condition319
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h697 : Nonempty (sp50) := condition319
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact322 : ¬(T2Space (sp26)) :=
  have _h700 : Nonempty (sp50) := condition319
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact323 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic15 _ _ fact273 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic15 _ _ fact274 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic15 _ _ fact275 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ fact276 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact327 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic19 _ _ fact277 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic15 _ _ fact278 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact329 : TopologyByExample.CSpace (sp26) :=
  propLogic19 _ _ fact279 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact330 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic19 _ _ fact280 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact331 : CompactSpace (sp26) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact332 : LocallyCompactSpace (sp26) :=
  propLogic19 _ _ fact282 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact333 : ¬(PrespectralSpace (sp26)) :=
  propLogic15 _ _ fact283 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic15 _ _ fact284 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact335 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic15 _ _ fact285 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h729 : Nonempty (sp50) := condition319
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact337 : ¬(Finite (sp26)) :=
  propLogic15 _ _ fact287 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact338 : ¬(Countable (sp26)) :=
  propLogic15 _ _ fact288 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact339 : FirstCountableTopology (sp26) :=
  propLogic19 _ _ fact289 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact340 : SecondCountableTopology (sp26) :=
  propLogic19 _ _ fact290 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact341 : ¬(BaireSpace (sp26)) :=
  propLogic15 _ _ fact291 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact342 : T0Space (sp26) :=
  propLogic19 _ _ fact292 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact343 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1240 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact344 : ¬(T1Space (sp1)) :=
  propLogic21 _ _ _ Shared03.fact276 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact345 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact346 : ¬(T2Space (sp1)) :=
  propLogic21 _ _ _ Shared03.fact277 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact347 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact58 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact273 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact349 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact350 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact351 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic18 _ _ _ Shared03.fact271 Shared03.fact1235 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1205 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact353 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1206 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact354 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic18 _ _ _ Shared03.fact46 Shared03.fact1221 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact355 : CompactSpace (sp1) :=
  propLogic18 _ _ _ Shared03.fact29 Shared03.fact1212 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact356 : LocallyCompactSpace (sp1) :=
  propLogic18 _ _ _ Shared03.fact45 Shared03.fact1228 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact357 : PrespectralSpace (sp1) :=
  propLogic18 _ _ _ Shared03.fact267 Shared03.fact1216 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact358 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1208 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact359 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1230 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact360 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact279 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact361 : ¬(Finite (sp1)) :=
  propLogic21 _ _ _ Shared03.fact268 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact362 : ¬(Countable (sp1)) :=
  propLogic13 _ _ _ Shared03.fact1223 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact363 : FirstCountableTopology (sp1) :=
  propLogic18 _ _ _ Shared03.fact269 Shared03.fact1226 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact364 : SecondCountableTopology (sp1) :=
  propLogic18 _ _ _ Shared03.fact272 Shared03.fact1237 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact365 : ¬(BaireSpace (sp1)) :=
  propLogic21 _ _ _ Shared03.fact264 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact366 : T0Space (sp1) :=
  propLogic18 _ _ _ Shared03.fact103 Shared03.fact1242 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))
private theorem fact367 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact1170 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact368 : ¬(T1Space (sp60)) :=
  propLogic13 _ _ _ Shared01.fact850 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact369 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic13 _ _ _ Shared01.fact845 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact370 : ¬(T2Space (sp60)) :=
  propLogic13 _ _ _ Shared01.fact851 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact371 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact412 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact372 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact454 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact373 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact455 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact374 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic21 _ _ _ Shared03.fact841 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact869 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact843 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact377 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact842 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact378 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact379 : ¬(CompactSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact380 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact381 : ¬(PrespectralSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact382 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic18 _ _ _ Shared03.fact852 Shared02.fact1074 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact383 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact384 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic13 _ _ _ Shared01.fact852 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact385 : ¬(Finite (sp60)) :=
  propLogic21 _ _ _ Shared03.fact865 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact386 : ¬(Countable (sp60)) :=
  propLogic13 _ _ _ Shared03.fact1144 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact387 : FirstCountableTopology (sp60) :=
  propLogic18 _ _ _ Shared03.fact866 Shared03.fact416 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact388 : SecondCountableTopology (sp60) :=
  propLogic18 _ _ _ Shared03.fact870 Shared03.fact415 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact389 : ¬(BaireSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact850 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact390 : T0Space (sp60) :=
  propLogic18 _ _ _ Shared03.fact871 Shared03.fact453 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact391 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic15 _ _ fact367 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition392 : Nonempty (sp60) := by
  have h843 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h843
  have h842 : Nonempty (sp60) := inferInstance
  exact h842
private theorem fact393 : ¬(T1Space (sp46)) :=
  have _h844 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact394 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h847 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact395 : ¬(T2Space (sp46)) :=
  have _h850 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact396 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic15 _ _ fact371 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic15 _ _ fact372 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic15 _ _ fact373 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact399 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic15 _ _ fact374 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic15 _ _ fact375 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact401 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic15 _ _ fact376 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact402 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic15 _ _ fact377 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact403 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic15 _ _ fact378 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact404 : CompactSpace (sp46) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact405 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic15 _ _ fact380 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact406 : ¬(PrespectralSpace (sp46)) :=
  propLogic15 _ _ fact381 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact407 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic19 _ _ fact382 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact408 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic15 _ _ fact383 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h879 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact410 : ¬(Finite (sp46)) :=
  propLogic15 _ _ fact385 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact411 : ¬(Countable (sp46)) :=
  propLogic15 _ _ fact386 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact412 : FirstCountableTopology (sp46) :=
  propLogic19 _ _ fact387 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact413 : SecondCountableTopology (sp46) :=
  propLogic19 _ _ fact388 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact414 : ¬(BaireSpace (sp46)) :=
  propLogic15 _ _ fact389 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact415 : T0Space (sp46) :=
  propLogic19 _ _ fact390 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact416 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact1170 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact417 : ¬(T1Space (sp52)) :=
  have _h896 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h899 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact419 : ¬(T2Space (sp52)) :=
  have _h902 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact420 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact412 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact421 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact454 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact422 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact455 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact423 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic84 _ _ Shared03.fact1145 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact424 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic46 _ _ Shared03.fact427 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact425 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact1148 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact426 : TopologyByExample.CSpace (sp52) :=
  propLogic46 _ _ Shared03.fact1155 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact427 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic46 _ _ Shared03.fact1157 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact428 : CompactSpace (sp52) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact429 : LocallyCompactSpace (sp52) :=
  propLogic46 _ _ Shared03.fact1156 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact430 : ¬(PrespectralSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact1147 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact431 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic46 _ _ Shared02.fact1074 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact432 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact1168 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact433 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h931 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact434 : ¬(Finite (sp52)) :=
  propLogic84 _ _ Shared03.fact1163 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact435 : ¬(Countable (sp52)) :=
  propLogic84 _ _ Shared03.fact1144 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact436 : FirstCountableTopology (sp52) :=
  propLogic46 _ _ Shared03.fact416 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact437 : SecondCountableTopology (sp52) :=
  propLogic46 _ _ Shared03.fact415 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact438 : ¬(BaireSpace (sp52)) :=
  propLogic84 _ _ Shared03.fact1150 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact439 : T0Space (sp52) :=
  propLogic46 _ _ Shared03.fact453 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact440 : T1Space (ℕ → ℚ) :=
  propLogic46 _ _ Shared03.fact863 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact441 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact442 : T2Space (ℕ → ℚ) :=
  propLogic46 _ _ Shared03.fact849 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact443 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact444 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact445 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact443 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact446 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact447 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact448 : ¬(Subsingleton ℚ) :=
  have _h964 : Nonempty ℚ := condition140
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact449 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic5 _ _ _ Shared03.fact846 fact448 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact450 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic11 _ _ _ Shared03.fact849 fact449 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact451 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic48 _ _ _ fact450 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact452 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact453 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic11 _ _ _ fact441 fact452 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact454 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared03.fact853 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact455 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact454 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact456 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact457 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact456 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact458 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact446 fact455 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact459 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic84 _ _ Shared03.fact853 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact460 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact461 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact463 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic46 _ _ Shared03.fact873 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact464 : ¬(Finite (ℕ → ℚ)) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact465 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared03.fact853 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact466 : ¬(Countable (ℕ → ℚ)) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact467 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic46 _ _ Shared03.fact866 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact468 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic46 _ _ Shared03.fact870 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact469 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic51 _ _ _ _ Shared03.fact846 Shared03.fact863 fact447 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact470 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic23 _ _ fact469 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition471 : Nonempty (ℕ → ℚ) := by
  have h1007 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1007
private theorem fact472 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1008 : Nonempty (ℕ → ℚ) := condition471
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact473 : T0Space (ℕ → ℚ) :=
  propLogic46 _ _ Shared03.fact871 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact474 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1031 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact475 : ¬(T1Space (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1034 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact476 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1025 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact477 : ¬(T2Space (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1036 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact478 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1021 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact479 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1037 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact480 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1030 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact481 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic56 _ _ _ Shared03.fact841 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact482 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact869 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact483 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact843 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact484 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact842 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact485 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact486 : ¬(CompactSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact487 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact488 : ¬(PrespectralSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact489 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1016 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact490 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact491 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic58 _ _ _ Shared01.fact1040 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact492 : ¬(Finite (sp16)) :=
  propLogic56 _ _ _ Shared03.fact865 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact493 : Countable (sp16) :=
  propLogic59 _ _ _ Shared03.fact846 Shared01.fact1020 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact494 : FirstCountableTopology (sp16) :=
  propLogic59 _ _ _ Shared03.fact866 Shared01.fact1022 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact495 : SecondCountableTopology (sp16) :=
  propLogic59 _ _ _ Shared03.fact870 Shared01.fact1029 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact496 : ¬(BaireSpace (sp16)) :=
  propLogic56 _ _ _ Shared03.fact850 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact497 : T0Space (sp16) :=
  propLogic59 _ _ _ Shared03.fact871 Shared01.fact1032 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact498 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact661 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(T1Space (sp25)) :=
  propLogic13 _ _ _ Shared02.fact665 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact654 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(T2Space (sp25)) :=
  propLogic13 _ _ _ Shared02.fact667 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : TopologyByExample.DSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact437 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact503 : TopologyByExample.DSpace (sp25) :=
  propLogic18 _ _ _ fact502 Shared02.fact643 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact668 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact660 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic13 _ _ _ Shared02.fact614 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact658 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact621 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact627 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition510 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1086 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1086
private theorem fact511 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1087 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1088 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact862 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact512 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic21 _ _ _ fact511 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(CompactSpace (sp61)) :=
  have _h1093 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1094 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact853 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact514 : ¬(CompactSpace (sp25)) :=
  propLogic21 _ _ _ fact513 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1099 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1100 : Nonempty ℚ := condition140
  propLogic62 _ _ _ Shared03.fact840 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact516 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic21 _ _ _ fact515 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(PrespectralSpace (sp61)) :=
  have _h1105 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1106 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact854 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact518 : ¬(PrespectralSpace (sp25)) :=
  propLogic21 _ _ _ fact517 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1111 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1112 : Nonempty ℚ := condition140
  propLogic74 _ _ _ _ _ Shared03.fact16 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact520 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic21 _ _ _ fact519 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1117 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1118 : Nonempty ℚ := condition140
  propLogic12 _ _ _ Shared03.fact76 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact522 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic21 _ _ _ fact521 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact671 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(Finite (sp25)) :=
  propLogic13 _ _ _ Shared02.fact647 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : Countable (sp61) :=
  propLogic17 _ _ _ Shared03.fact50 Shared03.fact846 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact526 : Countable (sp25) :=
  propLogic18 _ _ _ fact525 Shared02.fact641 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : FirstCountableTopology (sp61) :=
  propLogic17 _ _ _ Shared03.fact419 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact528 : FirstCountableTopology (sp25) :=
  propLogic18 _ _ _ fact527 Shared02.fact652 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : SecondCountableTopology (sp61) :=
  propLogic17 _ _ _ Shared03.fact1137 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact530 : SecondCountableTopology (sp25) :=
  propLogic18 _ _ _ fact529 Shared02.fact659 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(BaireSpace (sp25)) :=
  propLogic13 _ _ _ Shared02.fact626 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : T0Space (sp61) :=
  propLogic17 _ _ _ Shared03.fact98 Shared03.fact871 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact533 : T0Space (sp25) :=
  propLogic18 _ _ _ fact532 Shared02.fact663 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : TopologyByExample.TDSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact868 Shared03.fact642 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact535 : ¬(T1Space (sp43)) :=
  propLogic58 _ _ _ Shared03.fact645 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact536 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact636 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact537 : ¬(T2Space (sp43)) :=
  propLogic58 _ _ _ Shared03.fact647 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact538 : TopologyByExample.DSpace (sp43) :=
  propLogic59 _ _ _ Shared03.fact864 Shared03.fact632 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact539 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact540 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact641 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact541 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic58 _ _ _ Shared03.fact623 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact542 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact639 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact543 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact624 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact626 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : ¬(CompactSpace (sp43)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : ¬(PrespectralSpace (sp43)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact627 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact550 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact638 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact651 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact552 : ¬(Finite (sp43)) :=
  propLogic58 _ _ _ Shared03.fact633 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact553 : Countable (sp43) :=
  propLogic59 _ _ _ Shared03.fact846 Shared03.fact631 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact554 : FirstCountableTopology (sp43) :=
  propLogic59 _ _ _ Shared03.fact866 Shared03.fact634 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact555 : SecondCountableTopology (sp43) :=
  propLogic59 _ _ _ Shared03.fact870 Shared03.fact640 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact556 : ¬(BaireSpace (sp43)) :=
  propLogic58 _ _ _ Shared03.fact625 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact557 : T0Space (sp43) :=
  propLogic59 _ _ _ Shared03.fact871 Shared03.fact643 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact558 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : ¬(T1Space (sp41)) :=
  propLogic58 _ _ _ Shared01.fact787 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact560 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic58 _ _ _ Shared01.fact778 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(T2Space (sp41)) :=
  propLogic58 _ _ _ Shared01.fact789 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : TopologyByExample.DSpace (sp41) :=
  propLogic59 _ _ _ Shared03.fact864 Shared01.fact774 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic59 _ _ _ Shared03.fact872 Shared01.fact790 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : TopologyByExample.SoberSpace (sp41) :=
  propLogic59 _ _ _ Shared03.fact861 Shared01.fact783 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic58 _ _ _ Shared01.fact765 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact869 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact843 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact842 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(CompactSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(PrespectralSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact19 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact77 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic58 _ _ _ Shared01.fact793 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(Finite (sp41)) :=
  propLogic58 _ _ _ Shared01.fact775 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : Countable (sp41) :=
  propLogic59 _ _ _ Shared03.fact846 Shared03.fact52 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : FirstCountableTopology (sp41) :=
  propLogic59 _ _ _ Shared03.fact866 Shared01.fact776 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : SecondCountableTopology (sp41) :=
  propLogic59 _ _ _ Shared03.fact870 Shared01.fact782 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(BaireSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact850 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : T0Space (sp41) :=
  propLogic59 _ _ _ Shared03.fact871 Shared03.fact100 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : TopologyByExample.TDSpace (sp61) :=
  propLogic17 _ _ _ Shared01.fact514 Shared03.fact868 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact583 : ¬(T1Space (sp61)) :=
  have _h1242 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1243 : Nonempty ℚ := condition140
  propLogic12 _ _ _ Shared03.fact755 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1246 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1247 : Nonempty ℚ := condition140
  propLogic61 _ _ _ Shared03.fact745 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact585 : ¬(T2Space (sp61)) :=
  have _h1250 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1251 : Nonempty ℚ := condition140
  propLogic12 _ _ _ Shared03.fact757 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact586 : TopologyByExample.SoberSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact748 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact587 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic3 _ _ fact586 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact588 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1258 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1259 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact841 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact589 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1262 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1263 : Nonempty ℚ := condition140
  propLogic54 _ _ _ _ _ Shared03.fact869 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact590 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1266 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1267 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact591 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1270 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1271 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact842 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact592 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1274 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1275 : Nonempty ℚ := condition140
  propLogic12 _ _ _ Shared03.fact762 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact593 : ¬(Finite (sp61)) :=
  have _h1278 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1279 : Nonempty ℚ := condition140
  propLogic12 _ _ _ Shared01.fact502 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact594 : ¬(BaireSpace (sp61)) :=
  have _h1282 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  have _h1283 : Nonempty ℚ := condition140
  propLogic63 _ _ _ _ _ _ _ Shared03.fact850 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact595 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic15 _ _ fact474 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition596 : Nonempty (sp16) := by
  have h1289 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1289
  have h1288 : Nonempty (sp16) := inferInstance
  exact h1288
private theorem fact597 : ¬(T1Space (sp4)) :=
  have _h1290 : Nonempty (sp16) := condition596
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1293 : Nonempty (sp16) := condition596
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact599 : ¬(T2Space (sp4)) :=
  have _h1296 : Nonempty (sp16) := condition596
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact600 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic15 _ _ fact478 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact601 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic15 _ _ fact479 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic15 _ _ fact480 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact603 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact481 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact604 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic15 _ _ fact482 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic15 _ _ fact483 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic15 _ _ fact484 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact607 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic15 _ _ fact485 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact608 : CompactSpace (sp4) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact609 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic15 _ _ fact487 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact610 : ¬(PrespectralSpace (sp4)) :=
  propLogic15 _ _ fact488 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic15 _ _ fact489 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic15 _ _ fact490 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1325 : Nonempty (sp16) := condition596
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact614 : ¬(Finite (sp4)) :=
  propLogic15 _ _ fact492 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact615 : Countable (sp4) :=
  propLogic19 _ _ fact493 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact616 : FirstCountableTopology (sp4) :=
  propLogic19 _ _ fact494 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact617 : SecondCountableTopology (sp4) :=
  propLogic19 _ _ fact495 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact618 : ¬(BaireSpace (sp4)) :=
  propLogic15 _ _ fact496 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact619 : T0Space (sp4) :=
  propLogic19 _ _ fact497 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact620 : TopologyByExample.TDSpace (sp47) :=
  propLogic19 _ _ fact582 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact621 : TopologyByExample.TDSpace (sp21) :=
  propLogic82 _ _ _ Shared03.fact275 fact620 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact622 : ¬(T1Space (sp21)) :=
  propLogic12 _ _ _ Shared03.fact276 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact623 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact624 : ¬(T2Space (sp21)) :=
  propLogic12 _ _ _ Shared03.fact277 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact625 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact58 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact626 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact273 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact627 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact628 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic15 _ _ fact588 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact629 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic27 _ _ _ fact628 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact630 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic15 _ _ fact589 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact631 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic27 _ _ _ fact630 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact632 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic15 _ _ fact590 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact633 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic27 _ _ _ fact632 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact634 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic15 _ _ fact591 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact635 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic27 _ _ _ fact634 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact636 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic15 _ _ fact511 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact637 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic27 _ _ _ fact636 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact638 : CompactSpace (sp47) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact639 : CompactSpace (sp21) :=
  propLogic82 _ _ _ Shared03.fact29 fact638 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact640 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic15 _ _ fact515 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact641 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic27 _ _ _ fact640 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact642 : ¬(PrespectralSpace (sp47)) :=
  propLogic15 _ _ fact517 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact643 : ¬(PrespectralSpace (sp21)) :=
  propLogic27 _ _ _ fact642 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact644 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic15 _ _ fact519 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact645 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic27 _ _ _ fact644 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic15 _ _ fact521 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact647 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic27 _ _ _ fact646 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact648 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact649 : ¬(Finite (sp21)) :=
  propLogic12 _ _ _ Shared03.fact268 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact650 : Countable (sp47) :=
  propLogic19 _ _ fact525 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact651 : Countable (sp21) :=
  propLogic82 _ _ _ Shared03.fact54 fact650 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact652 : FirstCountableTopology (sp47) :=
  propLogic19 _ _ fact527 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact653 : FirstCountableTopology (sp21) :=
  propLogic82 _ _ _ Shared03.fact269 fact652 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact654 : SecondCountableTopology (sp47) :=
  propLogic19 _ _ fact529 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact655 : SecondCountableTopology (sp21) :=
  propLogic82 _ _ _ Shared03.fact272 fact654 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact656 : ¬(BaireSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact264 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact657 : T0Space (sp47) :=
  propLogic19 _ _ fact532 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact658 : T0Space (sp21) :=
  propLogic82 _ _ _ Shared03.fact103 fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact659 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic15 _ _ fact498 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition660 : Nonempty (sp61) := by
  have h1422 : Nonempty TopologyByExample.PosetTwoZeros := condition510
  let : Nonempty TopologyByExample.PosetTwoZeros := h1422
  have h1423 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1423
  have h1421 : Nonempty (sp61) := inferInstance
  exact h1421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition661 : Nonempty (sp25) := by
  have h1424 : Nonempty (sp61) := condition660
  let : Nonempty (sp61) := h1424
  have h1420 : Nonempty (sp25) := inferInstance
  exact h1420
private theorem fact662 : ¬(T1Space (sp7)) :=
  have _h1425 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact663 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1428 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact664 : ¬(T2Space (sp7)) :=
  have _h1431 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact665 : TopologyByExample.DSpace (sp7) :=
  propLogic19 _ _ fact503 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact666 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic15 _ _ fact504 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact667 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic15 _ _ fact505 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact668 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic15 _ _ fact506 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact669 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic15 _ _ fact507 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact670 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic15 _ _ fact508 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact671 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic15 _ _ fact509 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact672 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic15 _ _ fact512 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact673 : CompactSpace (sp7) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact674 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic15 _ _ fact516 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact675 : ¬(PrespectralSpace (sp7)) :=
  propLogic15 _ _ fact518 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact676 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic15 _ _ fact520 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact677 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic15 _ _ fact522 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact678 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1460 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact679 : ¬(Finite (sp7)) :=
  propLogic15 _ _ fact524 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact680 : Countable (sp7) :=
  propLogic19 _ _ fact526 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact681 : FirstCountableTopology (sp7) :=
  propLogic19 _ _ fact528 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact682 : SecondCountableTopology (sp7) :=
  propLogic19 _ _ fact530 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact683 : ¬(BaireSpace (sp7)) :=
  propLogic15 _ _ fact531 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact684 : T0Space (sp7) :=
  propLogic19 _ _ fact533 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact685 : TopologyByExample.TDSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact318 fact620 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact686 : ¬(T1Space (sp47)) :=
  have _h1478 : Nonempty (sp61) := condition660
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact687 : ¬(T1Space (sp29)) :=
  propLogic27 _ _ _ fact686 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact688 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact635 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact689 : ¬(T2Space (sp29)) :=
  propLogic12 _ _ _ Shared03.fact646 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact690 : TopologyByExample.DSpace (sp47) :=
  propLogic19 _ _ fact502 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact691 : TopologyByExample.DSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact286 fact690 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact692 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact287 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact693 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact288 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact694 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic12 _ _ _ Shared03.fact283 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact695 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact319 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact696 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact290 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact697 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact698 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic27 _ _ _ fact636 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact699 : CompactSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact628 fact638 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact700 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic27 _ _ _ fact640 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact701 : ¬(PrespectralSpace (sp29)) :=
  propLogic27 _ _ _ fact642 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact702 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic27 _ _ _ fact644 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact703 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic27 _ _ _ fact646 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact704 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact650 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact705 : ¬(Finite (sp29)) :=
  propLogic12 _ _ _ Shared03.fact311 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact706 : Countable (sp29) :=
  propLogic82 _ _ _ Shared03.fact292 fact650 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact707 : FirstCountableTopology (sp29) :=
  propLogic82 _ _ _ Shared03.fact314 fact652 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact708 : SecondCountableTopology (sp29) :=
  propLogic82 _ _ _ Shared03.fact313 fact654 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact709 : ¬(BaireSpace (sp29)) :=
  propLogic12 _ _ _ Shared03.fact296 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact710 : T0Space (sp29) :=
  propLogic82 _ _ _ Shared03.fact324 fact657 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact711 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic15 _ _ fact558 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition712 : Nonempty (sp41) := by
  have h1531 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1531
  have h1530 : Nonempty (sp41) := inferInstance
  exact h1530
private theorem fact713 : ¬(T1Space (sp18)) :=
  have _h1532 : Nonempty (sp41) := condition712
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact714 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1535 : Nonempty (sp41) := condition712
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact715 : ¬(T2Space (sp18)) :=
  have _h1538 : Nonempty (sp41) := condition712
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact716 : TopologyByExample.DSpace (sp18) :=
  propLogic19 _ _ fact562 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact717 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic19 _ _ fact563 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact718 : TopologyByExample.SoberSpace (sp18) :=
  propLogic19 _ _ fact564 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact719 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ fact565 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact720 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic15 _ _ fact566 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact721 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic15 _ _ fact567 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact722 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic15 _ _ fact568 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact723 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic15 _ _ fact569 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact724 : CompactSpace (sp18) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact725 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic15 _ _ fact571 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact726 : ¬(PrespectralSpace (sp18)) :=
  propLogic15 _ _ fact572 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact727 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic15 _ _ fact573 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact728 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic15 _ _ fact574 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact729 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1567 : Nonempty (sp41) := condition712
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact730 : ¬(Finite (sp18)) :=
  propLogic15 _ _ fact576 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact731 : Countable (sp18) :=
  propLogic19 _ _ fact577 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact732 : FirstCountableTopology (sp18) :=
  propLogic19 _ _ fact578 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact733 : SecondCountableTopology (sp18) :=
  propLogic19 _ _ fact579 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact734 : ¬(BaireSpace (sp18)) :=
  propLogic15 _ _ fact580 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact735 : T0Space (sp18) :=
  propLogic19 _ _ fact581 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1582 : Nonempty (sp61) := condition660
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact737 : ¬(T2Space (sp47)) :=
  have _h1585 : Nonempty (sp61) := condition660
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact738 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic19 _ _ fact587 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact739 : TopologyByExample.SoberSpace (sp47) :=
  propLogic19 _ _ fact586 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1592 : Nonempty (sp61) := condition660
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact741 : ¬(Finite (sp47)) :=
  propLogic15 _ _ fact593 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact742 : ¬(BaireSpace (sp47)) :=
  propLogic15 _ _ fact594 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact743 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1158 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact744 : ¬(T1Space (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1160 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact745 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1149 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact746 : ¬(T2Space (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1161 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact747 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1146 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact748 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1162 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact749 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1157 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact750 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic56 _ _ _ Shared03.fact841 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact751 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact869 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact752 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact843 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact753 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact842 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact754 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact755 : ¬(CompactSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact756 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact757 : ¬(PrespectralSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact758 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic59 _ _ _ Shared03.fact852 Shared00.fact1141 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact759 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact760 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic58 _ _ _ Shared00.fact1163 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact761 : ¬(Finite (sp40)) :=
  propLogic56 _ _ _ Shared03.fact865 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact762 : Countable (sp40) :=
  propLogic59 _ _ _ Shared03.fact846 Shared00.fact1145 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact763 : FirstCountableTopology (sp40) :=
  propLogic59 _ _ _ Shared03.fact866 Shared00.fact1148 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact764 : SecondCountableTopology (sp40) :=
  propLogic59 _ _ _ Shared03.fact870 Shared00.fact1154 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact765 : ¬(BaireSpace (sp40)) :=
  propLogic56 _ _ _ Shared03.fact850 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact766 : T0Space (sp40) :=
  propLogic59 _ _ _ Shared03.fact871 Shared00.fact1159 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact767 : TopologyByExample.TDSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact868 Shared03.fact275 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact768 : ¬(T1Space (sp62)) :=
  propLogic13 _ _ _ Shared03.fact276 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact769 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(T2Space (sp62)) :=
  propLogic13 _ _ _ Shared03.fact277 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact58 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact273 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact274 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ _ Shared03.fact841 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact869 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact843 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact842 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(CompactSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(PrespectralSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic18 _ _ _ Shared03.fact852 Shared03.fact266 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact279 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact785 : ¬(Finite (sp62)) :=
  propLogic13 _ _ _ Shared03.fact268 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact786 : Countable (sp62) :=
  propLogic18 _ _ _ Shared03.fact846 Shared03.fact54 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact787 : FirstCountableTopology (sp62) :=
  propLogic18 _ _ _ Shared03.fact866 Shared03.fact269 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact788 : SecondCountableTopology (sp62) :=
  propLogic18 _ _ _ Shared03.fact870 Shared03.fact272 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact789 : ¬(BaireSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact264 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact790 : T0Space (sp62) :=
  propLogic18 _ _ _ Shared03.fact871 Shared03.fact103 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact791 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact661 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact792 : ¬(T1Space (sp51)) :=
  propLogic58 _ _ _ Shared02.fact665 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact793 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact654 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(T2Space (sp51)) :=
  propLogic58 _ _ _ Shared02.fact667 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : TopologyByExample.DSpace (sp51) :=
  propLogic59 _ _ _ Shared03.fact864 Shared02.fact643 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact668 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact660 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic58 _ _ _ Shared02.fact614 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact658 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact621 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact627 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(CompactSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(PrespectralSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic59 _ _ _ Shared03.fact852 Shared02.fact631 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic56 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact671 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(Finite (sp51)) :=
  propLogic58 _ _ _ Shared02.fact647 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : Countable (sp51) :=
  propLogic59 _ _ _ Shared03.fact846 Shared02.fact641 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : FirstCountableTopology (sp51) :=
  propLogic59 _ _ _ Shared03.fact866 Shared02.fact652 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : SecondCountableTopology (sp51) :=
  propLogic59 _ _ _ Shared03.fact870 Shared02.fact659 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : ¬(BaireSpace (sp51)) :=
  propLogic58 _ _ _ Shared02.fact626 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : T0Space (sp51) :=
  propLogic59 _ _ _ Shared03.fact871 Shared02.fact663 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : TopologyByExample.TDSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact868 Shared03.fact323 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact816 : ¬(T1Space (sp55)) :=
  propLogic13 _ _ _ Shared03.fact326 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact817 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact316 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(T2Space (sp55)) :=
  propLogic13 _ _ _ Shared03.fact327 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : TopologyByExample.DSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact864 Shared03.fact308 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact328 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact322 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic13 _ _ _ Shared03.fact284 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact320 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact291 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact298 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : ¬(CompactSpace (sp55)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact829 : ¬(PrespectralSpace (sp55)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact830 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact852 Shared03.fact301 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact831 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact832 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact329 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact833 : ¬(Finite (sp55)) :=
  propLogic13 _ _ _ Shared03.fact312 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact834 : Countable (sp55) :=
  propLogic18 _ _ _ Shared03.fact846 Shared03.fact307 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact835 : FirstCountableTopology (sp55) :=
  propLogic18 _ _ _ Shared03.fact866 Shared03.fact315 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact836 : SecondCountableTopology (sp55) :=
  propLogic18 _ _ _ Shared03.fact870 Shared03.fact321 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact837 : ¬(BaireSpace (sp55)) :=
  propLogic13 _ _ _ Shared03.fact297 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact838 : T0Space (sp55) :=
  propLogic18 _ _ _ Shared03.fact871 Shared03.fact325 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact839 : TopologyByExample.TDSpace (sp66) :=
  propLogic18 _ _ _ Shared03.fact868 Shared03.fact318 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : T1Space (sp66) :=
  propLogic18 _ _ _ Shared03.fact863 Shared03.fact285 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact635 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : ¬(T2Space (sp66)) :=
  propLogic13 _ _ _ Shared03.fact646 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : TopologyByExample.DSpace (sp66) :=
  propLogic18 _ _ _ Shared03.fact864 Shared03.fact286 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact287 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact288 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic13 _ _ _ Shared03.fact283 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact319 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact290 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact289 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(CompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : ¬(PrespectralSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact854 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic18 _ _ _ Shared03.fact852 Shared03.fact300 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact855 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact856 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact650 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact857 : ¬(Finite (sp66)) :=
  propLogic13 _ _ _ Shared03.fact311 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact858 : Countable (sp66) :=
  propLogic18 _ _ _ Shared03.fact846 Shared03.fact292 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact859 : FirstCountableTopology (sp66) :=
  propLogic18 _ _ _ Shared03.fact866 Shared03.fact314 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact860 : SecondCountableTopology (sp66) :=
  propLogic18 _ _ _ Shared03.fact870 Shared03.fact313 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact861 : ¬(BaireSpace (sp66)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact862 : T0Space (sp66) :=
  propLogic18 _ _ _ Shared03.fact871 Shared03.fact324 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact863 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact93 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact864 : ¬(T1Space (sp59)) :=
  propLogic13 _ _ _ Shared02.fact664 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact865 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact777 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact866 : ¬(T2Space (sp59)) :=
  propLogic13 _ _ _ Shared01.fact788 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact867 : TopologyByExample.DSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact864 Shared02.fact642 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact868 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact872 Shared01.fact560 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact869 : TopologyByExample.SoberSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact861 Shared01.fact559 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact870 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ _ Shared03.fact1047 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact871 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact869 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact872 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact843 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact873 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact842 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact874 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact862 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact875 : ¬(CompactSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact853 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact876 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact840 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact877 : ¬(PrespectralSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact854 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact878 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic18 _ _ _ Shared03.fact852 Shared03.fact1053 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact879 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact867 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact880 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact792 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact881 : ¬(Finite (sp59)) :=
  propLogic13 _ _ _ Shared03.fact1067 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact882 : Countable (sp59) :=
  propLogic18 _ _ _ Shared03.fact846 Shared03.fact51 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact883 : FirstCountableTopology (sp59) :=
  propLogic18 _ _ _ Shared03.fact866 Shared02.fact651 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact884 : SecondCountableTopology (sp59) :=
  propLogic18 _ _ _ Shared03.fact870 Shared02.fact650 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact885 : ¬(BaireSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact850 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact886 : T0Space (sp59) :=
  propLogic18 _ _ _ Shared03.fact871 Shared03.fact99 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact887 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact888 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact889 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ _ fact887 fact888 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact890 : TopologyByExample.TDSpace (sp63) :=
  propLogic17 _ _ _ fact889 Shared03.fact868 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact891 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact892 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic36 _ _ _ fact891 fact887 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact893 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact894 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact895 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic2 _ _ fact894 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact896 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic32 _ _ _ fact893 fact895 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact897 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic77 _ _ _ fact892 fact896 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition898 : Nonempty TopologyByExample.Pseudocircle := by
  have h1899 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1899
private theorem fact899 : ¬(T1Space (sp63)) :=
  have _h1900 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1901 : Nonempty ℚ := condition140
  propLogic12 _ _ _ fact897 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact900 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact888 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact901 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact900 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact902 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact903 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic2 _ _ fact902 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact904 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic32 _ _ _ fact893 fact903 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact905 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic83 _ _ _ fact901 fact904 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact906 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1914 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1915 : Nonempty ℚ := condition140
  propLogic61 _ _ _ fact905 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact907 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact891 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact908 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact909 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic32 _ _ _ fact907 fact908 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact910 : ¬(T2Space (sp63)) :=
  have _h1922 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1923 : Nonempty ℚ := condition140
  propLogic12 _ _ _ fact909 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact911 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic36 _ _ _ fact891 fact887 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact912 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact911 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact913 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic17 _ _ _ fact887 fact912 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact914 : TopologyByExample.DSpace (sp63) :=
  propLogic17 _ _ _ fact913 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact915 : TopologyByExample.WellFilteredSpace (sp63) :=
  have _h1934 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1935 : Nonempty ℚ := condition140
  propLogic131 _ _ _ _ _ fact891 Shared03.fact872 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact916 : TopologyByExample.SoberSpace (sp63) :=
  propLogic17 _ _ _ fact911 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact917 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1940 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1941 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact841 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact918 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1944 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1945 : Nonempty ℚ := condition140
  propLogic54 _ _ _ _ _ Shared03.fact869 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact919 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1948 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1949 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact920 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1952 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1953 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact842 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact921 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1956 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1957 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact862 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact922 : ¬(CompactSpace (sp63)) :=
  have _h1960 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1961 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact853 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact923 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1964 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1965 : Nonempty ℚ := condition140
  propLogic62 _ _ _ Shared03.fact840 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact924 : ¬(PrespectralSpace (sp63)) :=
  have _h1968 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1969 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact854 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact925 : TopologyByExample.CoherentSpace (sp63) :=
  have _h1972 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1973 : Nonempty ℚ := condition140
  propLogic132 _ _ _ _ _ fact891 Shared03.fact852 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact926 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1976 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1977 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact867 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1980 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1981 : Nonempty ℚ := condition140
  propLogic12 _ _ _ fact904 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact928 : ¬(Finite (sp63)) :=
  have _h1984 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h1985 : Nonempty ℚ := condition140
  propLogic27 _ _ _ Shared03.fact865 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact929 : Countable TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact891 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact930 : Countable (sp63) :=
  propLogic17 _ _ _ fact929 Shared03.fact846 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact931 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact888 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact932 : FirstCountableTopology (sp63) :=
  propLogic17 _ _ _ fact931 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact933 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact934 : SecondCountableTopology (sp63) :=
  propLogic17 _ _ _ fact933 Shared03.fact870 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact935 : ¬(BaireSpace (sp63)) :=
  have _h2000 : Nonempty TopologyByExample.Pseudocircle := condition898
  have _h2001 : Nonempty ℚ := condition140
  propLogic63 _ _ _ _ _ _ _ Shared03.fact850 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact936 : T0Space (sp63) :=
  propLogic17 _ _ _ fact887 Shared03.fact871 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact937 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic21 _ _ _ Shared03.fact93 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact938 : ¬(T1Space (sp19)) :=
  propLogic21 _ _ _ Shared02.fact664 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact939 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic21 _ _ _ Shared01.fact777 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact940 : ¬(T2Space (sp19)) :=
  propLogic21 _ _ _ Shared01.fact788 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact941 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact58 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic13 _ _ _ fact941 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact273 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic13 _ _ _ fact943 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact274 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact946 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic13 _ _ _ fact945 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact947 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic21 _ _ _ Shared03.fact1047 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact948 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic84 _ _ Shared03.fact869 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact949 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic27 _ _ _ fact948 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic13 _ _ _ fact949 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact951 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic27 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic13 _ _ _ fact951 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic27 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact954 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic13 _ _ _ fact953 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact955 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic27 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact956 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic13 _ _ _ fact955 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact957 : CompactSpace (sp49) :=
  propLogic82 _ _ _ Shared03.fact29 fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact958 : CompactSpace (sp19) :=
  propLogic18 _ _ _ Shared03.fact24 fact957 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact959 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic27 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact960 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic13 _ _ _ fact959 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact961 : ¬(PrespectralSpace (sp49)) :=
  propLogic27 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact962 : ¬(PrespectralSpace (sp19)) :=
  propLogic13 _ _ _ fact961 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact963 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic82 _ _ _ Shared03.fact266 fact119 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact964 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic18 _ _ _ Shared03.fact1053 fact963 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact965 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic27 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact966 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic13 _ _ _ fact965 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact967 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic21 _ _ _ Shared01.fact792 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact968 : ¬(Finite (sp19)) :=
  propLogic21 _ _ _ Shared03.fact1067 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact969 : Countable (sp65) :=
  propLogic46 _ _ Shared03.fact846 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact970 : Countable (sp49) :=
  propLogic82 _ _ _ Shared03.fact54 fact969 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact971 : Countable (sp19) :=
  propLogic18 _ _ _ Shared03.fact51 fact970 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact972 : FirstCountableTopology (sp49) :=
  propLogic82 _ _ _ Shared03.fact269 fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact973 : FirstCountableTopology (sp19) :=
  propLogic18 _ _ _ Shared02.fact651 fact972 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact974 : SecondCountableTopology (sp65) :=
  propLogic46 _ _ Shared03.fact870 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact975 : SecondCountableTopology (sp49) :=
  propLogic82 _ _ _ Shared03.fact272 fact974 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact976 : SecondCountableTopology (sp19) :=
  propLogic18 _ _ _ Shared02.fact650 fact975 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact977 : ¬(BaireSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact264 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact978 : ¬(BaireSpace (sp19)) :=
  propLogic13 _ _ _ fact977 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact979 : T0Space (sp49) :=
  propLogic82 _ _ _ Shared03.fact103 fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact980 : T0Space (sp19) :=
  propLogic18 _ _ _ Shared03.fact99 fact979 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact981 : TopologyByExample.TDSpace (sp49) :=
  propLogic82 _ _ _ Shared03.fact275 fact96 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact982 : ¬(T1Space (sp49)) :=
  propLogic12 _ _ _ Shared03.fact276 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact984 : ¬(T2Space (sp49)) :=
  propLogic12 _ _ _ Shared03.fact277 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact985 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic27 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact986 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact987 : ¬(Finite (sp49)) :=
  propLogic12 _ _ _ Shared03.fact268 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact988 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact661 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(T1Space (sp28)) :=
  propLogic58 _ _ _ Shared02.fact665 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact654 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(T2Space (sp28)) :=
  propLogic58 _ _ _ Shared02.fact667 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : TopologyByExample.DSpace (sp65) :=
  propLogic46 _ _ Shared03.fact864 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact993 : TopologyByExample.DSpace (sp28) :=
  propLogic59 _ _ _ fact992 Shared02.fact643 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact668 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact660 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic58 _ _ _ Shared02.fact614 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact658 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact621 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact627 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic56 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : CompactSpace (sp28) :=
  propLogic59 _ _ _ fact113 Shared02.fact634 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic56 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(PrespectralSpace (sp28)) :=
  propLogic56 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic59 _ _ _ fact119 Shared02.fact631 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic56 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact671 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(Finite (sp28)) :=
  propLogic58 _ _ _ Shared02.fact647 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : Countable (sp28) :=
  propLogic59 _ _ _ fact969 Shared02.fact641 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : FirstCountableTopology (sp28) :=
  propLogic59 _ _ _ fact126 Shared02.fact652 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : SecondCountableTopology (sp28) :=
  propLogic59 _ _ _ fact974 Shared02.fact659 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(BaireSpace (sp28)) :=
  propLogic58 _ _ _ Shared02.fact626 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : T0Space (sp28) :=
  propLogic59 _ _ _ fact131 Shared02.fact663 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : TopologyByExample.TDSpace (sp56) :=
  propLogic82 _ _ _ Shared03.fact318 fact96 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1014 : ¬(T1Space (sp65)) :=
  have _h2161 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1015 : ¬(T1Space (sp56)) :=
  propLogic27 _ _ _ fact1014 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1016 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact635 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1017 : ¬(T2Space (sp56)) :=
  propLogic12 _ _ _ Shared03.fact646 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1018 : TopologyByExample.DSpace (sp56) :=
  propLogic82 _ _ _ Shared03.fact286 fact992 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1019 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact287 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1020 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact288 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1021 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic12 _ _ _ Shared03.fact283 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1022 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact319 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1023 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact290 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1024 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1025 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic27 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1026 : CompactSpace (sp56) :=
  propLogic82 _ _ _ Shared03.fact628 fact113 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1027 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic27 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1028 : ¬(PrespectralSpace (sp56)) :=
  propLogic27 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1029 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic82 _ _ _ Shared03.fact300 fact119 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1030 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic27 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1031 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact650 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1032 : ¬(Finite (sp56)) :=
  propLogic12 _ _ _ Shared03.fact311 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1033 : Countable (sp56) :=
  propLogic82 _ _ _ Shared03.fact292 fact969 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1034 : FirstCountableTopology (sp56) :=
  propLogic82 _ _ _ Shared03.fact314 fact126 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1035 : SecondCountableTopology (sp56) :=
  propLogic82 _ _ _ Shared03.fact313 fact974 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1036 : ¬(BaireSpace (sp56)) :=
  propLogic12 _ _ _ Shared03.fact296 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1037 : T0Space (sp56) :=
  propLogic82 _ _ _ Shared03.fact324 fact131 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1038 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic12 _ _ _ Shared03.fact93 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1039 : ¬(T1Space (sp45)) :=
  propLogic12 _ _ _ Shared02.fact664 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1040 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic12 _ _ _ Shared01.fact777 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1041 : ¬(T2Space (sp45)) :=
  propLogic12 _ _ _ Shared01.fact788 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1042 : TopologyByExample.DSpace (sp45) :=
  propLogic82 _ _ _ Shared02.fact642 fact992 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1043 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic46 _ _ Shared03.fact872 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1044 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic82 _ _ _ Shared01.fact560 fact1043 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1045 : TopologyByExample.SoberSpace (sp65) :=
  propLogic46 _ _ Shared03.fact861 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1046 : TopologyByExample.SoberSpace (sp45) :=
  propLogic82 _ _ _ Shared01.fact559 fact1045 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic12 _ _ _ Shared03.fact1047 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic27 _ _ _ fact948 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic27 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic27 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1051 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic27 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1052 : CompactSpace (sp45) :=
  propLogic82 _ _ _ Shared03.fact24 fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1053 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic27 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1054 : ¬(PrespectralSpace (sp45)) :=
  propLogic27 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1055 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic82 _ _ _ Shared03.fact1053 fact119 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic27 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic12 _ _ _ Shared01.fact792 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1058 : ¬(Finite (sp45)) :=
  propLogic12 _ _ _ Shared03.fact1067 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1059 : Countable (sp45) :=
  propLogic82 _ _ _ Shared03.fact51 fact969 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1060 : FirstCountableTopology (sp45) :=
  propLogic82 _ _ _ Shared02.fact651 fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1061 : SecondCountableTopology (sp45) :=
  propLogic82 _ _ _ Shared02.fact650 fact974 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1062 : ¬(BaireSpace (sp45)) :=
  propLogic27 _ _ _ fact129 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1063 : T0Space (sp45) :=
  propLogic82 _ _ _ Shared03.fact99 fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1064 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2261 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1065 : ¬(T2Space (sp65)) :=
  have _h2264 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1066 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2267 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1067 : ¬(Finite (sp65)) :=
  propLogic84 _ _ Shared03.fact865 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1068 : TopologyByExample.TDSpace (sp12) :=
  propLogic19 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1069 : Nonempty (sp32) := by
  have h2275 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2275
  have h2274 : Nonempty (sp32) := inferInstance
  exact h2274
private theorem fact1070 : ¬(T1Space (sp12)) :=
  have _h2276 : Nonempty (sp32) := condition1069
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2279 : Nonempty (sp32) := condition1069
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1072 : ¬(T2Space (sp12)) :=
  have _h2282 : Nonempty (sp32) := condition1069
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1073 : TopologyByExample.DSpace (sp12) :=
  propLogic19 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic15 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1075 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic15 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1077 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic25 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic15 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic15 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1080 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic15 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1081 : ¬(CompactSpace (sp12)) :=
  propLogic15 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1082 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic15 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1083 : ¬(PrespectralSpace (sp12)) :=
  propLogic15 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic15 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic15 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2311 : Nonempty (sp32) := condition1069
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1087 : ¬(Finite (sp12)) :=
  propLogic15 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1088 : Countable (sp12) :=
  propLogic19 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1089 : ¬(FirstCountableTopology (sp12)) :=
  propLogic15 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1090 : ¬(SecondCountableTopology (sp12)) :=
  propLogic15 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1091 : BaireSpace (sp12) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1092 : T0Space (sp12) :=
  propLogic19 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1093 : TopologyByExample.TDSpace (sp11) :=
  propLogic19 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1094 : Nonempty (sp31) := by
  have h2329 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2329
  have h2328 : Nonempty (sp31) := inferInstance
  exact h2328
private theorem fact1095 : ¬(T1Space (sp11)) :=
  have _h2330 : Nonempty (sp31) := condition1094
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2333 : Nonempty (sp31) := condition1094
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1097 : ¬(T2Space (sp11)) :=
  have _h2336 : Nonempty (sp31) := condition1094
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1098 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic15 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1099 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic15 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic15 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1102 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1103 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic15 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic15 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1105 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic15 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1106 : ¬(CompactSpace (sp11)) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1107 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic15 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1108 : ¬(PrespectralSpace (sp11)) :=
  propLogic15 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1109 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic19 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic15 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2365 : Nonempty (sp31) := condition1094
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1112 : ¬(Finite (sp11)) :=
  propLogic15 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1113 : Countable (sp11) :=
  propLogic19 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1114 : ¬(FirstCountableTopology (sp11)) :=
  propLogic15 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1115 : ¬(SecondCountableTopology (sp11)) :=
  propLogic15 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1116 : BaireSpace (sp11) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1117 : T0Space (sp11) :=
  propLogic19 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1118 : TopologyByExample.TDSpace (sp33) :=
  propLogic19 _ _ fact72 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1119 : Nonempty (sp58) := by
  have h2383 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2383
  have h2382 : Nonempty (sp58) := inferInstance
  exact h2382
private theorem fact1120 : ¬(T1Space (sp33)) :=
  have _h2384 : Nonempty (sp58) := condition1119
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1121 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2387 : Nonempty (sp58) := condition1119
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1122 : ¬(T2Space (sp33)) :=
  have _h2390 : Nonempty (sp58) := condition1119
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1123 : TopologyByExample.DSpace (sp33) :=
  propLogic19 _ _ fact76 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1124 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic15 _ _ fact77 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1125 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic15 _ _ fact78 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1126 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ fact79 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1127 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic25 _ _ _ fact80 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1128 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic15 _ _ fact81 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1129 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic15 _ _ fact82 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1130 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic15 _ _ fact83 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1131 : ¬(CompactSpace (sp33)) :=
  propLogic15 _ _ fact84 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1132 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic15 _ _ fact85 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1133 : ¬(PrespectralSpace (sp33)) :=
  propLogic15 _ _ fact86 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1134 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic19 _ _ fact87 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1135 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic15 _ _ fact88 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1136 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2419 : Nonempty (sp58) := condition1119
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1137 : ¬(Finite (sp33)) :=
  propLogic15 _ _ fact90 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1138 : Countable (sp33) :=
  propLogic19 _ _ fact91 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1139 : ¬(FirstCountableTopology (sp33)) :=
  propLogic15 _ _ fact92 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1140 : ¬(SecondCountableTopology (sp33)) :=
  propLogic15 _ _ fact93 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1141 : BaireSpace (sp33) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1142 : T0Space (sp33) :=
  propLogic19 _ _ fact95 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1143 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact1144 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic13 _ _ _ fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1145 : ¬(T1Space (sp39)) :=
  propLogic21 _ _ _ Shared00.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic21 _ _ _ Shared00.fact211 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1147 : ¬(T2Space (sp39)) :=
  propLogic21 _ _ _ Shared00.fact233 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1148 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact1149 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact1150 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact1149 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact1151 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic17 _ _ _ fact1148 fact1150 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1152 : TopologyByExample.DSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact199 fact1151 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1153 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact237 fact1150 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1154 : TopologyByExample.SoberSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact223 fact1149 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1155 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic10 _ _ _ fact1148 fact1143 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1156 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic13 _ _ _ fact1155 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1157 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1158 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic13 _ _ _ fact1157 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1159 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1160 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1161 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic13 _ _ _ fact1160 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1162 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic13 _ _ _ fact1159 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1163 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1164 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1163 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1165 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1166 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1167 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact196 fact1166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1168 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1169 : CompactSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact187 fact1168 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1170 : LocallyCompactSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact212 fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1171 : PrespectralSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact191 fact1164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1172 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1163 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1173 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact184 fact1172 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic21 _ _ _ Shared00.fact200 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic21 _ _ _ Shared00.fact244 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1176 : ¬(Finite (sp39)) :=
  propLogic21 _ _ _ Shared00.fact201 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1177 : ¬(Countable (sp39)) :=
  propLogic21 _ _ _ Shared00.fact198 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1178 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1179 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1178 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1180 : FirstCountableTopology (sp39) :=
  propLogic18 _ _ _ Shared00.fact206 fact1179 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1181 : ¬(SecondCountableTopology (sp39)) :=
  propLogic21 _ _ _ Shared00.fact218 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1182 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1183 : BaireSpace (sp39) :=
  propLogic18 _ _ _ Shared00.fact180 fact1182 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1184 : T0Space (sp39) :=
  propLogic18 _ _ _ Shared00.fact230 fact1148 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1185 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic15 _ _ fact159 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1186 : ¬(T1Space (sp13)) :=
  have _h2502 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2505 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1188 : ¬(T2Space (sp13)) :=
  have _h2508 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1189 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic15 _ _ fact163 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1190 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic15 _ _ fact164 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1191 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic15 _ _ fact165 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1192 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic14 _ _ fact169 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1193 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic25 _ _ _ fact171 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1194 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic15 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1195 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic15 _ _ fact175 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1196 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic15 _ _ fact176 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1197 : ¬(CompactSpace (sp13)) :=
  propLogic15 _ _ fact178 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1198 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic15 _ _ fact179 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1199 : ¬(PrespectralSpace (sp13)) :=
  propLogic15 _ _ fact181 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1200 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic15 _ _ fact182 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic15 _ _ fact184 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2537 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1203 : ¬(Finite (sp13)) :=
  propLogic15 _ _ fact188 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1204 : ¬(Countable (sp13)) :=
  propLogic15 _ _ fact190 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1205 : FirstCountableTopology (sp13) :=
  propLogic19 _ _ fact191 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1206 : SecondCountableTopology (sp13) :=
  propLogic19 _ _ fact193 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1207 : BaireSpace (sp13) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1208 : T0Space (sp13) :=
  propLogic19 _ _ fact195 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1209 : TopologyByExample.TDSpace (sp23) :=
  propLogic19 _ _ fact220 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1210 : Nonempty (sp48) := by
  have h2555 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2555
  have h2554 : Nonempty (sp48) := inferInstance
  exact h2554
private theorem fact1211 : ¬(T1Space (sp23)) :=
  have _h2556 : Nonempty (sp48) := condition1210
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1212 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2559 : Nonempty (sp48) := condition1210
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1213 : ¬(T2Space (sp23)) :=
  have _h2562 : Nonempty (sp48) := condition1210
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1214 : TopologyByExample.DSpace (sp23) :=
  propLogic19 _ _ fact224 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1215 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic15 _ _ fact225 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1216 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic15 _ _ fact226 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact227 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1218 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic25 _ _ _ fact228 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1219 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic15 _ _ fact229 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic15 _ _ fact230 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1221 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic15 _ _ fact231 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1222 : ¬(CompactSpace (sp23)) :=
  propLogic15 _ _ fact232 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1223 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic15 _ _ fact233 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1224 : ¬(PrespectralSpace (sp23)) :=
  propLogic15 _ _ fact234 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1225 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic15 _ _ fact235 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1226 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic15 _ _ fact236 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2591 : Nonempty (sp48) := condition1210
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1228 : ¬(Finite (sp23)) :=
  propLogic15 _ _ fact238 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1229 : ¬(Countable (sp23)) :=
  propLogic15 _ _ fact239 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1230 : FirstCountableTopology (sp23) :=
  propLogic19 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1231 : SecondCountableTopology (sp23) :=
  propLogic19 _ _ fact241 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1232 : BaireSpace (sp23) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1233 : T0Space (sp23) :=
  propLogic19 _ _ fact243 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1234 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic84 _ _ fact244 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1235 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic84 _ _ fact249 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1236 : ¬(T1Space (sp3)) :=
  propLogic2 _ _ fact1235 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp3)))
private theorem fact1237 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic84 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic2 _ _ fact1237 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact1239 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1240 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2620 : Nonempty (sp38) := condition245
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1241 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic23 _ _ fact1240 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1242 : ¬(T2Space (sp3)) :=
  propLogic34 _ _ _ fact1239 fact1241 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1243 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic84 _ _ fact250 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1244 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic84 _ _ fact251 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1245 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic23 _ _ fact252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1246 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact253 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1247 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic84 _ _ fact254 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1248 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic84 _ _ fact255 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1249 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic84 _ _ fact256 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1250 : CompactSpace (sp3) :=
  propLogic46 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1251 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic84 _ _ fact258 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1252 : ¬(PrespectralSpace (sp3)) :=
  propLogic84 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1253 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic84 _ _ fact261 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1254 : PreconnectedSpace (sp3) :=
  propLogic0 _ _ fact1239 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1255 : ¬(IndiscreteTopology (sp3)) :=
  propLogic1 _ _ fact1253 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1256 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ fact1254 fact1255 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1257 : ¬(Finite (sp3)) :=
  propLogic84 _ _ fact263 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1258 : ¬(Countable (sp3)) :=
  propLogic84 _ _ fact264 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1259 : FirstCountableTopology (sp3) :=
  propLogic46 _ _ fact265 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1260 : SecondCountableTopology (sp3) :=
  propLogic46 _ _ fact266 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1261 : BaireSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1262 : T0Space (sp3) :=
  propLogic46 _ _ fact268 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1263 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic15 _ _ Shared00.fact857 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1264 : ¬(T1Space (sp17)) :=
  have _h2667 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1265 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2670 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1266 : ¬(T2Space (sp17)) :=
  have _h2673 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1267 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic15 _ _ Shared00.fact846 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1268 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic15 _ _ Shared00.fact862 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1269 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic15 _ _ Shared00.fact855 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1270 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic14 _ _ fact168 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1271 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic25 _ _ _ fact170 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1272 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic15 _ _ fact172 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1273 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic15 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1274 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic19 _ _ Shared00.fact844 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1275 : ¬(CompactSpace (sp17)) :=
  propLogic15 _ _ fact177 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1276 : LocallyCompactSpace (sp17) :=
  propLogic19 _ _ Shared00.fact851 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1277 : ¬(PrespectralSpace (sp17)) :=
  propLogic15 _ _ fact180 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1278 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic15 _ _ Shared00.fact840 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1279 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic15 _ _ fact183 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1280 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2702 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1281 : ¬(Finite (sp17)) :=
  propLogic15 _ _ fact187 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1282 : ¬(Countable (sp17)) :=
  propLogic15 _ _ fact189 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1283 : FirstCountableTopology (sp17) :=
  propLogic19 _ _ Shared00.fact849 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1284 : SecondCountableTopology (sp17) :=
  propLogic19 _ _ fact192 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1285 : BaireSpace (sp17) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1286 : T0Space (sp17) :=
  propLogic19 _ _ Shared00.fact858 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1287 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic84 _ _ fact293 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1288 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic84 _ _ fact298 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1289 : ¬(T1Space (sp5)) :=
  propLogic2 _ _ fact1288 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp5)))
private theorem fact1290 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic84 _ _ fact309 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1291 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic2 _ _ fact1290 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1292 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1293 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2731 : Nonempty (sp42) := condition294
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp42)))
private theorem fact1294 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic23 _ _ fact1293 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1295 : ¬(T2Space (sp5)) :=
  propLogic34 _ _ _ fact1292 fact1294 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1296 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic84 _ _ fact299 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1297 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic84 _ _ fact300 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1298 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic23 _ _ fact301 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1299 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic97 _ _ _ fact302 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1300 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic84 _ _ fact303 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1301 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic84 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1302 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic46 _ _ fact305 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1303 : CompactSpace (sp5) :=
  propLogic46 _ _ fact306 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1304 : LocallyCompactSpace (sp5) :=
  propLogic46 _ _ fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1305 : ¬(PrespectralSpace (sp5)) :=
  propLogic84 _ _ fact308 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic84 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic34 _ _ _ fact1304 fact1305 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp5)))
private theorem fact1308 : ¬(Finite (sp5)) :=
  propLogic84 _ _ fact312 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1309 : ¬(Countable (sp5)) :=
  propLogic84 _ _ fact313 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1310 : FirstCountableTopology (sp5) :=
  propLogic46 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1311 : SecondCountableTopology (sp5) :=
  propLogic46 _ _ fact315 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1312 : BaireSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1313 : T0Space (sp5) :=
  propLogic46 _ _ fact317 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1314 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic15 _ _ fact367 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1315 : ¬(T1Space (sp44)) :=
  have _h2774 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2777 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1317 : ¬(T2Space (sp44)) :=
  have _h2780 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic15 _ _ fact371 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic15 _ _ fact372 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1320 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic15 _ _ fact373 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic14 _ _ fact374 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1322 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic25 _ _ _ fact375 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic15 _ _ fact376 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic15 _ _ fact377 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1325 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic15 _ _ fact378 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1326 : ¬(CompactSpace (sp44)) :=
  propLogic15 _ _ fact379 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1327 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic15 _ _ fact380 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1328 : ¬(PrespectralSpace (sp44)) :=
  propLogic15 _ _ fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic19 _ _ fact382 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic15 _ _ fact383 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2809 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1332 : ¬(Finite (sp44)) :=
  propLogic15 _ _ fact385 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1333 : ¬(Countable (sp44)) :=
  propLogic15 _ _ fact386 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1334 : FirstCountableTopology (sp44) :=
  propLogic19 _ _ fact387 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1335 : SecondCountableTopology (sp44) :=
  propLogic19 _ _ fact388 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1336 : BaireSpace (sp44) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1337 : T0Space (sp44) :=
  propLogic19 _ _ fact390 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1338 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic84 _ _ fact391 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1339 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic84 _ _ fact396 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1340 : ¬(T1Space (sp22)) :=
  propLogic2 _ _ fact1339 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp22)))
private theorem fact1341 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic84 _ _ fact397 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic1 _ _ fact1341 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1343 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1344 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h2838 : Nonempty (sp60) := condition392
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact1345 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic23 _ _ fact1344 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1346 : ¬(T2Space (sp22)) :=
  propLogic34 _ _ _ fact1343 fact1345 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1347 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic84 _ _ fact398 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1348 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic23 _ _ fact399 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1349 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact400 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1350 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic84 _ _ fact401 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1351 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic84 _ _ fact402 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1352 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic84 _ _ fact403 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1353 : CompactSpace (sp22) :=
  propLogic46 _ _ fact404 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1354 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic84 _ _ fact405 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1355 : ¬(PrespectralSpace (sp22)) :=
  propLogic84 _ _ fact406 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1356 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic46 _ _ fact407 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1357 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic84 _ _ fact408 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1358 : PreconnectedSpace (sp22) :=
  propLogic0 _ _ fact1343 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1359 : ¬(IndiscreteTopology (sp22)) :=
  propLogic1 _ _ fact1357 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1360 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic32 _ _ _ fact1358 fact1359 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1361 : ¬(Finite (sp22)) :=
  propLogic84 _ _ fact410 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1362 : ¬(Countable (sp22)) :=
  propLogic84 _ _ fact411 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1363 : FirstCountableTopology (sp22) :=
  propLogic46 _ _ fact412 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1364 : SecondCountableTopology (sp22) :=
  propLogic46 _ _ fact413 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1365 : BaireSpace (sp22) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1366 : T0Space (sp22) :=
  propLogic46 _ _ fact415 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1367 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic15 _ _ fact498 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1368 : ¬(T1Space (sp6)) :=
  have _h2885 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1369 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2888 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1370 : ¬(T2Space (sp6)) :=
  have _h2891 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1371 : TopologyByExample.DSpace (sp6) :=
  propLogic19 _ _ fact503 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1372 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic15 _ _ fact504 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1373 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic15 _ _ fact505 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic14 _ _ fact506 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1375 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic25 _ _ _ fact507 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1376 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic15 _ _ fact508 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1377 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic15 _ _ fact509 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1378 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic15 _ _ fact512 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1379 : ¬(CompactSpace (sp6)) :=
  propLogic15 _ _ fact514 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1380 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic15 _ _ fact516 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1381 : ¬(PrespectralSpace (sp6)) :=
  propLogic15 _ _ fact518 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1382 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic15 _ _ fact520 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1383 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic15 _ _ fact522 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1384 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2920 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1385 : ¬(Finite (sp6)) :=
  propLogic15 _ _ fact524 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1386 : Countable (sp6) :=
  propLogic19 _ _ fact526 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1387 : FirstCountableTopology (sp6) :=
  propLogic19 _ _ fact528 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1388 : SecondCountableTopology (sp6) :=
  propLogic19 _ _ fact530 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1389 : BaireSpace (sp6) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1390 : T0Space (sp6) :=
  propLogic19 _ _ fact533 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1391 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic84 _ _ fact659 («conditional_rule.closed-extension-t-d» (X := (sp7)))
private theorem fact1392 : ¬(T1Space (sp0)) :=
  propLogic2 _ _ fact1391 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1393 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic84 _ _ fact676 («conditional_rule.closed-extension-coherent» (X := (sp7)))
private theorem fact1394 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic2 _ _ fact1393 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1395 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp7)))
private theorem fact1396 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp7)) :=
  have _h2947 : Nonempty (sp25) := condition661
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1397 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic23 _ _ fact1396 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp7)))
private theorem fact1398 : ¬(T2Space (sp0)) :=
  propLogic34 _ _ _ fact1395 fact1397 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1399 : TopologyByExample.DSpace (sp0) :=
  propLogic46 _ _ fact665 («conditional_rule.closed-extension-d-space» (X := (sp7)))
private theorem fact1400 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic84 _ _ fact666 («conditional_rule.closed-extension-well-filtered» (X := (sp7)))
private theorem fact1401 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic84 _ _ fact667 («conditional_rule.closed-extension-sober» (X := (sp7)))
private theorem fact1402 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic23 _ _ fact668 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp7)))
private theorem fact1403 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact669 («conditional_rule.closed-extension-scott» (X := (sp7)))
private theorem fact1404 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic84 _ _ fact670 («conditional_rule.closed-extension-b-space» (X := (sp7)))
private theorem fact1405 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic84 _ _ fact671 («conditional_rule.closed-extension-c-space» (X := (sp7)))
private theorem fact1406 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic84 _ _ fact672 («conditional_rule.closed-extension-core-compact» (X := (sp7)))
private theorem fact1407 : CompactSpace (sp0) :=
  propLogic46 _ _ fact673 («conditional_rule.closed-extension-compact» (X := (sp7)))
private theorem fact1408 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic84 _ _ fact674 («conditional_rule.closed-extension-locally-compact» (X := (sp7)))
private theorem fact1409 : ¬(PrespectralSpace (sp0)) :=
  propLogic84 _ _ fact675 («conditional_rule.closed-extension-compact-open-basis» (X := (sp7)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic84 _ _ fact677 («conditional_rule.closed-extension-noetherian» (X := (sp7)))
private theorem fact1411 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact1395 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1412 : ¬(IndiscreteTopology (sp0)) :=
  propLogic1 _ _ fact1410 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1413 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic32 _ _ _ fact1411 fact1412 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1414 : ¬(Finite (sp0)) :=
  propLogic84 _ _ fact679 («conditional_rule.closed-extension-finite» (X := (sp7)))
private theorem fact1415 : Countable (sp0) :=
  propLogic46 _ _ fact680 («conditional_rule.closed-extension-countable» (X := (sp7)))
private theorem fact1416 : FirstCountableTopology (sp0) :=
  propLogic46 _ _ fact681 («conditional_rule.closed-extension-first-countable» (X := (sp7)))
private theorem fact1417 : SecondCountableTopology (sp0) :=
  propLogic46 _ _ fact682 («conditional_rule.closed-extension-second-countable» (X := (sp7)))
private theorem fact1418 : BaireSpace (sp0) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp7)))
private theorem fact1419 : T0Space (sp0) :=
  propLogic46 _ _ fact684 («conditional_rule.closed-extension-t0» (X := (sp7)))
private theorem fact1420 : TopologyByExample.TDSpace (sp10) :=
  propLogic19 _ _ fact685 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1421 : Nonempty (CofiniteTopology ℕ) := by
  have h2998 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2998
  have h2997 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2998
    exact (inferInstance))
  exact h2997
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1422 : Nonempty (sp29) := by
  have h2999 : Nonempty (CofiniteTopology ℕ) := condition1421
  let : Nonempty (CofiniteTopology ℕ) := h2999
  have h2996 : Nonempty (sp29) := inferInstance
  exact h2996
private theorem fact1423 : ¬(T1Space (sp10)) :=
  have _h3000 : Nonempty (sp29) := condition1422
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1424 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h3003 : Nonempty (sp29) := condition1422
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1425 : ¬(T2Space (sp10)) :=
  have _h3006 : Nonempty (sp29) := condition1422
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1426 : TopologyByExample.DSpace (sp10) :=
  propLogic19 _ _ fact691 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1427 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic15 _ _ fact692 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1428 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic15 _ _ fact693 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1429 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ fact694 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1430 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic25 _ _ _ fact695 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1431 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic15 _ _ fact696 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1432 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic15 _ _ fact697 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1433 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic15 _ _ fact698 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1434 : CompactSpace (sp10) :=
  propLogic19 _ _ fact699 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1435 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic15 _ _ fact700 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1436 : ¬(PrespectralSpace (sp10)) :=
  propLogic15 _ _ fact701 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1437 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic15 _ _ fact702 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1438 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic15 _ _ fact703 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1439 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3035 : Nonempty (sp29) := condition1422
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1440 : ¬(Finite (sp10)) :=
  propLogic15 _ _ fact705 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1441 : Countable (sp10) :=
  propLogic19 _ _ fact706 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1442 : FirstCountableTopology (sp10) :=
  propLogic19 _ _ fact707 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1443 : SecondCountableTopology (sp10) :=
  propLogic19 _ _ fact708 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1444 : BaireSpace (sp10) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1445 : T0Space (sp10) :=
  propLogic19 _ _ fact710 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1446 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic15 _ _ fact791 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1447 : Nonempty (sp51) := by
  have h3053 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h3053
  have h3052 : Nonempty (sp51) := inferInstance
  exact h3052
private theorem fact1448 : ¬(T1Space (sp27)) :=
  have _h3054 : Nonempty (sp51) := condition1447
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1449 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3057 : Nonempty (sp51) := condition1447
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1450 : ¬(T2Space (sp27)) :=
  have _h3060 : Nonempty (sp51) := condition1447
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1451 : TopologyByExample.DSpace (sp27) :=
  propLogic19 _ _ fact795 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1452 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic15 _ _ fact796 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1453 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic15 _ _ fact797 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1454 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic14 _ _ fact798 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1455 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic25 _ _ _ fact799 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1456 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic15 _ _ fact800 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1457 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic15 _ _ fact801 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1458 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic15 _ _ fact802 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1459 : ¬(CompactSpace (sp27)) :=
  propLogic15 _ _ fact803 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1460 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic15 _ _ fact804 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1461 : ¬(PrespectralSpace (sp27)) :=
  propLogic15 _ _ fact805 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1462 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic19 _ _ fact806 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1463 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic15 _ _ fact807 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1464 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3089 : Nonempty (sp51) := condition1447
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1465 : ¬(Finite (sp27)) :=
  propLogic15 _ _ fact809 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1466 : Countable (sp27) :=
  propLogic19 _ _ fact810 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1467 : FirstCountableTopology (sp27) :=
  propLogic19 _ _ fact811 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1468 : SecondCountableTopology (sp27) :=
  propLogic19 _ _ fact812 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1469 : BaireSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1470 : T0Space (sp27) :=
  propLogic19 _ _ fact814 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1471 : TopologyByExample.TDSpace (sp54) :=
  propLogic19 _ _ fact839 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1472 : Nonempty (sp66) := by
  have h3107 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h3107
  have h3106 : Nonempty (sp66) := inferInstance
  exact h3106
private theorem fact1473 : ¬(T1Space (sp54)) :=
  have _h3108 : Nonempty (sp66) := condition1472
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h3111 : Nonempty (sp66) := condition1472
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1475 : ¬(T2Space (sp54)) :=
  have _h3114 : Nonempty (sp66) := condition1472
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1476 : TopologyByExample.DSpace (sp54) :=
  propLogic19 _ _ fact843 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1477 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic15 _ _ fact844 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1478 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic15 _ _ fact845 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1479 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic14 _ _ fact846 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1480 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic25 _ _ _ fact847 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1481 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic15 _ _ fact848 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1482 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic15 _ _ fact849 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1483 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic15 _ _ fact850 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1484 : ¬(CompactSpace (sp54)) :=
  propLogic15 _ _ fact851 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1485 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic15 _ _ fact852 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1486 : ¬(PrespectralSpace (sp54)) :=
  propLogic15 _ _ fact853 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1487 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic19 _ _ fact854 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1488 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic15 _ _ fact855 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1489 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3143 : Nonempty (sp66) := condition1472
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1490 : ¬(Finite (sp54)) :=
  propLogic15 _ _ fact857 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1491 : Countable (sp54) :=
  propLogic19 _ _ fact858 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1492 : FirstCountableTopology (sp54) :=
  propLogic19 _ _ fact859 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1493 : SecondCountableTopology (sp54) :=
  propLogic19 _ _ fact860 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1494 : BaireSpace (sp54) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1495 : T0Space (sp54) :=
  propLogic19 _ _ fact862 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1496 : TopologyByExample.TDSpace (sp64) :=
  propLogic46 _ _ Shared03.fact868 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1497 : ¬(T1Space (sp64)) :=
  have _h3160 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3163 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1499 : ¬(T2Space (sp64)) :=
  have _h3166 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1500 : TopologyByExample.DSpace (sp64) :=
  propLogic46 _ _ Shared03.fact864 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1501 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic46 _ _ Shared03.fact872 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1502 : TopologyByExample.SoberSpace (sp64) :=
  propLogic46 _ _ Shared03.fact861 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1503 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic23 _ _ Shared03.fact841 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1504 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic97 _ _ _ Shared03.fact869 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1505 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact843 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1506 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact842 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1507 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact862 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1508 : ¬(CompactSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact853 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1509 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact840 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1510 : ¬(PrespectralSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact854 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1511 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic46 _ _ Shared03.fact852 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1512 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic84 _ _ Shared03.fact867 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1513 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3195 : Nonempty ℚ := condition140
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1514 : ¬(Finite (sp64)) :=
  propLogic84 _ _ Shared03.fact865 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1515 : Countable (sp64) :=
  propLogic46 _ _ Shared03.fact846 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1516 : FirstCountableTopology (sp64) :=
  propLogic46 _ _ Shared03.fact866 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1517 : SecondCountableTopology (sp64) :=
  propLogic46 _ _ Shared03.fact870 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1518 : BaireSpace (sp64) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1519 : T0Space (sp64) :=
  propLogic46 _ _ Shared03.fact871 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1520 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic15 _ _ fact988 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1521 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3215 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1522 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3214 : Nonempty (CofiniteTopology ℕ) := condition1421
  let : Nonempty (CofiniteTopology ℕ) := h3214
  have h3216 : Nonempty TopologyByExample.NatTopScottSpace := condition1521
  let : Nonempty TopologyByExample.NatTopScottSpace := h3216
  have h3213 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1523 : Nonempty (sp28) := by
  have h3217 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1522
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3217
  have h3212 : Nonempty (sp28) := inferInstance
  exact h3212
private theorem fact1524 : ¬(T1Space (sp9)) :=
  have _h3218 : Nonempty (sp28) := condition1523
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3221 : Nonempty (sp28) := condition1523
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1526 : ¬(T2Space (sp9)) :=
  have _h3224 : Nonempty (sp28) := condition1523
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1527 : TopologyByExample.DSpace (sp9) :=
  propLogic19 _ _ fact993 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic15 _ _ fact994 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic15 _ _ fact995 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact996 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic25 _ _ _ fact997 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic15 _ _ fact998 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic15 _ _ fact999 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1534 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic15 _ _ fact1000 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1535 : CompactSpace (sp9) :=
  propLogic19 _ _ fact1001 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1536 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic15 _ _ fact1002 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1537 : ¬(PrespectralSpace (sp9)) :=
  propLogic15 _ _ fact1003 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic19 _ _ fact1004 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic15 _ _ fact1005 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3253 : Nonempty (sp28) := condition1523
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1541 : ¬(Finite (sp9)) :=
  propLogic15 _ _ fact1007 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1542 : Countable (sp9) :=
  propLogic19 _ _ fact1008 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1543 : FirstCountableTopology (sp9) :=
  propLogic19 _ _ fact1009 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1544 : SecondCountableTopology (sp9) :=
  propLogic19 _ _ fact1010 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1545 : BaireSpace (sp9) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1546 : T0Space (sp9) :=
  propLogic19 _ _ fact1012 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1547 : TopologyByExample.TDSpace (sp30) :=
  propLogic19 _ _ fact1013 («conditional_rule.closed-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1548 : Nonempty (sp56) := by
  have h3271 : Nonempty (CofiniteTopology ℕ) := condition1421
  let : Nonempty (CofiniteTopology ℕ) := h3271
  have h3270 : Nonempty (sp56) := inferInstance
  exact h3270
private theorem fact1549 : ¬(T1Space (sp30)) :=
  have _h3272 : Nonempty (sp56) := condition1548
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3275 : Nonempty (sp56) := condition1548
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1551 : ¬(T2Space (sp30)) :=
  have _h3278 : Nonempty (sp56) := condition1548
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1552 : TopologyByExample.DSpace (sp30) :=
  propLogic19 _ _ fact1018 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic15 _ _ fact1019 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1554 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic15 _ _ fact1020 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic14 _ _ fact1021 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1556 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic25 _ _ _ fact1022 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1557 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic15 _ _ fact1023 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic15 _ _ fact1024 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1559 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic15 _ _ fact1025 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1560 : CompactSpace (sp30) :=
  propLogic19 _ _ fact1026 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1561 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic15 _ _ fact1027 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1562 : ¬(PrespectralSpace (sp30)) :=
  propLogic15 _ _ fact1028 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic19 _ _ fact1029 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic15 _ _ fact1030 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3307 : Nonempty (sp56) := condition1548
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1566 : ¬(Finite (sp30)) :=
  propLogic15 _ _ fact1032 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1567 : Countable (sp30) :=
  propLogic19 _ _ fact1033 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1568 : FirstCountableTopology (sp30) :=
  propLogic19 _ _ fact1034 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1569 : SecondCountableTopology (sp30) :=
  propLogic19 _ _ fact1035 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1570 : BaireSpace (sp30) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1571 : T0Space (sp30) :=
  propLogic19 _ _ fact1037 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1572 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic13 _ _ _ fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1573 : ¬(T1Space (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1039 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1021 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1575 : ¬(T2Space (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1044 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1576 : TopologyByExample.DSpace (sp57) :=
  propLogic18 _ _ _ Shared03.fact1027 fact1151 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1577 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic18 _ _ _ Shared02.fact324 fact1150 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1578 : TopologyByExample.SoberSpace (sp57) :=
  propLogic18 _ _ _ Shared02.fact318 fact1149 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic13 _ _ _ fact1155 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic13 _ _ _ fact1157 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic13 _ _ _ fact1160 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic13 _ _ _ fact1159 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic18 _ _ _ Shared03.fact1011 fact1166 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1584 : ¬(CompactSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1004 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1585 : LocallyCompactSpace (sp57) :=
  propLogic18 _ _ _ Shared03.fact1010 fact1165 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1586 : PrespectralSpace (sp57) :=
  propLogic18 _ _ _ Shared03.fact1008 fact1164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1587 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic18 _ _ _ Shared03.fact1054 fact1172 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1024 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1020 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1590 : ¬(Finite (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1013 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1591 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1592 : Countable (sp57) :=
  propLogic18 _ _ _ Shared03.fact1030 fact1591 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1593 : FirstCountableTopology (sp57) :=
  propLogic18 _ _ _ Shared03.fact1015 fact1179 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1594 : SecondCountableTopology (sp57) :=
  propLogic18 _ _ _ Shared03.fact1031 fact1178 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1595 : BaireSpace (sp57) :=
  propLogic18 _ _ _ Shared03.fact999 fact1182 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1596 : T0Space (sp57) :=
  propLogic18 _ _ _ Shared03.fact1034 fact1148 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1597 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic12 _ _ _ fact1143 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1598 : ¬(T1Space (sp53)) :=
  propLogic27 _ _ _ Shared03.fact140 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact136 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1600 : ¬(T2Space (sp53)) :=
  propLogic27 _ _ _ Shared03.fact141 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1601 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact135 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact138 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1604 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic12 _ _ _ fact1155 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1605 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact137 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1606 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic12 _ _ _ fact1160 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1607 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic12 _ _ _ fact1159 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1608 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic82 _ _ _ fact1166 Shared03.fact127 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : CompactSpace (sp53) :=
  propLogic82 _ _ _ fact1168 Shared03.fact118 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1610 : LocallyCompactSpace (sp53) :=
  propLogic82 _ _ _ fact1165 Shared03.fact126 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : PrespectralSpace (sp53) :=
  propLogic82 _ _ _ fact1164 Shared03.fact119 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic82 _ _ _ fact1172 Shared03.fact117 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact122 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic27 _ _ _ Shared03.fact142 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1615 : ¬(Finite (sp53)) :=
  propLogic27 _ _ _ Shared03.fact133 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1616 : Countable (sp53) :=
  propLogic82 _ _ _ fact1591 Shared03.fact130 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1617 : FirstCountableTopology (sp53) :=
  propLogic82 _ _ _ fact1179 Shared03.fact134 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1618 : SecondCountableTopology (sp53) :=
  propLogic82 _ _ _ fact1178 Shared03.fact129 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1619 : BaireSpace (sp53) :=
  propLogic82 _ _ _ fact1182 Shared03.fact115 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1620 : T0Space (sp53) :=
  propLogic82 _ _ _ fact1148 Shared03.fact128 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1621 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic15 _ _ fact1572 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1622 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3421 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1623 : Nonempty (sp57) := by
  have h3422 : Nonempty TopologyByExample.KhalimskyLine := condition1622
  let : Nonempty TopologyByExample.KhalimskyLine := h3422
  have h3420 : Nonempty (sp57) := inferInstance
  exact h3420
private theorem fact1624 : ¬(T1Space (sp36)) :=
  have _h3423 : Nonempty (sp57) := condition1623
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3426 : Nonempty (sp57) := condition1623
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1626 : ¬(T2Space (sp36)) :=
  have _h3429 : Nonempty (sp57) := condition1623
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1627 : TopologyByExample.DSpace (sp36) :=
  propLogic19 _ _ fact1576 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1628 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic19 _ _ fact1577 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1629 : TopologyByExample.SoberSpace (sp36) :=
  propLogic19 _ _ fact1578 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic15 _ _ fact1579 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic15 _ _ fact1580 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic15 _ _ fact1581 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic15 _ _ fact1582 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic19 _ _ fact1583 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1635 : CompactSpace (sp36) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1636 : LocallyCompactSpace (sp36) :=
  propLogic19 _ _ fact1585 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1637 : PrespectralSpace (sp36) :=
  propLogic19 _ _ fact1586 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic19 _ _ fact1587 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic15 _ _ fact1588 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3458 : Nonempty (sp57) := condition1623
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1641 : ¬(Finite (sp36)) :=
  propLogic15 _ _ fact1590 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1642 : Countable (sp36) :=
  propLogic19 _ _ fact1592 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1643 : FirstCountableTopology (sp36) :=
  propLogic19 _ _ fact1593 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1644 : SecondCountableTopology (sp36) :=
  propLogic19 _ _ fact1594 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1645 : BaireSpace (sp36) :=
  propLogic19 _ _ fact1595 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1646 : T0Space (sp36) :=
  propLogic19 _ _ fact1596 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1647 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1648 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic2 _ _ fact1647 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1649 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1157 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic11 _ _ _ fact1163 fact1649 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1651 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1652 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic32 _ _ _ fact1168 fact1651 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1653 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1654 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1653 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1655 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1647 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic32 _ _ _ fact1654 fact1655 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1657 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1658 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact900 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1659 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact888 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1660 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact1659 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1661 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact891 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1662 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact1661 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1663 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact892 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1664 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h3502 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h3502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1665 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3505 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3506 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3505
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3506
  have h3504 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3505
    let h_nonempty := h3506
    exact (inferInstance))
  exact h3504
private theorem fact1666 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3503 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3507 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic13 _ _ _ Shared02.fact997 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1667 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3510 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3510
  have h3511 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3511
  have h3509 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1668 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3513 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3513
private theorem fact1669 : ¬(TopologyByExample.TDSpace (sp8)) :=
  have _h3512 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3514 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1666 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1670 : ¬(T1Space (sp8)) :=
  have _h3517 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3518 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic27 _ _ _ Shared03.fact644 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1671 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3521 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3522 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic62 _ _ _ Shared01.fact389 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1672 : ¬(T2Space (sp8)) :=
  have _h3525 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3526 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic27 _ _ _ Shared01.fact396 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1673 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3530 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3531 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic13 _ _ _ Shared02.fact979 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1674 : ¬(TopologyByExample.DSpace (sp8)) :=
  have _h3533 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3534 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1673 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1675 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3538 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3539 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic76 _ _ _ _ _ Shared03.fact88 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1676 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  have _h3541 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3542 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic55 _ _ _ _ _ fact1675 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1677 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3546 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3547 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic21 _ _ _ Shared03.fact89 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1678 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  have _h3549 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3550 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1677 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1679 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3554 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3555 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic21 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1680 : ¬(AlexandrovDiscrete (sp8)) :=
  have _h3557 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1679 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1681 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3562 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3563 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic76 _ _ _ _ _ Shared03.fact80 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1682 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  have _h3565 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3566 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic55 _ _ _ _ _ fact1681 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1683 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3570 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3571 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic21 _ _ _ Shared03.fact8 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1684 : ¬(TopologyByExample.BSpace (sp8)) :=
  have _h3573 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3574 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1683 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1685 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3578 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3579 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic21 _ _ _ Shared03.fact7 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1686 : ¬(TopologyByExample.CSpace (sp8)) :=
  have _h3581 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1685 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1687 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ Shared03.fact43 Shared02.fact968 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1688 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic17 _ _ _ fact1687 Shared03.fact547 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1689 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ Shared03.fact27 Shared02.fact961 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1690 : CompactSpace (sp8) :=
  propLogic17 _ _ _ fact1689 Shared03.fact543 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1691 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ Shared03.fact42 Shared02.fact967 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1692 : LocallyCompactSpace (sp8) :=
  propLogic17 _ _ _ fact1691 Shared03.fact532 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1693 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3598 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3599 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic13 _ _ _ Shared02.fact945 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1694 : ¬(PrespectralSpace (sp8)) :=
  have _h3601 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3602 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic12 _ _ _ fact1693 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1695 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  have _h3605 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3606 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic53 _ _ _ _ _ Shared03.fact541 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1696 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  have _h3609 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3610 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic27 _ _ _ Shared03.fact601 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1697 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3613 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3614 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic27 _ _ _ Shared01.fact399 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1698 : ¬(Finite (sp8)) :=
  have _h3617 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3618 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic27 _ _ _ Shared01.fact387 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1699 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ Shared03.fact53 Shared02.fact973 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1700 : Countable (sp8) :=
  propLogic17 _ _ _ fact1699 Shared03.fact549 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1701 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3626 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic23 _ _ Shared03.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1702 : ¬(FirstCountableTopology (sp8)) :=
  have _h3628 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic23 _ _ fact1701 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1703 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3632 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic23 _ _ Shared03.fact84 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1704 : ¬(SecondCountableTopology (sp8)) :=
  have _h3634 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic23 _ _ fact1703 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1705 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3638 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1664
  have _h3639 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1665
  propLogic75 _ _ _ _ _ _ _ Shared03.fact468 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1706 : ¬(BaireSpace (sp8)) :=
  have _h3641 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1667
  have _h3642 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1668
  propLogic52 _ _ _ _ _ _ _ fact1705 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1707 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ _ Shared03.fact102 Shared02.fact1000 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1708 : T0Space (sp8) :=
  propLogic17 _ _ _ fact1707 Shared03.fact560 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1709 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic13 _ _ _ Shared02.fact997 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1710 : ¬(T1Space (sp37)) :=
  propLogic13 _ _ _ Shared00.fact971 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1711 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact788 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1712 : ¬(T2Space (sp37)) :=
  propLogic21 _ _ _ Shared03.fact803 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1713 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic13 _ _ _ Shared02.fact979 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1714 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact88 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1715 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact89 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1716 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic21 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1717 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact80 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1718 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact8 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1719 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact7 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1720 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic18 _ _ _ Shared03.fact43 Shared02.fact968 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1721 : CompactSpace (sp37) :=
  propLogic18 _ _ _ Shared03.fact27 Shared02.fact961 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1722 : LocallyCompactSpace (sp37) :=
  propLogic18 _ _ _ Shared03.fact42 Shared02.fact967 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1723 : ¬(PrespectralSpace (sp37)) :=
  propLogic13 _ _ _ Shared02.fact945 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1724 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic18 _ _ _ Shared02.fact6 Shared01.fact50 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1725 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic13 _ _ _ Shared01.fact72 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1726 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact807 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1727 : ¬(Finite (sp37)) :=
  propLogic21 _ _ _ Shared03.fact62 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1728 : Countable (sp37) :=
  propLogic18 _ _ _ Shared03.fact53 Shared02.fact973 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1729 : ¬(FirstCountableTopology (sp37)) :=
  propLogic21 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1730 : ¬(SecondCountableTopology (sp37)) :=
  propLogic21 _ _ _ Shared03.fact84 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1731 : ¬(BaireSpace (sp37)) :=
  propLogic21 _ _ _ Shared03.fact468 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1732 : T0Space (sp37) :=
  propLogic18 _ _ _ Shared03.fact102 Shared02.fact1000 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1733 : ¬(T1Space (sp15)) :=
  propLogic21 _ _ _ Shared01.fact81 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1734 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic21 _ _ _ Shared01.fact70 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1735 : ¬(T2Space (sp15)) :=
  propLogic21 _ _ _ Shared01.fact82 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1736 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic18 _ _ _ Shared01.fact51 Shared03.fact117 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1737 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic21 _ _ _ Shared01.fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1738 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic21 _ _ _ Shared01.fact84 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1739 : ¬(Finite (sp15)) :=
  propLogic21 _ _ _ Shared01.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1740 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact999 («conditional_rule.sum-t-d» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : ¬(T1Space (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1039 («conditional_rule.sum-t1» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1742 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1021 («conditional_rule.sum-kc-space» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1743 : ¬(T2Space (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1044 («conditional_rule.sum-t2» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1744 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact981 («conditional_rule.sum-d-space» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1745 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact1004 («conditional_rule.sum-well-filtered» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1746 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact996 («conditional_rule.sum-sober» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1747 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ _ Shared02.fact949 («conditional_rule.sum-alexandrov» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1748 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact990 («conditional_rule.sum-scott» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1749 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact951 («conditional_rule.sum-b-space» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1750 : TopologyByExample.CSpace (sp2) :=
  propLogic82 _ _ _ Shared02.fact960 Shared03.fact1026 («conditional_rule.sum-c-space» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1751 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic82 _ _ _ Shared02.fact972 Shared03.fact1011 («conditional_rule.sum-core-compact» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1752 : ¬(CompactSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1004 («conditional_rule.sum-compact» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1753 : LocallyCompactSpace (sp2) :=
  propLogic82 _ _ _ Shared02.fact988 Shared03.fact1010 («conditional_rule.sum-locally-compact» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1754 : ¬(PrespectralSpace (sp2)) :=
  propLogic12 _ _ _ Shared02.fact966 («conditional_rule.sum-compact-open-basis» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1755 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic82 _ _ _ fact1736 Shared03.fact1054 («conditional_rule.sum-coherent» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1756 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1024 («conditional_rule.sum-noetherian» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1757 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1020 («conditional_rule.sum-zero-dimensional» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1758 : ¬(Finite (sp2)) :=
  propLogic27 _ _ _ Shared03.fact1013 («conditional_rule.sum-finite» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1759 : Countable (sp2) :=
  propLogic82 _ _ _ Shared02.fact978 Shared03.fact1030 («conditional_rule.sum-countable» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1760 : FirstCountableTopology (sp2) :=
  propLogic82 _ _ _ Shared02.fact986 Shared03.fact1015 («conditional_rule.sum-first-countable» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1761 : SecondCountableTopology (sp2) :=
  propLogic82 _ _ _ Shared02.fact992 Shared03.fact1031 («conditional_rule.sum-second-countable» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1762 : BaireSpace (sp2) :=
  propLogic82 _ _ _ Shared02.fact954 Shared03.fact999 («conditional_rule.sum-baire» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1763 : T0Space (sp2) :=
  propLogic82 _ _ _ Shared02.fact1002 Shared03.fact1034 («conditional_rule.sum-t0» (X := (sp15)) (Y := (TopologyByExample.KhalimskyLine)))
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
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact857, Shared00.fact860, Shared00.fact850, Shared00.fact861, Shared00.fact846, Shared00.fact862, Shared00.fact855, fact168, fact170, fact172, fact174, Shared00.fact844, fact177, Shared00.fact851, fact180, Shared00.fact840, fact183, fact185, fact187, fact189, Shared00.fact849, fact192, Shared00.fact839⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared00.fact857) (dec_false Shared00.fact860) (dec_false Shared00.fact850) (dec_false Shared00.fact861) (dec_false Shared00.fact846) (dec_false Shared00.fact862) (dec_false Shared00.fact855) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_true Shared00.fact844) (dec_false fact177) (dec_true Shared00.fact851) (dec_false fact180) (dec_false Shared00.fact840) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_true Shared00.fact849) (dec_true fact192) (dec_false Shared00.fact839)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact858, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_true fact279) (dec_true fact280) (dec_false fact281) (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact292, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact293, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact317, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact318, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact318) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_true fact330) (dec_true fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact342, realises354⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_true fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact366, realises368⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact390, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact391, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact391) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact415, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact1170, Shared01.fact850, Shared01.fact845, Shared01.fact851, Shared03.fact412, Shared03.fact454, Shared03.fact455, Shared03.fact1145, Shared03.fact427, Shared03.fact1148, Shared03.fact1155, Shared03.fact1157, Shared03.fact1162, Shared03.fact1156, Shared03.fact1147, Shared02.fact1074, Shared03.fact1168, Shared01.fact852, Shared03.fact1163, Shared03.fact1144, Shared03.fact416, Shared03.fact415, Shared03.fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact1170) (dec_false Shared01.fact850) (dec_false Shared01.fact845) (dec_false Shared01.fact851) (dec_false Shared03.fact412) (dec_false Shared03.fact454) (dec_false Shared03.fact455) (dec_false Shared03.fact1145) (dec_true Shared03.fact427) (dec_false Shared03.fact1148) (dec_true Shared03.fact1155) (dec_true Shared03.fact1157) (dec_false Shared03.fact1162) (dec_true Shared03.fact1156) (dec_false Shared03.fact1147) (dec_true Shared02.fact1074) (dec_false Shared03.fact1168) (dec_false Shared01.fact852) (dec_false Shared03.fact1163) (dec_false Shared03.fact1144) (dec_true Shared03.fact416) (dec_true Shared03.fact415) (dec_false Shared03.fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact453, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact424) (dec_false fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_true fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact439, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact441, fact440, fact443, fact442, fact444, fact445, fact446, fact452, fact453, fact457, fact456, fact458, fact459, fact455, fact460, fact461, fact462, fact463, fact464, fact466, fact467, fact468, fact472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact441) (dec_true fact440) (dec_true fact443) (dec_true fact442) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact452) (dec_false fact453) (dec_false fact457) (dec_false fact456) (dec_false fact458) (dec_false fact459) (dec_false fact455) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_true fact463) (dec_false fact464) (dec_false fact466) (dec_true fact467) (dec_true fact468) (dec_false fact472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact473, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_true fact493) (dec_true fact494) (dec_true fact495) (dec_false fact496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact497, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact498, fact499, fact500, fact501, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact512, fact514, fact516, fact518, fact520, fact522, fact523, fact524, fact526, fact528, fact530, fact531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact512) (dec_false fact514) (dec_false fact516) (dec_false fact518) (dec_false fact520) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact526) (dec_true fact528) (dec_true fact530) (dec_false fact531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact533, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_true fact554) (dec_true fact555) (dec_false fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact557, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_true fact562) (dec_true fact563) (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_true fact577) (dec_true fact578) (dec_true fact579) (dec_false fact580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact581, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact582, fact583, fact584, fact585, fact502, fact587, fact586, fact588, fact589, fact590, fact591, fact511, fact513, fact515, fact517, fact519, fact521, fact592, fact593, fact525, fact527, fact529, fact594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact502) (dec_true fact587) (dec_true fact586) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact511) (dec_false fact513) (dec_false fact515) (dec_false fact517) (dec_false fact519) (dec_false fact521) (dec_false fact592) (dec_false fact593) (dec_true fact525) (dec_true fact527) (dec_true fact529) (dec_false fact594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact532, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact595, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact595) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_true fact616) (dec_true fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact619, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact629, fact631, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact647, fact648, fact649, fact651, fact653, fact655, fact656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_true fact639) (dec_false fact641) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact651) (dec_true fact653) (dec_true fact655) (dec_false fact656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact658, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact659, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact659) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_true fact680) (dec_true fact681) (dec_true fact682) (dec_false fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact684, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact685, fact687, fact688, fact689, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact685) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_true fact707) (dec_true fact708) (dec_false fact709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact710, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact711, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact711) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_false fact734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact735, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact620, fact686, fact736, fact737, fact690, fact738, fact739, fact628, fact630, fact632, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact740, fact741, fact650, fact652, fact654, fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact620) (dec_false fact686) (dec_false fact736) (dec_false fact737) (dec_true fact690) (dec_true fact738) (dec_true fact739) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_false fact634) (dec_false fact636) (dec_true fact638) (dec_false fact640) (dec_false fact642) (dec_false fact644) (dec_false fact646) (dec_false fact740) (dec_false fact741) (dec_true fact650) (dec_true fact652) (dec_true fact654) (dec_false fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact657, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_false fact765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact766, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact790, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_true fact811) (dec_true fact812) (dec_false fact813)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact814, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_false fact837)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact838, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_false fact861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact862, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact886, realises459⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact890, fact899, fact906, fact910, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact930, fact932, fact934, fact935⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact890) (dec_false fact899) (dec_false fact906) (dec_false fact910) (dec_true fact914) (dec_true fact915) (dec_true fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact930) (dec_true fact932) (dec_true fact934) (dec_false fact935)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact936, realises460⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact937, fact938, fact939, fact940, fact942, fact944, fact946, fact947, fact950, fact952, fact954, fact956, fact958, fact960, fact962, fact964, fact966, fact967, fact968, fact971, fact973, fact976, fact978⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact942) (dec_false fact944) (dec_false fact946) (dec_false fact947) (dec_false fact950) (dec_false fact952) (dec_false fact954) (dec_false fact956) (dec_true fact958) (dec_false fact960) (dec_false fact962) (dec_true fact964) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact971) (dec_true fact973) (dec_true fact976) (dec_false fact978)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact980, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact981, fact982, fact983, fact984, fact941, fact943, fact945, fact985, fact949, fact951, fact953, fact955, fact957, fact959, fact961, fact963, fact965, fact986, fact987, fact970, fact972, fact975, fact977⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact941) (dec_false fact943) (dec_false fact945) (dec_false fact985) (dec_false fact949) (dec_false fact951) (dec_false fact953) (dec_false fact955) (dec_true fact957) (dec_false fact959) (dec_false fact961) (dec_true fact963) (dec_false fact965) (dec_false fact986) (dec_false fact987) (dec_true fact970) (dec_true fact972) (dec_true fact975) (dec_false fact977)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact979, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact988, fact989, fact990, fact991, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_true fact1009) (dec_true fact1010) (dec_false fact1011)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1012, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1013, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1013) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_true fact1033) (dec_true fact1034) (dec_true fact1035) (dec_false fact1036)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1037, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1038, fact1039, fact1040, fact1041, fact1042, fact1044, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1044) (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061) (dec_false fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1063, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact96, fact1014, fact1064, fact1065, fact992, fact1043, fact1045, fact104, fact948, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact1066, fact1067, fact969, fact126, fact974, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact96) (dec_false fact1014) (dec_false fact1064) (dec_false fact1065) (dec_true fact992) (dec_true fact1043) (dec_true fact1045) (dec_false fact104) (dec_false fact948) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_true fact113) (dec_false fact115) (dec_false fact117) (dec_true fact119) (dec_false fact121) (dec_false fact1066) (dec_false fact1067) (dec_true fact969) (dec_true fact126) (dec_true fact974) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact131, realises467⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared03.fact868, Shared03.fact863, Shared03.fact851, Shared03.fact849, Shared03.fact864, Shared03.fact872, Shared03.fact861, Shared03.fact841, Shared03.fact869, Shared03.fact843, Shared03.fact842, Shared03.fact862, Shared03.fact853, Shared03.fact840, Shared03.fact854, Shared03.fact852, Shared03.fact867, Shared03.fact873, Shared03.fact865, Shared03.fact846, Shared03.fact866, Shared03.fact870, Shared03.fact850⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared03.fact868) (dec_true Shared03.fact863) (dec_true Shared03.fact851) (dec_true Shared03.fact849) (dec_true Shared03.fact864) (dec_true Shared03.fact872) (dec_true Shared03.fact861) (dec_false Shared03.fact841) (dec_false Shared03.fact869) (dec_false Shared03.fact843) (dec_false Shared03.fact842) (dec_false Shared03.fact862) (dec_false Shared03.fact853) (dec_false Shared03.fact840) (dec_false Shared03.fact854) (dec_true Shared03.fact852) (dec_false Shared03.fact867) (dec_true Shared03.fact873) (dec_false Shared03.fact865) (dec_true Shared03.fact846) (dec_true Shared03.fact866) (dec_true Shared03.fact870) (dec_false Shared03.fact850)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared03.fact871, realises498⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1068, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact1068) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1092, realises676⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1093, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1093) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1117, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact1118, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact1118) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact1142, realises706⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1144, fact1145, fact1146, fact1147, fact1152, fact1153, fact1154, fact1156, fact1158, fact1161, fact1162, fact1167, fact1169, fact1170, fact1171, fact1173, fact1174, fact1175, fact1176, fact1177, fact1180, fact1181, fact1183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1152) (dec_true fact1153) (dec_true fact1154) (dec_false fact1156) (dec_false fact1158) (dec_false fact1161) (dec_false fact1162) (dec_true fact1167) (dec_true fact1169) (dec_true fact1170) (dec_true fact1171) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1180) (dec_false fact1181) (dec_true fact1183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1184, realises867⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_true fact1206) (dec_true fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1208, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1209, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1209) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1233, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1234, fact1236, fact1238, fact1242, fact1235, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1237, fact1253, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1234) (dec_false fact1236) (dec_false fact1238) (dec_false fact1242) (dec_false fact1235) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1237) (dec_false fact1253) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_true fact1260) (dec_true fact1261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1262, realises896⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_true fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283) (dec_true fact1284) (dec_true fact1285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1286, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1287, fact1289, fact1291, fact1295, fact1288, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1290, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1287) (dec_false fact1289) (dec_false fact1291) (dec_false fact1295) (dec_false fact1288) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1290) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1313, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1337, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1338, fact1340, fact1342, fact1346, fact1339, fact1341, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1338) (dec_false fact1340) (dec_false fact1342) (dec_false fact1346) (dec_false fact1339) (dec_false fact1341) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_false fact1357) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1366, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_true fact1389)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1390, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1391, fact1392, fact1394, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1393, fact1410, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1391) (dec_false fact1392) (dec_false fact1394) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1393) (dec_false fact1410) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1419, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1420, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1420) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_true fact1444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1445, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1446, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1446) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1470, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1471, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1471) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_true fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_true fact1492) (dec_true fact1493) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1495, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1519, realises1063⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1520, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1520) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1546, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1547, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1547) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1571, realises1068⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1596, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1620, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1621, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1621) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1646, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact1143, fact1648, fact1650, fact1652, fact1151, fact1150, fact1149, fact1155, fact1157, fact1160, fact1159, fact1166, fact1168, fact1165, fact1164, fact1172, fact1163, fact1656, fact1649, fact1591, fact1179, fact1178, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact1143) (dec_false fact1648) (dec_false fact1650) (dec_false fact1652) (dec_true fact1151) (dec_true fact1150) (dec_true fact1149) (dec_false fact1155) (dec_false fact1157) (dec_false fact1160) (dec_false fact1159) (dec_true fact1166) (dec_true fact1168) (dec_true fact1165) (dec_true fact1164) (dec_true fact1172) (dec_true fact1163) (dec_false fact1656) (dec_false fact1649) (dec_true fact1591) (dec_true fact1179) (dec_true fact1178) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact1148, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact889, fact897, fact905, fact909, fact913, fact912, fact911, fact888, fact1657, fact900, fact1658, fact1660, fact907, fact1659, fact901, fact1662, fact1661, fact904, fact891, fact929, fact931, fact933, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact889) (dec_false fact897) (dec_false fact905) (dec_false fact909) (dec_true fact913) (dec_true fact912) (dec_true fact911) (dec_true fact888) (dec_true fact1657) (dec_true fact900) (dec_true fact1658) (dec_true fact1660) (dec_true fact907) (dec_true fact1659) (dec_true fact901) (dec_true fact1662) (dec_true fact1661) (dec_false fact904) (dec_true fact891) (dec_true fact929) (dec_true fact931) (dec_true fact933) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact887, realises1115⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1669, fact1670, fact1671, fact1672, fact1674, fact1676, fact1678, fact1680, fact1682, fact1684, fact1686, fact1688, fact1690, fact1692, fact1694, fact1695, fact1696, fact1697, fact1698, fact1700, fact1702, fact1704, fact1706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1674) (dec_false fact1676) (dec_false fact1678) (dec_false fact1680) (dec_false fact1682) (dec_false fact1684) (dec_false fact1686) (dec_true fact1688) (dec_true fact1690) (dec_true fact1692) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1700) (dec_false fact1702) (dec_false fact1704) (dec_false fact1706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1708, realises1127⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_true fact1720) (dec_true fact1721) (dec_true fact1722) (dec_false fact1723) (dec_true fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1732, realises1130⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨Shared02.fact999, fact1733, fact1734, fact1735, Shared02.fact981, Shared02.fact1004, Shared02.fact996, Shared02.fact949, Shared02.fact990, Shared02.fact951, Shared02.fact960, Shared02.fact972, Shared02.fact964, Shared02.fact988, Shared02.fact966, fact1736, fact1737, fact1738, fact1739, Shared02.fact978, Shared02.fact986, Shared02.fact992, Shared02.fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false Shared02.fact999) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false Shared02.fact981) (dec_false Shared02.fact1004) (dec_false Shared02.fact996) (dec_false Shared02.fact949) (dec_false Shared02.fact990) (dec_false Shared02.fact951) (dec_true Shared02.fact960) (dec_true Shared02.fact972) (dec_true Shared02.fact964) (dec_true Shared02.fact988) (dec_false Shared02.fact966) (dec_true fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_true Shared02.fact978) (dec_true Shared02.fact986) (dec_true Shared02.fact992) (dec_true Shared02.fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, Shared02.fact1002, realises1134⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_true fact1751) (dec_false fact1752) (dec_true fact1753) (dec_false fact1754) (dec_true fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_true fact1759) (dec_true fact1760) (dec_true fact1761) (dec_true fact1762)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1763, realises1151⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
