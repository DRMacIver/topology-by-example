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
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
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
  propLogic23 _ _ _ Shared03.fact941 Shared01.fact897 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp32)) :=
  propLogic17 _ _ _ Shared01.fact903 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact887 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp32)) :=
  propLogic17 _ _ _ Shared01.fact904 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp32) :=
  propLogic23 _ _ _ Shared03.fact933 Shared01.fact884 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact905 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact893 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic17 _ _ _ Shared01.fact868 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact891 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact869 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact871 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp32)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp32)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact873 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact890 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact906 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp32)) :=
  propLogic17 _ _ _ Shared01.fact885 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : Countable (sp32) :=
  propLogic23 _ _ _ Shared03.fact31 Shared01.fact882 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp32)) :=
  propLogic17 _ _ _ Shared01.fact886 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp32)) :=
  propLogic17 _ _ _ Shared01.fact892 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp32)) :=
  propLogic17 _ _ _ Shared01.fact870 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp32) :=
  propLogic23 _ _ _ Shared03.fact944 Shared01.fact898 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact941 Shared00.fact503 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(T1Space (sp31)) :=
  propLogic17 _ _ _ Shared00.fact504 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic17 _ _ _ Shared00.fact501 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(T2Space (sp31)) :=
  propLogic17 _ _ _ Shared00.fact507 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact200 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact250 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic17 _ _ _ Shared03.fact145 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact222 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact150 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic17 _ _ _ Shared03.fact154 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(CompactSpace (sp31)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp31)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic23 _ _ _ Shared03.fact957 Shared02.fact49 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic13 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic17 _ _ _ Shared00.fact510 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(Finite (sp31)) :=
  propLogic17 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : Countable (sp31) :=
  propLogic23 _ _ _ Shared03.fact31 Shared03.fact196 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp31)) :=
  propLogic17 _ _ _ Shared03.fact207 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp31)) :=
  propLogic17 _ _ _ Shared03.fact226 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(BaireSpace (sp31)) :=
  propLogic17 _ _ _ Shared00.fact492 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : T0Space (sp31) :=
  propLogic23 _ _ _ Shared03.fact944 Shared03.fact245 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact941 Shared03.fact463 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(T1Space (sp35)) :=
  propLogic16 _ _ _ Shared03.fact465 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact457 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(T2Space (sp35)) :=
  propLogic16 _ _ _ Shared03.fact466 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : TopologyByExample.DSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact933 Shared03.fact454 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact467 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact461 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic16 _ _ _ Shared03.fact443 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact459 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact444 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact447 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(CompactSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : ¬(PrespectralSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic22 _ _ _ Shared03.fact957 Shared03.fact449 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact468 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(Finite (sp35)) :=
  propLogic16 _ _ _ Shared03.fact455 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : Countable (sp35) :=
  propLogic22 _ _ _ Shared03.fact31 Shared03.fact452 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(FirstCountableTopology (sp35)) :=
  propLogic16 _ _ _ Shared03.fact456 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(SecondCountableTopology (sp35)) :=
  propLogic16 _ _ _ Shared03.fact460 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(BaireSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact446 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : T0Space (sp35) :=
  propLogic22 _ _ _ Shared03.fact944 Shared03.fact464 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : TopologyByExample.TDSpace (sp58) :=
  propLogic22 _ _ _ Shared03.fact941 Shared03.fact462 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact73 : T1Space (sp58) :=
  propLogic22 _ _ _ Shared03.fact932 Shared03.fact242 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic16 _ _ _ Shared02.fact471 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact75 : ¬(T2Space (sp58)) :=
  propLogic16 _ _ _ Shared02.fact481 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact76 : TopologyByExample.DSpace (sp58) :=
  propLogic22 _ _ _ Shared03.fact933 Shared03.fact453 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact77 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic16 _ _ _ Shared03.fact229 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic16 _ _ _ Shared03.fact230 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact79 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic16 _ _ _ Shared03.fact142 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic16 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic16 _ _ _ Shared03.fact149 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic16 _ _ _ Shared03.fact148 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact83 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(CompactSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact85 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(PrespectralSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic22 _ _ _ Shared03.fact957 Shared03.fact448 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic16 _ _ _ Shared02.fact485 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(Finite (sp58)) :=
  propLogic16 _ _ _ Shared03.fact203 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : Countable (sp58) :=
  propLogic22 _ _ _ Shared03.fact31 Shared03.fact194 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(FirstCountableTopology (sp58)) :=
  propLogic16 _ _ _ Shared03.fact141 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(SecondCountableTopology (sp58)) :=
  propLogic16 _ _ _ Shared03.fact225 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : ¬(BaireSpace (sp58)) :=
  propLogic16 _ _ _ Shared03.fact445 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : T0Space (sp58) :=
  propLogic22 _ _ _ Shared03.fact944 Shared03.fact243 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : TopologyByExample.TDSpace (sp65) :=
  propLogic9 _ _ Shared03.fact941 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact97 : TopologyByExample.TDSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact643 fact96 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact98 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact99 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact682 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact100 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ Shared03.fact693 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact101 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact621 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact102 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact640 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact103 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact641 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact104 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic7 _ _ Shared03.fact953 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact105 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic25 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact106 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact678 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact107 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact955 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic25 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact954 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic25 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact965 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic25 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact113 : CompactSpace (sp65) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact114 : CompactSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact608 fact113 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact115 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact919 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact116 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic25 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact117 : ¬(PrespectralSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact959 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact118 : ¬(PrespectralSpace (sp34)) :=
  propLogic25 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact119 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic9 _ _ Shared03.fact957 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact120 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic62 _ _ _ Shared00.fact186 fact119 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact121 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact967 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic25 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic15 _ _ _ Shared03.fact701 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact124 : ¬(Finite (sp34)) :=
  propLogic15 _ _ _ Shared03.fact679 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact125 : ¬(Countable (sp34)) :=
  propLogic15 _ _ _ Shared03.fact675 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact126 : FirstCountableTopology (sp65) :=
  propLogic9 _ _ Shared03.fact33 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact127 : FirstCountableTopology (sp34) :=
  propLogic62 _ _ _ Shared03.fact625 fact126 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact128 : ¬(SecondCountableTopology (sp34)) :=
  propLogic15 _ _ _ Shared03.fact637 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact129 : ¬(BaireSpace (sp65)) :=
  propLogic7 _ _ Shared03.fact920 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact130 : ¬(BaireSpace (sp34)) :=
  propLogic25 _ _ _ fact129 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact131 : T0Space (sp65) :=
  propLogic9 _ _ Shared03.fact944 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact132 : T0Space (sp34) :=
  propLogic62 _ _ _ Shared03.fact639 fact131 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp65)))
private theorem fact133 : TopologyByExample.TDSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact941 Shared03.fact312 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact134 : T1Space (sp67) :=
  propLogic63 _ _ _ Shared03.fact932 Shared03.fact303 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact135 : T2Space (sp67) :=
  propLogic63 _ _ _ Shared03.fact52 Shared03.fact292 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact136 : TopologyByExample.KCSpace (sp67) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp67)))
private theorem fact137 : TopologyByExample.DSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact933 Shared03.fact304 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact138 : TopologyByExample.SoberSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact938 Shared03.fact310 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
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
  propLogic74 _ _ _ Shared03.fact953 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact143 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h290 : Nonempty ℚ := condition140
  have _h291 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic127 _ _ _ _ _ Shared03.fact968 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact144 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h294 : Nonempty ℚ := condition140
  have _h295 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic74 _ _ _ Shared03.fact955 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact145 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h298 : Nonempty ℚ := condition140
  have _h299 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic74 _ _ _ Shared03.fact954 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact146 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h302 : Nonempty ℚ := condition140
  have _h303 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic74 _ _ _ Shared03.fact965 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact147 : ¬(CompactSpace (sp67)) :=
  have _h306 : Nonempty ℚ := condition140
  have _h307 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact296 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact148 : ¬(LocallyCompactSpace (sp67)) :=
  have _h310 : Nonempty ℚ := condition140
  have _h311 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic129 _ _ _ Shared03.fact919 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact149 : ¬(PrespectralSpace (sp67)) :=
  have _h314 : Nonempty ℚ := condition140
  have _h315 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic74 _ _ _ Shared03.fact959 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact150 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic0 _ _ fact136 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp67)))
private theorem fact151 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h320 : Nonempty ℚ := condition140
  have _h321 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact306 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact152 : ZeroDimensionalSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact970 Shared03.fact285 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact153 : ¬(Finite (sp67)) :=
  have _h326 : Nonempty ℚ := condition140
  have _h327 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact295 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact154 : ¬(Countable (sp67)) :=
  have _h330 : Nonempty ℚ := condition140
  have _h331 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic128 _ _ _ Shared03.fact302 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact155 : FirstCountableTopology (sp67) :=
  propLogic63 _ _ _ Shared03.fact33 Shared03.fact305 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact156 : ¬(SecondCountableTopology (sp67)) :=
  have _h336 : Nonempty ℚ := condition140
  propLogic14 _ _ Shared03.fact309 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact157 : ¬(BaireSpace (sp67)) :=
  have _h339 : Nonempty ℚ := condition140
  have _h340 : Nonempty (WithDiscreteTopology ℝ) := condition141
  propLogic130 _ _ _ _ _ _ _ Shared03.fact920 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact158 : T0Space (sp67) :=
  propLogic63 _ _ _ Shared03.fact944 Shared03.fact311 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact159 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact778 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp42)))
private theorem fact160 : ¬(T1Space (sp38)) :=
  propLogic17 _ _ _ Shared00.fact781 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp42)))
private theorem fact161 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact774 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact162 : ¬(T2Space (sp38)) :=
  propLogic17 _ _ _ Shared00.fact782 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp42)))
private theorem fact163 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact772 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact164 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact783 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp42)))
private theorem fact165 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact776 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp42)))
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
  propLogic16 _ _ _ Shared03.fact592 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic17 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp42)))
private theorem fact170 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h368 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic60 _ _ _ _ _ Shared03.fact634 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic17 _ _ _ fact170 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp42)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h374 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic16 _ _ _ Shared03.fact597 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic17 _ _ _ fact172 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h380 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h381 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic16 _ _ _ Shared03.fact596 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic17 _ _ _ fact174 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp42)))
private theorem fact176 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact177 : ¬(CompactSpace (sp42)) :=
  have _h388 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h389 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic20 _ _ _ Shared03.fact978 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(CompactSpace (sp38)) :=
  propLogic17 _ _ _ fact177 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact179 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp42)))
private theorem fact180 : ¬(PrespectralSpace (sp42)) :=
  have _h396 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h397 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic20 _ _ _ Shared03.fact973 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(PrespectralSpace (sp38)) :=
  propLogic17 _ _ _ fact180 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp42)))
private theorem fact182 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact767 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp42)))
private theorem fact183 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h404 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h405 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic16 _ _ _ Shared03.fact632 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic17 _ _ _ fact183 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp42)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h410 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic16 _ _ _ Shared03.fact590 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic17 _ _ _ fact185 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp42)))
private theorem fact187 : ¬(Finite (sp42)) :=
  have _h416 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h417 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic16 _ _ _ Shared03.fact623 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact188 : ¬(Finite (sp38)) :=
  propLogic17 _ _ _ fact187 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp42)))
private theorem fact189 : ¬(Countable (sp42)) :=
  have _h422 : Nonempty TopologyByExample.RealScottSpace := condition166
  have _h423 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition167
  propLogic16 _ _ _ Shared03.fact619 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact190 : ¬(Countable (sp38)) :=
  propLogic17 _ _ _ fact189 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact191 : FirstCountableTopology (sp38) :=
  propLogic23 _ _ _ Shared03.fact33 Shared00.fact773 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact192 : SecondCountableTopology (sp42) :=
  propLogic42 _ _ _ Shared03.fact476 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact193 : SecondCountableTopology (sp38) :=
  propLogic23 _ _ _ Shared03.fact34 fact192 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp42)))
private theorem fact194 : ¬(BaireSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact766 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp42)))
private theorem fact195 : T0Space (sp38) :=
  propLogic23 _ _ _ Shared03.fact944 Shared00.fact779 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp42)))
private theorem fact196 : TopologyByExample.TDSpace (sp24) :=
  propLogic22 _ _ _ Shared03.fact941 Shared01.fact478 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact197 : ¬(T1Space (sp24)) :=
  propLogic16 _ _ _ Shared01.fact482 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact198 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact465 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact199 : ¬(T2Space (sp24)) :=
  propLogic16 _ _ _ Shared01.fact483 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact200 : TopologyByExample.DSpace (sp24) :=
  propLogic22 _ _ _ Shared03.fact933 Shared01.fact456 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact201 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact485 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact202 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact475 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact203 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic16 _ _ _ Shared01.fact439 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact204 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact471 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact205 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact443 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact206 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact447 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact207 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact208 : ¬(CompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact209 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact210 : ¬(PrespectralSpace (sp24)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact211 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact450 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact468 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact486 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact214 : ¬(Finite (sp24)) :=
  propLogic16 _ _ _ Shared01.fact459 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact215 : ¬(Countable (sp24)) :=
  propLogic16 _ _ _ Shared01.fact453 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact216 : FirstCountableTopology (sp24) :=
  propLogic22 _ _ _ Shared03.fact33 Shared01.fact463 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact217 : SecondCountableTopology (sp24) :=
  propLogic22 _ _ _ Shared03.fact34 Shared01.fact473 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact218 : ¬(BaireSpace (sp24)) :=
  propLogic16 _ _ _ Shared01.fact445 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact219 : T0Space (sp24) :=
  propLogic22 _ _ _ Shared03.fact944 Shared01.fact481 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact220 : TopologyByExample.TDSpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact941 Shared01.fact477 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : T1Space (sp48) :=
  propLogic23 _ _ _ Shared03.fact932 Shared01.fact700 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact698 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(T2Space (sp48)) :=
  propLogic17 _ _ _ Shared01.fact702 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : TopologyByExample.DSpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact933 Shared01.fact455 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact484 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact474 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic17 _ _ _ Shared01.fact438 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact470 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact442 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact446 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(CompactSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(PrespectralSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact449 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact467 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact703 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(Finite (sp48)) :=
  propLogic17 _ _ _ Shared01.fact458 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(Countable (sp48)) :=
  propLogic17 _ _ _ Shared01.fact452 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : FirstCountableTopology (sp48) :=
  propLogic23 _ _ _ Shared03.fact33 Shared01.fact462 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : SecondCountableTopology (sp48) :=
  propLogic23 _ _ _ Shared03.fact34 Shared01.fact472 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(BaireSpace (sp48)) :=
  propLogic17 _ _ _ Shared01.fact444 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : T0Space (sp48) :=
  propLogic23 _ _ _ Shared03.fact944 Shared01.fact480 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ fact159 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition245 : Nonempty (sp38) := by
  have h536 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h536
  have h535 : Nonempty (sp38) := inferInstance
  exact h535
private theorem fact246 : ¬(T1Space (sp14)) :=
  have _h537 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact247 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h540 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact248 : ¬(T2Space (sp14)) :=
  have _h543 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact249 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic18 _ _ fact163 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact250 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ fact164 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact251 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ fact165 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact252 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic18 _ _ fact169 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact253 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic18 _ _ fact171 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact254 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ fact173 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact255 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ fact175 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact256 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic18 _ _ fact176 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact257 : CompactSpace (sp14) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact258 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic18 _ _ fact179 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact259 : ¬(PrespectralSpace (sp14)) :=
  propLogic18 _ _ fact181 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic18 _ _ fact182 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact261 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic18 _ _ fact184 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact262 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h572 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact263 : ¬(Finite (sp14)) :=
  propLogic18 _ _ fact188 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact264 : ¬(Countable (sp14)) :=
  propLogic18 _ _ fact190 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact265 : FirstCountableTopology (sp14) :=
  propLogic24 _ _ fact191 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact266 : SecondCountableTopology (sp14) :=
  propLogic24 _ _ fact193 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact267 : ¬(BaireSpace (sp14)) :=
  propLogic18 _ _ fact194 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact268 : T0Space (sp14) :=
  propLogic24 _ _ fact195 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact269 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact984 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact270 : ¬(T1Space (sp50)) :=
  propLogic16 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact271 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic16 _ _ _ Shared03.fact843 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact272 : ¬(T2Space (sp50)) :=
  propLogic16 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact273 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact274 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact275 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact499 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact276 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic20 _ _ _ Shared03.fact972 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact277 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic22 _ _ _ Shared03.fact484 Shared03.fact488 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact278 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact974 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact279 : TopologyByExample.CSpace (sp50) :=
  propLogic22 _ _ _ Shared03.fact976 Shared03.fact486 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact280 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic22 _ _ _ Shared03.fact980 Shared03.fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact281 : ¬(CompactSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact978 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact282 : LocallyCompactSpace (sp50) :=
  propLogic22 _ _ _ Shared03.fact979 Shared03.fact175 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact283 : ¬(PrespectralSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact973 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic16 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact285 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic16 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact286 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic16 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact287 : ¬(Finite (sp50)) :=
  propLogic16 _ _ _ Shared02.fact723 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact288 : ¬(Countable (sp50)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact289 : FirstCountableTopology (sp50) :=
  propLogic22 _ _ _ Shared03.fact477 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact290 : SecondCountableTopology (sp50) :=
  propLogic22 _ _ _ Shared03.fact476 Shared03.fact493 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact291 : ¬(BaireSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact292 : T0Space (sp50) :=
  propLogic22 _ _ _ Shared03.fact497 Shared03.fact239 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact293 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ Shared00.fact778 («conditional_rule.open-extension-t-d» (X := (sp42)))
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
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h643 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact297 : ¬(T2Space (sp20)) :=
  have _h646 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact298 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic18 _ _ Shared00.fact772 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact299 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ Shared00.fact783 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ Shared00.fact776 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ fact168 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact302 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic18 _ _ fact170 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact172 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact174 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact305 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic24 _ _ Shared00.fact771 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact306 : CompactSpace (sp20) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact307 : LocallyCompactSpace (sp20) :=
  propLogic24 _ _ Shared00.fact775 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact308 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact180 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact309 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ Shared00.fact767 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact183 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h675 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact312 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact187 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact313 : ¬(Countable (sp20)) :=
  propLogic18 _ _ fact189 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact314 : FirstCountableTopology (sp20) :=
  propLogic24 _ _ Shared00.fact773 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact315 : SecondCountableTopology (sp20) :=
  propLogic24 _ _ fact192 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact316 : ¬(BaireSpace (sp20)) :=
  propLogic18 _ _ Shared00.fact766 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact317 : T0Space (sp20) :=
  propLogic24 _ _ Shared00.fact779 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact318 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic18 _ _ fact269 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty (sp50) := by
  have h693 : Nonempty TopologyByExample.RealScottSpace := condition166
  let : Nonempty TopologyByExample.RealScottSpace := h693
  have h692 : Nonempty (sp50) := inferInstance
  exact h692
private theorem fact320 : ¬(T1Space (sp26)) :=
  have _h694 : Nonempty (sp50) := condition319
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h697 : Nonempty (sp50) := condition319
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact322 : ¬(T2Space (sp26)) :=
  have _h700 : Nonempty (sp50) := condition319
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact323 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic18 _ _ fact273 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic18 _ _ fact274 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic18 _ _ fact275 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ fact276 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact327 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic24 _ _ fact277 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ fact278 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact329 : TopologyByExample.CSpace (sp26) :=
  propLogic24 _ _ fact279 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact330 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic24 _ _ fact280 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact331 : CompactSpace (sp26) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact332 : LocallyCompactSpace (sp26) :=
  propLogic24 _ _ fact282 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact333 : ¬(PrespectralSpace (sp26)) :=
  propLogic18 _ _ fact283 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic18 _ _ fact284 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact335 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ fact285 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h729 : Nonempty (sp50) := condition319
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact337 : ¬(Finite (sp26)) :=
  propLogic18 _ _ fact287 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact338 : ¬(Countable (sp26)) :=
  propLogic18 _ _ fact288 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact339 : FirstCountableTopology (sp26) :=
  propLogic24 _ _ fact289 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact340 : SecondCountableTopology (sp26) :=
  propLogic24 _ _ fact290 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact341 : ¬(BaireSpace (sp26)) :=
  propLogic18 _ _ fact291 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact342 : T0Space (sp26) :=
  propLogic24 _ _ fact292 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact343 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic16 _ _ _ Shared03.fact1268 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact344 : ¬(T1Space (sp1)) :=
  propLogic20 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact345 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic20 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact346 : ¬(T2Space (sp1)) :=
  propLogic20 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact347 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact348 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic20 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact349 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic20 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact350 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic16 _ _ _ Shared03.fact1237 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact351 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic22 _ _ _ Shared03.fact1060 Shared03.fact1262 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic16 _ _ _ Shared03.fact1238 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact353 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic16 _ _ _ Shared03.fact1244 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact354 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic22 _ _ _ Shared03.fact187 Shared03.fact1250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact355 : CompactSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact719 Shared02.fact712 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact356 : CompactSpace (sp1) :=
  propLogic22 _ _ _ Shared03.fact170 fact355 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact357 : LocallyCompactSpace (sp1) :=
  propLogic22 _ _ _ Shared03.fact186 Shared03.fact1259 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact358 : PrespectralSpace (sp1) :=
  propLogic22 _ _ _ Shared03.fact1037 Shared03.fact1248 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact359 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic16 _ _ _ Shared03.fact1246 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact360 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ _ Shared02.fact732 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact361 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic16 _ _ _ fact360 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact362 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic20 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact363 : ¬(Finite (sp1)) :=
  propLogic20 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact364 : ¬(Countable (sp1)) :=
  propLogic16 _ _ _ Shared03.fact1252 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact365 : FirstCountableTopology (sp1) :=
  propLogic22 _ _ _ Shared03.fact1046 Shared03.fact1257 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact366 : SecondCountableTopology (sp1) :=
  propLogic22 _ _ _ Shared03.fact1064 Shared03.fact1264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact367 : ¬(BaireSpace (sp1)) :=
  propLogic20 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact368 : T0Space (sp1) :=
  propLogic22 _ _ _ Shared03.fact244 Shared03.fact1270 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp13)))
private theorem fact369 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact984 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact370 : ¬(T1Space (sp60)) :=
  propLogic16 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact371 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact982 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact372 : ¬(T2Space (sp60)) :=
  propLogic16 _ _ _ Shared03.fact986 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact373 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact374 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact498 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact375 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact499 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact376 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic20 _ _ _ Shared03.fact953 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact377 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact378 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact379 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact380 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact381 : ¬(CompactSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact382 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact383 : ¬(PrespectralSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact384 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic22 _ _ _ Shared03.fact957 Shared03.fact977 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact385 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact987 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact387 : ¬(Finite (sp60)) :=
  propLogic20 _ _ _ Shared03.fact966 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact388 : ¬(Countable (sp60)) :=
  propLogic16 _ _ _ Shared03.fact971 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact389 : FirstCountableTopology (sp60) :=
  propLogic22 _ _ _ Shared03.fact33 Shared03.fact477 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact390 : SecondCountableTopology (sp60) :=
  propLogic22 _ _ _ Shared03.fact34 Shared03.fact476 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact391 : ¬(BaireSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact920 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact392 : T0Space (sp60) :=
  propLogic22 _ _ _ Shared03.fact944 Shared03.fact497 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact393 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic18 _ _ fact369 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition394 : Nonempty (sp60) := by
  have h847 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h847
  have h846 : Nonempty (sp60) := inferInstance
  exact h846
private theorem fact395 : ¬(T1Space (sp46)) :=
  have _h848 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h851 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact397 : ¬(T2Space (sp46)) :=
  have _h854 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact398 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic18 _ _ fact373 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic18 _ _ fact374 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic18 _ _ fact375 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic18 _ _ fact376 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic18 _ _ fact377 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic18 _ _ fact378 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact404 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic18 _ _ fact379 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact405 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic18 _ _ fact380 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact406 : CompactSpace (sp46) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact407 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic18 _ _ fact382 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact408 : ¬(PrespectralSpace (sp46)) :=
  propLogic18 _ _ fact383 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact409 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic24 _ _ fact384 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic18 _ _ fact385 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h883 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact412 : ¬(Finite (sp46)) :=
  propLogic18 _ _ fact387 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact413 : ¬(Countable (sp46)) :=
  propLogic18 _ _ fact388 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact414 : FirstCountableTopology (sp46) :=
  propLogic24 _ _ fact389 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact415 : SecondCountableTopology (sp46) :=
  propLogic24 _ _ fact390 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact416 : ¬(BaireSpace (sp46)) :=
  propLogic18 _ _ fact391 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact417 : T0Space (sp46) :=
  propLogic24 _ _ fact392 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact984 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact419 : ¬(T1Space (sp52)) :=
  have _h900 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact420 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h903 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact421 : ¬(T2Space (sp52)) :=
  have _h906 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact422 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact473 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact423 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact498 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact424 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact499 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact425 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic7 _ _ Shared03.fact972 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact426 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic9 _ _ Shared03.fact484 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact427 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact974 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact428 : TopologyByExample.CSpace (sp52) :=
  propLogic9 _ _ Shared03.fact976 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact429 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic9 _ _ Shared03.fact980 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact430 : CompactSpace (sp52) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact431 : LocallyCompactSpace (sp52) :=
  propLogic9 _ _ Shared03.fact979 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact432 : ¬(PrespectralSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact973 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact433 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic9 _ _ Shared03.fact977 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact983 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h935 : Nonempty TopologyByExample.RealScottSpace := condition166
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact436 : ¬(Finite (sp52)) :=
  propLogic7 _ _ Shared03.fact981 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact437 : ¬(Countable (sp52)) :=
  propLogic7 _ _ Shared03.fact971 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact438 : FirstCountableTopology (sp52) :=
  propLogic9 _ _ Shared03.fact477 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact439 : SecondCountableTopology (sp52) :=
  propLogic9 _ _ Shared03.fact476 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact440 : ¬(BaireSpace (sp52)) :=
  propLogic7 _ _ Shared03.fact975 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact441 : T0Space (sp52) :=
  propLogic9 _ _ Shared03.fact497 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact442 : T1Space (ℕ → ℚ) :=
  propLogic9 _ _ Shared03.fact932 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact443 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact444 : T2Space (ℕ → ℚ) :=
  propLogic9 _ _ Shared03.fact52 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact445 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact446 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact442 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact447 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact445 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact448 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact449 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact450 : ¬(Subsingleton ℚ) :=
  have _h968 : Nonempty ℚ := condition140
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact451 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic6 _ _ _ Shared03.fact31 fact450 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact452 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic32 _ _ _ Shared03.fact52 fact451 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact453 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic81 _ _ _ fact452 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact454 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact455 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic32 _ _ _ fact443 fact454 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact456 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared03.fact958 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact457 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact456 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact458 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact459 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact458 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact460 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic12 _ _ _ fact448 fact457 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact461 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic7 _ _ Shared03.fact958 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact462 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact463 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic0 _ _ fact445 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact464 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact465 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic9 _ _ Shared03.fact970 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact466 : ¬(Finite (ℕ → ℚ)) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact467 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared03.fact958 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact468 : ¬(Countable (ℕ → ℚ)) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact469 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic9 _ _ Shared03.fact33 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact470 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic9 _ _ Shared03.fact34 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact471 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic51 _ _ _ _ Shared03.fact31 Shared03.fact932 fact449 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact472 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic5 _ _ fact471 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition473 : Nonempty (ℕ → ℚ) := by
  have h1011 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1011
private theorem fact474 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1012 : Nonempty (ℕ → ℚ) := condition473
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact475 : T0Space (ℕ → ℚ) :=
  propLogic9 _ _ Shared03.fact944 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact476 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1179 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact477 : ¬(T1Space (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1182 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact478 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1168 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact479 : ¬(T2Space (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1183 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact480 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1165 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1177 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact483 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic13 _ _ _ Shared03.fact953 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact484 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact485 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact486 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact487 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact488 : ¬(CompactSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact489 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact490 : ¬(PrespectralSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact491 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1156 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact492 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact493 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic17 _ _ _ Shared02.fact1185 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact494 : ¬(Finite (sp16)) :=
  propLogic13 _ _ _ Shared03.fact966 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact495 : Countable (sp16) :=
  propLogic23 _ _ _ Shared03.fact31 Shared02.fact1164 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact496 : FirstCountableTopology (sp16) :=
  propLogic23 _ _ _ Shared03.fact33 Shared02.fact1167 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact497 : SecondCountableTopology (sp16) :=
  propLogic23 _ _ _ Shared03.fact34 Shared02.fact1176 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact498 : ¬(BaireSpace (sp16)) :=
  propLogic13 _ _ _ Shared03.fact920 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact499 : T0Space (sp16) :=
  propLogic23 _ _ _ Shared03.fact944 Shared02.fact1181 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact500 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact616 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(T1Space (sp25)) :=
  propLogic16 _ _ _ Shared02.fact620 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact609 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(T2Space (sp25)) :=
  propLogic16 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : TopologyByExample.DSpace (sp61) :=
  propLogic21 _ _ _ Shared03.fact487 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact505 : TopologyByExample.DSpace (sp25) :=
  propLogic22 _ _ _ fact504 Shared02.fact600 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact615 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic16 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact613 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact582 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact588 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1090 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1090
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1091 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1092 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact965 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact514 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic20 _ _ _ fact513 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(CompactSpace (sp61)) :=
  have _h1097 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1098 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact958 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact516 : ¬(CompactSpace (sp25)) :=
  propLogic20 _ _ _ fact515 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1103 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1104 : Nonempty ℚ := condition140
  propLogic83 _ _ _ Shared03.fact919 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact518 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic20 _ _ _ fact517 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(PrespectralSpace (sp61)) :=
  have _h1109 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1110 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact959 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact520 : ¬(PrespectralSpace (sp25)) :=
  propLogic20 _ _ _ fact519 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1115 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1116 : Nonempty ℚ := condition140
  propLogic44 _ _ _ _ _ Shared03.fact157 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic20 _ _ _ fact521 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1121 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1122 : Nonempty ℚ := condition140
  propLogic15 _ _ _ Shared03.fact217 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic20 _ _ _ fact523 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact626 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(Finite (sp25)) :=
  propLogic16 _ _ _ Shared02.fact604 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : Countable (sp61) :=
  propLogic21 _ _ _ Shared03.fact191 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact528 : Countable (sp25) :=
  propLogic22 _ _ _ fact527 Shared02.fact599 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : FirstCountableTopology (sp61) :=
  propLogic21 _ _ _ Shared03.fact478 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact530 : FirstCountableTopology (sp25) :=
  propLogic22 _ _ _ fact529 Shared02.fact607 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : SecondCountableTopology (sp61) :=
  propLogic21 _ _ _ Shared03.fact493 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact532 : SecondCountableTopology (sp25) :=
  propLogic22 _ _ _ fact531 Shared02.fact614 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(BaireSpace (sp25)) :=
  propLogic16 _ _ _ Shared02.fact587 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : T0Space (sp61) :=
  propLogic21 _ _ _ Shared03.fact239 Shared03.fact944 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact535 : T0Space (sp25) :=
  propLogic22 _ _ _ fact534 Shared02.fact618 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : TopologyByExample.TDSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact941 Shared03.fact778 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact537 : ¬(T1Space (sp43)) :=
  propLogic17 _ _ _ Shared03.fact782 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact538 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact769 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact539 : ¬(T2Space (sp43)) :=
  propLogic17 _ _ _ Shared03.fact784 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact540 : TopologyByExample.DSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact933 Shared03.fact760 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact541 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact542 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact777 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact543 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic17 _ _ _ Shared03.fact737 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact775 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact744 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact750 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : ¬(CompactSpace (sp43)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact550 : ¬(PrespectralSpace (sp43)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact551 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact751 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact772 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact788 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact554 : ¬(Finite (sp43)) :=
  propLogic17 _ _ _ Shared03.fact764 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact555 : Countable (sp43) :=
  propLogic23 _ _ _ Shared03.fact31 Shared03.fact759 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact556 : FirstCountableTopology (sp43) :=
  propLogic23 _ _ _ Shared03.fact33 Shared03.fact767 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact557 : SecondCountableTopology (sp43) :=
  propLogic23 _ _ _ Shared03.fact34 Shared03.fact776 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact558 : ¬(BaireSpace (sp43)) :=
  propLogic17 _ _ _ Shared03.fact749 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact559 : T0Space (sp43) :=
  propLogic23 _ _ _ Shared03.fact944 Shared03.fact780 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact560 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic17 _ _ _ Shared03.fact235 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(T1Space (sp41)) :=
  propLogic17 _ _ _ Shared03.fact876 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic17 _ _ _ Shared03.fact872 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(T2Space (sp41)) :=
  propLogic17 _ _ _ Shared03.fact877 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : TopologyByExample.DSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact933 Shared03.fact869 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact969 Shared03.fact878 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : TopologyByExample.SoberSpace (sp41) :=
  propLogic23 _ _ _ Shared03.fact938 Shared03.fact875 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic17 _ _ _ Shared03.fact864 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(CompactSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(PrespectralSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic17 _ _ _ Shared03.fact160 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic17 _ _ _ Shared03.fact218 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic17 _ _ _ Shared03.fact879 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(Finite (sp41)) :=
  propLogic17 _ _ _ Shared03.fact870 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : Countable (sp41) :=
  propLogic23 _ _ _ Shared03.fact31 Shared03.fact193 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : FirstCountableTopology (sp41) :=
  propLogic23 _ _ _ Shared03.fact33 Shared03.fact871 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : SecondCountableTopology (sp41) :=
  propLogic23 _ _ _ Shared03.fact34 Shared03.fact874 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(BaireSpace (sp41)) :=
  propLogic13 _ _ _ Shared03.fact920 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : T0Space (sp41) :=
  propLogic23 _ _ _ Shared03.fact944 Shared03.fact241 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : TopologyByExample.TDSpace (sp61) :=
  propLogic21 _ _ _ Shared01.fact896 Shared03.fact941 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact585 : ¬(T1Space (sp61)) :=
  have _h1246 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1247 : Nonempty ℚ := condition140
  propLogic15 _ _ _ Shared03.fact855 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact586 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1250 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1251 : Nonempty ℚ := condition140
  propLogic47 _ _ _ Shared03.fact843 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact587 : ¬(T2Space (sp61)) :=
  have _h1254 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1255 : Nonempty ℚ := condition140
  propLogic15 _ _ _ Shared03.fact857 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact588 : TopologyByExample.SoberSpace (sp61) :=
  propLogic21 _ _ _ Shared03.fact849 Shared03.fact938 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact589 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic3 _ _ fact588 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1262 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1263 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact953 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1266 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1267 : Nonempty ℚ := condition140
  propLogic49 _ _ _ _ _ Shared03.fact968 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact592 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1270 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1271 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact955 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact593 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1274 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1275 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact954 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1278 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1279 : Nonempty ℚ := condition140
  propLogic15 _ _ _ Shared03.fact862 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact595 : ¬(Finite (sp61)) :=
  have _h1282 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1283 : Nonempty ℚ := condition140
  propLogic15 _ _ _ Shared02.fact723 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact596 : ¬(BaireSpace (sp61)) :=
  have _h1286 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  have _h1287 : Nonempty ℚ := condition140
  propLogic48 _ _ _ _ _ _ _ Shared03.fact920 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact597 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic18 _ _ fact476 («conditional_rule.open-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition598 : Nonempty (sp16) := by
  have h1293 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1293
  have h1292 : Nonempty (sp16) := inferInstance
  exact h1292
private theorem fact599 : ¬(T1Space (sp3)) :=
  have _h1294 : Nonempty (sp16) := condition598
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact600 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1297 : Nonempty (sp16) := condition598
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact601 : ¬(T2Space (sp3)) :=
  have _h1300 : Nonempty (sp16) := condition598
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact602 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic18 _ _ fact480 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact603 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic18 _ _ fact481 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact604 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic18 _ _ fact482 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact605 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic18 _ _ fact483 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact606 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic18 _ _ fact484 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact607 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic18 _ _ fact485 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact608 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic18 _ _ fact486 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact609 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic18 _ _ fact487 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact610 : CompactSpace (sp3) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact611 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic18 _ _ fact489 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact612 : ¬(PrespectralSpace (sp3)) :=
  propLogic18 _ _ fact490 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact613 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic18 _ _ fact491 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact614 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic18 _ _ fact492 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact615 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1329 : Nonempty (sp16) := condition598
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact616 : ¬(Finite (sp3)) :=
  propLogic18 _ _ fact494 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact617 : Countable (sp3) :=
  propLogic24 _ _ fact495 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact618 : FirstCountableTopology (sp3) :=
  propLogic24 _ _ fact496 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact619 : SecondCountableTopology (sp3) :=
  propLogic24 _ _ fact497 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact620 : ¬(BaireSpace (sp3)) :=
  propLogic18 _ _ fact498 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact621 : T0Space (sp3) :=
  propLogic24 _ _ fact499 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact622 : TopologyByExample.TDSpace (sp47) :=
  propLogic24 _ _ fact584 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact623 : TopologyByExample.TDSpace (sp21) :=
  propLogic62 _ _ _ Shared02.fact555 fact622 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact624 : ¬(T1Space (sp21)) :=
  propLogic15 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact626 : ¬(T2Space (sp21)) :=
  propLogic15 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact627 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic15 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact628 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic15 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact629 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic15 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact630 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic18 _ _ fact590 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact631 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic25 _ _ _ fact630 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact632 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic18 _ _ fact591 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact633 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic25 _ _ _ fact632 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact634 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic18 _ _ fact592 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact635 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic25 _ _ _ fact634 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact636 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic18 _ _ fact593 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic25 _ _ _ fact636 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact638 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic18 _ _ fact513 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact639 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic25 _ _ _ fact638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact640 : CompactSpace (sp47) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact641 : CompactSpace (sp21) :=
  propLogic62 _ _ _ Shared03.fact170 fact640 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact642 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic18 _ _ fact517 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact643 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic25 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact644 : ¬(PrespectralSpace (sp47)) :=
  propLogic18 _ _ fact519 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact645 : ¬(PrespectralSpace (sp21)) :=
  propLogic25 _ _ _ fact644 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact646 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic18 _ _ fact521 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact647 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic25 _ _ _ fact646 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact648 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic18 _ _ fact523 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact649 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic25 _ _ _ fact648 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact650 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic15 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact651 : ¬(Finite (sp21)) :=
  propLogic15 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact652 : Countable (sp47) :=
  propLogic24 _ _ fact527 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact653 : Countable (sp21) :=
  propLogic62 _ _ _ Shared03.fact195 fact652 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact654 : FirstCountableTopology (sp47) :=
  propLogic24 _ _ fact529 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact655 : FirstCountableTopology (sp21) :=
  propLogic62 _ _ _ Shared03.fact1046 fact654 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact656 : SecondCountableTopology (sp47) :=
  propLogic24 _ _ fact531 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact657 : SecondCountableTopology (sp21) :=
  propLogic62 _ _ _ Shared03.fact1064 fact656 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact658 : ¬(BaireSpace (sp21)) :=
  propLogic15 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact659 : T0Space (sp47) :=
  propLogic24 _ _ fact534 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact660 : T0Space (sp21) :=
  propLogic62 _ _ _ Shared03.fact244 fact659 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact661 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic18 _ _ fact500 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition662 : Nonempty (sp61) := by
  have h1426 : Nonempty TopologyByExample.PosetTwoZeros := condition512
  let : Nonempty TopologyByExample.PosetTwoZeros := h1426
  have h1427 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1427
  have h1425 : Nonempty (sp61) := inferInstance
  exact h1425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition663 : Nonempty (sp25) := by
  have h1428 : Nonempty (sp61) := condition662
  let : Nonempty (sp61) := h1428
  have h1424 : Nonempty (sp25) := inferInstance
  exact h1424
private theorem fact664 : ¬(T1Space (sp6)) :=
  have _h1429 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact665 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1432 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact666 : ¬(T2Space (sp6)) :=
  have _h1435 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact667 : TopologyByExample.DSpace (sp6) :=
  propLogic24 _ _ fact505 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact668 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic18 _ _ fact506 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact669 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic18 _ _ fact507 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact670 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic18 _ _ fact508 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact671 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic18 _ _ fact509 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact672 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic18 _ _ fact510 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact673 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic18 _ _ fact511 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact674 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic18 _ _ fact514 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact675 : CompactSpace (sp6) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact676 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic18 _ _ fact518 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact677 : ¬(PrespectralSpace (sp6)) :=
  propLogic18 _ _ fact520 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact678 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic18 _ _ fact522 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact679 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic18 _ _ fact524 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact680 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1464 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact681 : ¬(Finite (sp6)) :=
  propLogic18 _ _ fact526 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact682 : Countable (sp6) :=
  propLogic24 _ _ fact528 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact683 : FirstCountableTopology (sp6) :=
  propLogic24 _ _ fact530 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact684 : SecondCountableTopology (sp6) :=
  propLogic24 _ _ fact532 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact685 : ¬(BaireSpace (sp6)) :=
  propLogic18 _ _ fact533 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact686 : T0Space (sp6) :=
  propLogic24 _ _ fact535 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact687 : TopologyByExample.TDSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact773 fact622 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact688 : ¬(T1Space (sp47)) :=
  have _h1482 : Nonempty (sp61) := condition662
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact689 : ¬(T1Space (sp29)) :=
  propLogic25 _ _ _ fact688 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact690 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact768 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact691 : ¬(T2Space (sp29)) :=
  propLogic15 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact692 : TopologyByExample.DSpace (sp47) :=
  propLogic24 _ _ fact504 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact693 : TopologyByExample.DSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact739 fact692 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact694 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact740 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact695 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact741 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact696 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic15 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact697 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact774 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact698 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact743 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact699 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact742 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact700 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic25 _ _ _ fact638 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact701 : CompactSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact752 fact640 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact702 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic25 _ _ _ fact642 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact703 : ¬(PrespectralSpace (sp29)) :=
  propLogic25 _ _ _ fact644 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact704 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic25 _ _ _ fact646 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact705 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic25 _ _ _ fact648 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact706 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact707 : ¬(Finite (sp29)) :=
  propLogic15 _ _ _ Shared03.fact763 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact708 : Countable (sp29) :=
  propLogic62 _ _ _ Shared03.fact745 fact652 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact709 : FirstCountableTopology (sp29) :=
  propLogic62 _ _ _ Shared03.fact766 fact654 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact710 : SecondCountableTopology (sp29) :=
  propLogic62 _ _ _ Shared03.fact765 fact656 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact711 : ¬(BaireSpace (sp29)) :=
  propLogic15 _ _ _ Shared03.fact748 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact712 : T0Space (sp29) :=
  propLogic62 _ _ _ Shared03.fact779 fact659 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact713 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic18 _ _ fact560 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition714 : Nonempty (sp41) := by
  have h1535 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h1535
  have h1534 : Nonempty (sp41) := inferInstance
  exact h1534
private theorem fact715 : ¬(T1Space (sp18)) :=
  have _h1536 : Nonempty (sp41) := condition714
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1539 : Nonempty (sp41) := condition714
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact717 : ¬(T2Space (sp18)) :=
  have _h1542 : Nonempty (sp41) := condition714
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact718 : TopologyByExample.DSpace (sp18) :=
  propLogic24 _ _ fact564 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact719 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic24 _ _ fact565 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact720 : TopologyByExample.SoberSpace (sp18) :=
  propLogic24 _ _ fact566 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact721 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic18 _ _ fact567 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic18 _ _ fact568 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ fact569 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ fact570 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact725 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic18 _ _ fact571 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact726 : CompactSpace (sp18) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact727 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic18 _ _ fact573 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact728 : ¬(PrespectralSpace (sp18)) :=
  propLogic18 _ _ fact574 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact729 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic18 _ _ fact575 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ fact576 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1571 : Nonempty (sp41) := condition714
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact732 : ¬(Finite (sp18)) :=
  propLogic18 _ _ fact578 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact733 : Countable (sp18) :=
  propLogic24 _ _ fact579 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact734 : FirstCountableTopology (sp18) :=
  propLogic24 _ _ fact580 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact735 : SecondCountableTopology (sp18) :=
  propLogic24 _ _ fact581 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact736 : ¬(BaireSpace (sp18)) :=
  propLogic18 _ _ fact582 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact737 : T0Space (sp18) :=
  propLogic24 _ _ fact583 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1586 : Nonempty (sp61) := condition662
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact739 : ¬(T2Space (sp47)) :=
  have _h1589 : Nonempty (sp61) := condition662
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact740 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic24 _ _ fact589 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact741 : TopologyByExample.SoberSpace (sp47) :=
  propLogic24 _ _ fact588 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact742 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1596 : Nonempty (sp61) := condition662
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact743 : ¬(Finite (sp47)) :=
  propLogic18 _ _ fact595 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact744 : ¬(BaireSpace (sp47)) :=
  propLogic18 _ _ fact596 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact745 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1149 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact746 : ¬(T1Space (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1151 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact747 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1139 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact748 : ¬(T2Space (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1152 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact749 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1136 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact750 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1153 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact751 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1148 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact752 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic13 _ _ _ Shared03.fact953 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact753 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact754 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact755 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact756 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact757 : ¬(CompactSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact758 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact759 : ¬(PrespectralSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact760 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic23 _ _ _ Shared03.fact957 Shared01.fact1130 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact761 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic17 _ _ _ Shared01.fact1154 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact763 : ¬(Finite (sp40)) :=
  propLogic13 _ _ _ Shared03.fact966 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact764 : Countable (sp40) :=
  propLogic23 _ _ _ Shared03.fact31 Shared01.fact1135 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact765 : FirstCountableTopology (sp40) :=
  propLogic23 _ _ _ Shared03.fact33 Shared01.fact1138 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact766 : SecondCountableTopology (sp40) :=
  propLogic23 _ _ _ Shared03.fact34 Shared01.fact1145 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact767 : ¬(BaireSpace (sp40)) :=
  propLogic13 _ _ _ Shared03.fact920 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact768 : T0Space (sp40) :=
  propLogic23 _ _ _ Shared03.fact944 Shared01.fact1150 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact769 : TopologyByExample.TDSpace (sp62) :=
  propLogic22 _ _ _ Shared03.fact941 Shared02.fact555 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact770 : ¬(T1Space (sp62)) :=
  propLogic16 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic16 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact772 : ¬(T2Space (sp62)) :=
  propLogic16 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact773 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic16 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact774 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic16 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic16 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic20 _ _ _ Shared03.fact953 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact777 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact778 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact779 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact780 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact781 : ¬(CompactSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact782 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact783 : ¬(PrespectralSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact784 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic22 _ _ _ Shared03.fact957 Shared01.fact1129 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic16 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact787 : ¬(Finite (sp62)) :=
  propLogic16 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact788 : Countable (sp62) :=
  propLogic22 _ _ _ Shared03.fact31 Shared03.fact195 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact789 : FirstCountableTopology (sp62) :=
  propLogic22 _ _ _ Shared03.fact33 Shared03.fact1046 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact790 : SecondCountableTopology (sp62) :=
  propLogic22 _ _ _ Shared03.fact34 Shared03.fact1064 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact791 : ¬(BaireSpace (sp62)) :=
  propLogic16 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact792 : T0Space (sp62) :=
  propLogic22 _ _ _ Shared03.fact944 Shared03.fact244 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact616 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact794 : ¬(T1Space (sp51)) :=
  propLogic17 _ _ _ Shared02.fact620 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact609 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact796 : ¬(T2Space (sp51)) :=
  propLogic17 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact797 : TopologyByExample.DSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact933 Shared02.fact600 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact615 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic17 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact613 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact582 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact588 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(CompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(PrespectralSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic23 _ _ _ Shared03.fact957 Shared02.fact591 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic13 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact626 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : ¬(Finite (sp51)) :=
  propLogic17 _ _ _ Shared02.fact604 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : Countable (sp51) :=
  propLogic23 _ _ _ Shared03.fact31 Shared02.fact599 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : FirstCountableTopology (sp51) :=
  propLogic23 _ _ _ Shared03.fact33 Shared02.fact607 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : SecondCountableTopology (sp51) :=
  propLogic23 _ _ _ Shared03.fact34 Shared02.fact614 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(BaireSpace (sp51)) :=
  propLogic17 _ _ _ Shared02.fact587 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : T0Space (sp51) :=
  propLogic23 _ _ _ Shared03.fact944 Shared02.fact618 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact817 : TopologyByExample.TDSpace (sp55) :=
  propLogic22 _ _ _ Shared03.fact941 Shared01.fact427 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact818 : ¬(T1Space (sp55)) :=
  propLogic16 _ _ _ Shared01.fact429 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact819 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact422 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact820 : ¬(T2Space (sp55)) :=
  propLogic16 _ _ _ Shared01.fact430 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact821 : TopologyByExample.DSpace (sp55) :=
  propLogic22 _ _ _ Shared03.fact933 Shared01.fact419 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact822 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact431 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact823 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact426 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact824 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic16 _ _ _ Shared01.fact411 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact825 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact424 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact826 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact412 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact827 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact414 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact828 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact829 : ¬(CompactSpace (sp55)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact830 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact831 : ¬(PrespectralSpace (sp55)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact832 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic22 _ _ _ Shared03.fact957 Shared01.fact415 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact833 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact834 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact432 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact835 : ¬(Finite (sp55)) :=
  propLogic16 _ _ _ Shared01.fact420 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact836 : Countable (sp55) :=
  propLogic22 _ _ _ Shared03.fact31 Shared01.fact418 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact837 : FirstCountableTopology (sp55) :=
  propLogic22 _ _ _ Shared03.fact33 Shared01.fact421 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact838 : SecondCountableTopology (sp55) :=
  propLogic22 _ _ _ Shared03.fact34 Shared01.fact425 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact839 : ¬(BaireSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact413 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact840 : T0Space (sp55) :=
  propLogic22 _ _ _ Shared03.fact944 Shared01.fact428 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact841 : TopologyByExample.TDSpace (sp66) :=
  propLogic22 _ _ _ Shared03.fact941 Shared03.fact773 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : T1Space (sp66) :=
  propLogic22 _ _ _ Shared03.fact932 Shared03.fact738 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact768 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(T2Space (sp66)) :=
  propLogic16 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : TopologyByExample.DSpace (sp66) :=
  propLogic22 _ _ _ Shared03.fact933 Shared03.fact739 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact740 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact847 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact741 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact848 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic16 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact849 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact774 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact850 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact743 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact851 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact742 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact852 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact853 : ¬(CompactSpace (sp66)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact854 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact855 : ¬(PrespectralSpace (sp66)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact856 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic22 _ _ _ Shared03.fact957 Shared01.fact199 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact859 : ¬(Finite (sp66)) :=
  propLogic16 _ _ _ Shared03.fact763 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact860 : Countable (sp66) :=
  propLogic22 _ _ _ Shared03.fact31 Shared03.fact745 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact861 : FirstCountableTopology (sp66) :=
  propLogic22 _ _ _ Shared03.fact33 Shared03.fact766 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact862 : SecondCountableTopology (sp66) :=
  propLogic22 _ _ _ Shared03.fact34 Shared03.fact765 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact863 : ¬(BaireSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact748 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact864 : T0Space (sp66) :=
  propLogic22 _ _ _ Shared03.fact944 Shared03.fact779 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact865 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact866 : ¬(T1Space (sp59)) :=
  propLogic16 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact867 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact868 : ¬(T2Space (sp59)) :=
  propLogic16 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact869 : TopologyByExample.DSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact933 Shared03.fact384 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact870 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact969 Shared03.fact386 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact871 : TopologyByExample.SoberSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact938 Shared03.fact385 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact872 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic16 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact873 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact874 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact955 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact875 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact954 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact876 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact877 : ¬(CompactSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact878 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact879 : ¬(PrespectralSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact880 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic22 _ _ _ Shared03.fact957 Shared03.fact388 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact881 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact882 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic16 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact883 : ¬(Finite (sp59)) :=
  propLogic16 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact884 : Countable (sp59) :=
  propLogic22 _ _ _ Shared03.fact31 Shared03.fact192 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact885 : FirstCountableTopology (sp59) :=
  propLogic22 _ _ _ Shared03.fact33 Shared03.fact392 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact886 : SecondCountableTopology (sp59) :=
  propLogic22 _ _ _ Shared03.fact34 Shared03.fact391 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact887 : ¬(BaireSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact920 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact888 : T0Space (sp59) :=
  propLogic22 _ _ _ Shared03.fact944 Shared03.fact240 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact889 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact890 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact891 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic29 _ _ _ fact889 fact890 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact892 : TopologyByExample.TDSpace (sp63) :=
  propLogic21 _ _ _ fact891 Shared03.fact941 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact893 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact894 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic31 _ _ _ fact893 fact889 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact895 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact896 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact897 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic2 _ _ fact896 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact898 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic38 _ _ _ fact895 fact897 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact899 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic40 _ _ _ fact894 fact898 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition900 : Nonempty TopologyByExample.Pseudocircle := by
  have h1903 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1903
private theorem fact901 : ¬(T1Space (sp63)) :=
  have _h1904 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1905 : Nonempty ℚ := condition140
  propLogic15 _ _ _ fact899 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact902 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact890 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact903 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact904 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact905 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic2 _ _ fact904 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact906 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic38 _ _ _ fact895 fact905 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact907 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic53 _ _ _ fact903 fact906 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact908 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1918 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1919 : Nonempty ℚ := condition140
  propLogic47 _ _ _ fact907 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact909 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact910 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact911 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic38 _ _ _ fact909 fact910 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact912 : ¬(T2Space (sp63)) :=
  have _h1926 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1927 : Nonempty ℚ := condition140
  propLogic15 _ _ _ fact911 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact913 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic31 _ _ _ fact893 fact889 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact914 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact913 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact915 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic21 _ _ _ fact889 fact914 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact916 : TopologyByExample.DSpace (sp63) :=
  propLogic21 _ _ _ fact915 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact917 : TopologyByExample.WellFilteredSpace (sp63) :=
  have _h1938 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1939 : Nonempty ℚ := condition140
  propLogic131 _ _ _ _ _ fact893 Shared03.fact969 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact918 : TopologyByExample.SoberSpace (sp63) :=
  propLogic21 _ _ _ fact913 Shared03.fact938 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact919 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1944 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1945 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact953 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1948 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1949 : Nonempty ℚ := condition140
  propLogic49 _ _ _ _ _ Shared03.fact968 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact921 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1952 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1953 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact955 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact922 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1956 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1957 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact954 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact923 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1960 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1961 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact965 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact924 : ¬(CompactSpace (sp63)) :=
  have _h1964 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1965 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact958 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact925 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1968 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1969 : Nonempty ℚ := condition140
  propLogic83 _ _ _ Shared03.fact919 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact926 : ¬(PrespectralSpace (sp63)) :=
  have _h1972 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1973 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact959 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact927 : TopologyByExample.CoherentSpace (sp63) :=
  have _h1976 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1977 : Nonempty ℚ := condition140
  propLogic132 _ _ _ _ _ fact893 Shared03.fact957 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact928 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1980 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1981 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact967 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact929 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1984 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1985 : Nonempty ℚ := condition140
  propLogic15 _ _ _ fact906 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact930 : ¬(Finite (sp63)) :=
  have _h1988 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h1989 : Nonempty ℚ := condition140
  propLogic25 _ _ _ Shared03.fact966 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact931 : Countable TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact932 : Countable (sp63) :=
  propLogic21 _ _ _ fact931 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact933 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact890 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact934 : FirstCountableTopology (sp63) :=
  propLogic21 _ _ _ fact933 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact935 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact936 : SecondCountableTopology (sp63) :=
  propLogic21 _ _ _ fact935 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact937 : ¬(BaireSpace (sp63)) :=
  have _h2004 : Nonempty TopologyByExample.Pseudocircle := condition900
  have _h2005 : Nonempty ℚ := condition140
  propLogic48 _ _ _ _ _ _ _ Shared03.fact920 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact938 : T0Space (sp63) :=
  propLogic21 _ _ _ fact889 Shared03.fact944 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact939 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact940 : ¬(T1Space (sp19)) :=
  propLogic20 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact941 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact942 : ¬(T2Space (sp19)) :=
  propLogic20 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact943 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic15 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact944 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic16 _ _ _ fact943 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact945 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic15 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ _ fact945 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact947 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic15 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ _ fact947 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic20 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic7 _ _ Shared03.fact968 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic25 _ _ _ fact950 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact952 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic16 _ _ _ fact951 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic25 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact954 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ _ fact953 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact955 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic25 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact956 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ _ fact955 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact957 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic25 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact958 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic16 _ _ _ fact957 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact959 : CompactSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact170 fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact960 : CompactSpace (sp19) :=
  propLogic22 _ _ _ Shared03.fact165 fact959 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact961 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic25 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact962 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic16 _ _ _ fact961 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact963 : ¬(PrespectralSpace (sp49)) :=
  propLogic25 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact964 : ¬(PrespectralSpace (sp19)) :=
  propLogic16 _ _ _ fact963 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact965 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic62 _ _ _ Shared01.fact1129 fact119 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact966 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic22 _ _ _ Shared03.fact388 fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact967 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic25 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ _ fact967 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact970 : ¬(Finite (sp19)) :=
  propLogic20 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact971 : Countable (sp65) :=
  propLogic9 _ _ Shared03.fact31 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact972 : Countable (sp49) :=
  propLogic62 _ _ _ Shared03.fact195 fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact973 : Countable (sp19) :=
  propLogic22 _ _ _ Shared03.fact192 fact972 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact974 : FirstCountableTopology (sp49) :=
  propLogic62 _ _ _ Shared03.fact1046 fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact975 : FirstCountableTopology (sp19) :=
  propLogic22 _ _ _ Shared03.fact392 fact974 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact976 : SecondCountableTopology (sp65) :=
  propLogic9 _ _ Shared03.fact34 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact977 : SecondCountableTopology (sp49) :=
  propLogic62 _ _ _ Shared03.fact1064 fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact978 : SecondCountableTopology (sp19) :=
  propLogic22 _ _ _ Shared03.fact391 fact977 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact979 : ¬(BaireSpace (sp49)) :=
  propLogic15 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact980 : ¬(BaireSpace (sp19)) :=
  propLogic16 _ _ _ fact979 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact981 : T0Space (sp49) :=
  propLogic62 _ _ _ Shared03.fact244 fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact982 : T0Space (sp19) :=
  propLogic22 _ _ _ Shared03.fact240 fact981 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact983 : TopologyByExample.TDSpace (sp49) :=
  propLogic62 _ _ _ Shared02.fact555 fact96 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact984 : ¬(T1Space (sp49)) :=
  propLogic15 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic15 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact986 : ¬(T2Space (sp49)) :=
  propLogic15 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact987 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic25 _ _ _ fact104 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic15 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact989 : ¬(Finite (sp49)) :=
  propLogic15 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp65)))
private theorem fact990 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact616 («conditional_rule.sum-t-d» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(T1Space (sp28)) :=
  propLogic17 _ _ _ Shared02.fact620 («conditional_rule.sum-t1» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact609 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(T2Space (sp28)) :=
  propLogic17 _ _ _ Shared02.fact622 («conditional_rule.sum-t2» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : TopologyByExample.DSpace (sp65) :=
  propLogic9 _ _ Shared03.fact933 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact995 : TopologyByExample.DSpace (sp28) :=
  propLogic23 _ _ _ fact994 Shared02.fact600 («conditional_rule.sum-d-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact623 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact615 («conditional_rule.sum-sober» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic17 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact613 («conditional_rule.sum-scott» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact582 («conditional_rule.sum-b-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact588 («conditional_rule.sum-c-space» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic13 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : CompactSpace (sp28) :=
  propLogic23 _ _ _ fact113 Shared02.fact593 («conditional_rule.sum-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic13 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(PrespectralSpace (sp28)) :=
  propLogic13 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic23 _ _ _ fact119 Shared02.fact591 («conditional_rule.sum-coherent» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic13 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact626 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(Finite (sp28)) :=
  propLogic17 _ _ _ Shared02.fact604 («conditional_rule.sum-finite» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : Countable (sp28) :=
  propLogic23 _ _ _ fact971 Shared02.fact599 («conditional_rule.sum-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : FirstCountableTopology (sp28) :=
  propLogic23 _ _ _ fact126 Shared02.fact607 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : SecondCountableTopology (sp28) :=
  propLogic23 _ _ _ fact976 Shared02.fact614 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(BaireSpace (sp28)) :=
  propLogic17 _ _ _ Shared02.fact587 («conditional_rule.sum-baire» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : T0Space (sp28) :=
  propLogic23 _ _ _ fact131 Shared02.fact618 («conditional_rule.sum-t0» (X := (sp65)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : TopologyByExample.TDSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact773 fact96 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1016 : ¬(T1Space (sp65)) :=
  have _h2165 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1017 : ¬(T1Space (sp56)) :=
  propLogic25 _ _ _ fact1016 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact768 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1019 : ¬(T2Space (sp56)) :=
  propLogic15 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1020 : TopologyByExample.DSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact739 fact994 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact740 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact741 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic15 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact774 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1025 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact743 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1026 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact742 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1027 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic25 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1028 : CompactSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact752 fact113 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1029 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic25 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1030 : ¬(PrespectralSpace (sp56)) :=
  propLogic25 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1031 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic62 _ _ _ Shared01.fact199 fact119 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic25 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1034 : ¬(Finite (sp56)) :=
  propLogic15 _ _ _ Shared03.fact763 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1035 : Countable (sp56) :=
  propLogic62 _ _ _ Shared03.fact745 fact971 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1036 : FirstCountableTopology (sp56) :=
  propLogic62 _ _ _ Shared03.fact766 fact126 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1037 : SecondCountableTopology (sp56) :=
  propLogic62 _ _ _ Shared03.fact765 fact976 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1038 : ¬(BaireSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact748 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1039 : T0Space (sp56) :=
  propLogic62 _ _ _ Shared03.fact779 fact131 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp65)))
private theorem fact1040 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic15 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1041 : ¬(T1Space (sp45)) :=
  propLogic15 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic15 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1043 : ¬(T2Space (sp45)) :=
  propLogic15 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1044 : TopologyByExample.DSpace (sp45) :=
  propLogic62 _ _ _ Shared03.fact384 fact994 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1045 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic9 _ _ Shared03.fact969 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1046 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic62 _ _ _ Shared03.fact386 fact1045 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1047 : TopologyByExample.SoberSpace (sp65) :=
  propLogic9 _ _ Shared03.fact938 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1048 : TopologyByExample.SoberSpace (sp45) :=
  propLogic62 _ _ _ Shared03.fact385 fact1047 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1049 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic15 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1050 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic25 _ _ _ fact950 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1051 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic25 _ _ _ fact107 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic25 _ _ _ fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1053 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic25 _ _ _ fact111 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1054 : CompactSpace (sp45) :=
  propLogic62 _ _ _ Shared03.fact165 fact113 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1055 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic25 _ _ _ fact115 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1056 : ¬(PrespectralSpace (sp45)) :=
  propLogic25 _ _ _ fact117 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1057 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic62 _ _ _ Shared03.fact388 fact119 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic25 _ _ _ fact121 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic15 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1060 : ¬(Finite (sp45)) :=
  propLogic15 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1061 : Countable (sp45) :=
  propLogic62 _ _ _ Shared03.fact192 fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1062 : FirstCountableTopology (sp45) :=
  propLogic62 _ _ _ Shared03.fact392 fact126 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1063 : SecondCountableTopology (sp45) :=
  propLogic62 _ _ _ Shared03.fact391 fact976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1064 : ¬(BaireSpace (sp45)) :=
  propLogic25 _ _ _ fact129 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1065 : T0Space (sp45) :=
  propLogic62 _ _ _ Shared03.fact240 fact131 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2265 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1067 : ¬(T2Space (sp65)) :=
  have _h2268 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2271 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1069 : ¬(Finite (sp65)) :=
  propLogic7 _ _ Shared03.fact966 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1070 : TopologyByExample.TDSpace (sp11) :=
  propLogic24 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1071 : Nonempty (sp32) := by
  have h2279 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2279
  have h2278 : Nonempty (sp32) := inferInstance
  exact h2278
private theorem fact1072 : ¬(T1Space (sp11)) :=
  have _h2280 : Nonempty (sp32) := condition1071
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2283 : Nonempty (sp32) := condition1071
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1074 : ¬(T2Space (sp11)) :=
  have _h2286 : Nonempty (sp32) := condition1071
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1075 : TopologyByExample.DSpace (sp11) :=
  propLogic24 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1076 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic18 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1077 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic18 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1078 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1079 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic27 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1080 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic18 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1081 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic18 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1082 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic18 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1083 : ¬(CompactSpace (sp11)) :=
  propLogic18 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1084 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic18 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1085 : ¬(PrespectralSpace (sp11)) :=
  propLogic18 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1086 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic18 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic18 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2315 : Nonempty (sp32) := condition1071
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1089 : ¬(Finite (sp11)) :=
  propLogic18 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1090 : Countable (sp11) :=
  propLogic24 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1091 : ¬(FirstCountableTopology (sp11)) :=
  propLogic18 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1092 : ¬(SecondCountableTopology (sp11)) :=
  propLogic18 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1093 : BaireSpace (sp11) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1094 : T0Space (sp11) :=
  propLogic24 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1095 : TopologyByExample.TDSpace (sp10) :=
  propLogic24 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1096 : Nonempty (sp31) := by
  have h2333 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2333
  have h2332 : Nonempty (sp31) := inferInstance
  exact h2332
private theorem fact1097 : ¬(T1Space (sp10)) :=
  have _h2334 : Nonempty (sp31) := condition1096
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2337 : Nonempty (sp31) := condition1096
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1099 : ¬(T2Space (sp10)) :=
  have _h2340 : Nonempty (sp31) := condition1096
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1100 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic18 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic18 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1102 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1104 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic27 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic18 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic18 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1107 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic18 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1108 : ¬(CompactSpace (sp10)) :=
  propLogic18 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1109 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic18 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1110 : ¬(PrespectralSpace (sp10)) :=
  propLogic18 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1111 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic24 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic18 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2369 : Nonempty (sp31) := condition1096
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1114 : ¬(Finite (sp10)) :=
  propLogic18 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1115 : Countable (sp10) :=
  propLogic24 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1116 : ¬(FirstCountableTopology (sp10)) :=
  propLogic18 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1117 : ¬(SecondCountableTopology (sp10)) :=
  propLogic18 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1118 : BaireSpace (sp10) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1119 : T0Space (sp10) :=
  propLogic24 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1120 : TopologyByExample.TDSpace (sp33) :=
  propLogic24 _ _ fact72 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1121 : Nonempty (sp58) := by
  have h2387 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2387
  have h2386 : Nonempty (sp58) := inferInstance
  exact h2386
private theorem fact1122 : ¬(T1Space (sp33)) :=
  have _h2388 : Nonempty (sp58) := condition1121
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2391 : Nonempty (sp58) := condition1121
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1124 : ¬(T2Space (sp33)) :=
  have _h2394 : Nonempty (sp58) := condition1121
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1125 : TopologyByExample.DSpace (sp33) :=
  propLogic24 _ _ fact76 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1126 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ fact77 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1127 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact78 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ fact79 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic27 _ _ _ fact80 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact81 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact82 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1132 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic18 _ _ fact83 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1133 : ¬(CompactSpace (sp33)) :=
  propLogic18 _ _ fact84 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1134 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ fact85 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1135 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ fact86 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1136 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic24 _ _ fact87 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact88 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2423 : Nonempty (sp58) := condition1121
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1139 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact90 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1140 : Countable (sp33) :=
  propLogic24 _ _ fact91 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1141 : ¬(FirstCountableTopology (sp33)) :=
  propLogic18 _ _ fact92 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1142 : ¬(SecondCountableTopology (sp33)) :=
  propLogic18 _ _ fact93 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1143 : BaireSpace (sp33) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1144 : T0Space (sp33) :=
  propLogic24 _ _ fact95 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1145 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact1146 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic16 _ _ _ fact1145 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1147 : ¬(T1Space (sp39)) :=
  propLogic20 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic20 _ _ _ Shared01.fact292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1149 : ¬(T2Space (sp39)) :=
  propLogic20 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1150 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact1151 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact1152 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact1151 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact1153 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic21 _ _ _ fact1150 fact1152 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1154 : TopologyByExample.DSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact283 fact1153 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1155 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact314 fact1152 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1156 : TopologyByExample.SoberSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact302 fact1151 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1157 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic12 _ _ _ fact1150 fact1145 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1158 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic16 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1159 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1160 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic16 _ _ _ fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1161 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1162 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1161 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic16 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic16 _ _ _ fact1161 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1165 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1166 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1167 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact1166 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1168 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1167 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1169 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact280 fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1170 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1171 : CompactSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact271 fact1170 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1172 : LocallyCompactSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact293 fact1167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1173 : PrespectralSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact275 fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1174 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1165 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1175 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic22 _ _ _ Shared03.fact988 fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic20 _ _ _ Shared01.fact284 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic20 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1178 : ¬(Finite (sp39)) :=
  propLogic20 _ _ _ Shared01.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1179 : ¬(Countable (sp39)) :=
  propLogic20 _ _ _ Shared01.fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1180 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1181 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1180 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1182 : FirstCountableTopology (sp39) :=
  propLogic22 _ _ _ Shared03.fact999 fact1181 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1183 : ¬(SecondCountableTopology (sp39)) :=
  propLogic20 _ _ _ Shared03.fact1015 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1184 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1185 : BaireSpace (sp39) :=
  propLogic22 _ _ _ Shared01.fact265 fact1184 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1186 : T0Space (sp39) :=
  propLogic22 _ _ _ Shared03.fact1023 fact1150 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1187 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic18 _ _ fact159 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1188 : ¬(T1Space (sp12)) :=
  have _h2506 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1189 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2509 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1190 : ¬(T2Space (sp12)) :=
  have _h2512 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1191 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic18 _ _ fact163 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1192 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic18 _ _ fact164 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1193 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic18 _ _ fact165 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ fact169 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic27 _ _ _ fact171 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic18 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic18 _ _ fact175 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1198 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic18 _ _ fact176 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1199 : ¬(CompactSpace (sp12)) :=
  propLogic18 _ _ fact178 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1200 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic18 _ _ fact179 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1201 : ¬(PrespectralSpace (sp12)) :=
  propLogic18 _ _ fact181 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1202 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic18 _ _ fact182 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1203 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic18 _ _ fact184 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1204 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2541 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1205 : ¬(Finite (sp12)) :=
  propLogic18 _ _ fact188 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1206 : ¬(Countable (sp12)) :=
  propLogic18 _ _ fact190 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1207 : FirstCountableTopology (sp12) :=
  propLogic24 _ _ fact191 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1208 : SecondCountableTopology (sp12) :=
  propLogic24 _ _ fact193 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1209 : BaireSpace (sp12) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1210 : T0Space (sp12) :=
  propLogic24 _ _ fact195 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1211 : TopologyByExample.TDSpace (sp23) :=
  propLogic24 _ _ fact220 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1212 : Nonempty (sp48) := by
  have h2559 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h2559
  have h2558 : Nonempty (sp48) := inferInstance
  exact h2558
private theorem fact1213 : ¬(T1Space (sp23)) :=
  have _h2560 : Nonempty (sp48) := condition1212
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2563 : Nonempty (sp48) := condition1212
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1215 : ¬(T2Space (sp23)) :=
  have _h2566 : Nonempty (sp48) := condition1212
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1216 : TopologyByExample.DSpace (sp23) :=
  propLogic24 _ _ fact224 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic18 _ _ fact225 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic18 _ _ fact226 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact227 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic27 _ _ _ fact228 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic18 _ _ fact229 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic18 _ _ fact230 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1223 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic18 _ _ fact231 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1224 : ¬(CompactSpace (sp23)) :=
  propLogic18 _ _ fact232 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic18 _ _ fact233 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1226 : ¬(PrespectralSpace (sp23)) :=
  propLogic18 _ _ fact234 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1227 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic18 _ _ fact235 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic18 _ _ fact236 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2595 : Nonempty (sp48) := condition1212
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1230 : ¬(Finite (sp23)) :=
  propLogic18 _ _ fact238 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1231 : ¬(Countable (sp23)) :=
  propLogic18 _ _ fact239 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1232 : FirstCountableTopology (sp23) :=
  propLogic24 _ _ fact240 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1233 : SecondCountableTopology (sp23) :=
  propLogic24 _ _ fact241 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1234 : BaireSpace (sp23) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1235 : T0Space (sp23) :=
  propLogic24 _ _ fact243 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1236 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic7 _ _ fact244 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1237 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic7 _ _ fact249 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1238 : ¬(T1Space (sp2)) :=
  propLogic2 _ _ fact1237 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1239 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic7 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic2 _ _ fact1239 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1241 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1242 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2624 : Nonempty (sp38) := condition245
  propLogic10 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1243 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic5 _ _ fact1242 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1244 : ¬(T2Space (sp2)) :=
  propLogic35 _ _ _ fact1241 fact1243 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic7 _ _ fact250 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic7 _ _ fact251 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic5 _ _ fact252 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1248 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact253 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic7 _ _ fact254 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic7 _ _ fact255 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1251 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic7 _ _ fact256 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1252 : CompactSpace (sp2) :=
  propLogic9 _ _ fact257 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1253 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic7 _ _ fact258 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1254 : ¬(PrespectralSpace (sp2)) :=
  propLogic7 _ _ fact259 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic7 _ _ fact261 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1256 : PreconnectedSpace (sp2) :=
  propLogic0 _ _ fact1241 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1257 : ¬(IndiscreteTopology (sp2)) :=
  propLogic1 _ _ fact1255 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1258 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic38 _ _ _ fact1256 fact1257 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1259 : ¬(Finite (sp2)) :=
  propLogic7 _ _ fact263 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1260 : ¬(Countable (sp2)) :=
  propLogic7 _ _ fact264 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1261 : FirstCountableTopology (sp2) :=
  propLogic9 _ _ fact265 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1262 : SecondCountableTopology (sp2) :=
  propLogic9 _ _ fact266 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1263 : BaireSpace (sp2) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1264 : T0Space (sp2) :=
  propLogic9 _ _ fact268 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1265 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic18 _ _ Shared00.fact778 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1266 : ¬(T1Space (sp17)) :=
  have _h2671 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2674 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1268 : ¬(T2Space (sp17)) :=
  have _h2677 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1269 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic18 _ _ Shared00.fact772 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic18 _ _ Shared00.fact783 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic18 _ _ Shared00.fact776 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic14 _ _ fact168 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1273 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic27 _ _ _ fact170 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic18 _ _ fact172 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic18 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1276 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic24 _ _ Shared00.fact771 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1277 : ¬(CompactSpace (sp17)) :=
  propLogic18 _ _ fact177 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1278 : LocallyCompactSpace (sp17) :=
  propLogic24 _ _ Shared00.fact775 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1279 : ¬(PrespectralSpace (sp17)) :=
  propLogic18 _ _ fact180 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1280 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic18 _ _ Shared00.fact767 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic18 _ _ fact183 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2706 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1283 : ¬(Finite (sp17)) :=
  propLogic18 _ _ fact187 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1284 : ¬(Countable (sp17)) :=
  propLogic18 _ _ fact189 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1285 : FirstCountableTopology (sp17) :=
  propLogic24 _ _ Shared00.fact773 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1286 : SecondCountableTopology (sp17) :=
  propLogic24 _ _ fact192 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1287 : BaireSpace (sp17) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1288 : T0Space (sp17) :=
  propLogic24 _ _ Shared00.fact779 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1289 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic7 _ _ fact293 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1290 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic7 _ _ fact298 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1291 : ¬(T1Space (sp4)) :=
  propLogic2 _ _ fact1290 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp4)))
private theorem fact1292 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic7 _ _ fact309 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1293 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic2 _ _ fact1292 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1294 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h2735 : Nonempty (sp42) := condition294
  propLogic10 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp42)))
private theorem fact1296 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic5 _ _ fact1295 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1297 : ¬(T2Space (sp4)) :=
  propLogic35 _ _ _ fact1294 fact1296 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic7 _ _ fact299 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic7 _ _ fact300 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic5 _ _ fact301 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact302 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic7 _ _ fact303 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic7 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic9 _ _ fact305 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1305 : CompactSpace (sp4) :=
  propLogic9 _ _ fact306 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1306 : LocallyCompactSpace (sp4) :=
  propLogic9 _ _ fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1307 : ¬(PrespectralSpace (sp4)) :=
  propLogic7 _ _ fact308 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic7 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1309 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic35 _ _ _ fact1306 fact1307 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp4)))
private theorem fact1310 : ¬(Finite (sp4)) :=
  propLogic7 _ _ fact312 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1311 : ¬(Countable (sp4)) :=
  propLogic7 _ _ fact313 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1312 : FirstCountableTopology (sp4) :=
  propLogic9 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1313 : SecondCountableTopology (sp4) :=
  propLogic9 _ _ fact315 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1314 : BaireSpace (sp4) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1315 : T0Space (sp4) :=
  propLogic9 _ _ fact317 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1316 : ¬(T1Space (sp13)) :=
  propLogic17 _ _ _ Shared02.fact747 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic17 _ _ _ Shared02.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1318 : ¬(T2Space (sp13)) :=
  propLogic17 _ _ _ Shared02.fact749 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1319 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic17 _ _ _ Shared02.fact754 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1320 : ¬(Finite (sp13)) :=
  propLogic17 _ _ _ Shared02.fact724 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
private theorem fact1321 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic18 _ _ fact369 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1322 : ¬(T1Space (sp44)) :=
  have _h2788 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1323 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2791 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1324 : ¬(T2Space (sp44)) :=
  have _h2794 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1325 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic18 _ _ fact373 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1326 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic18 _ _ fact374 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic18 _ _ fact375 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1328 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic14 _ _ fact376 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic27 _ _ _ fact377 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic18 _ _ fact378 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic18 _ _ fact379 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1332 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic18 _ _ fact380 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1333 : ¬(CompactSpace (sp44)) :=
  propLogic18 _ _ fact381 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1334 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic18 _ _ fact382 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1335 : ¬(PrespectralSpace (sp44)) :=
  propLogic18 _ _ fact383 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1336 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic24 _ _ fact384 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic18 _ _ fact385 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2823 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1339 : ¬(Finite (sp44)) :=
  propLogic18 _ _ fact387 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1340 : ¬(Countable (sp44)) :=
  propLogic18 _ _ fact388 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1341 : FirstCountableTopology (sp44) :=
  propLogic24 _ _ fact389 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1342 : SecondCountableTopology (sp44) :=
  propLogic24 _ _ fact390 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1343 : BaireSpace (sp44) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1344 : T0Space (sp44) :=
  propLogic24 _ _ fact392 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1345 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic7 _ _ fact393 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1346 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic7 _ _ fact398 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1347 : ¬(T1Space (sp22)) :=
  propLogic2 _ _ fact1346 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp22)))
private theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic7 _ _ fact399 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1349 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic1 _ _ fact1348 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1350 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h2852 : Nonempty (sp60) := condition394
  propLogic10 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact1352 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic5 _ _ fact1351 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1353 : ¬(T2Space (sp22)) :=
  propLogic35 _ _ _ fact1350 fact1352 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1354 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic7 _ _ fact400 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1355 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic5 _ _ fact401 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1356 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact402 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1357 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic7 _ _ fact403 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1358 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic7 _ _ fact404 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1359 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic7 _ _ fact405 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1360 : CompactSpace (sp22) :=
  propLogic9 _ _ fact406 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1361 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic7 _ _ fact407 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1362 : ¬(PrespectralSpace (sp22)) :=
  propLogic7 _ _ fact408 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1363 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic9 _ _ fact409 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1364 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic7 _ _ fact410 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1365 : PreconnectedSpace (sp22) :=
  propLogic0 _ _ fact1350 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1366 : ¬(IndiscreteTopology (sp22)) :=
  propLogic1 _ _ fact1364 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic38 _ _ _ fact1365 fact1366 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1368 : ¬(Finite (sp22)) :=
  propLogic7 _ _ fact412 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1369 : ¬(Countable (sp22)) :=
  propLogic7 _ _ fact413 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1370 : FirstCountableTopology (sp22) :=
  propLogic9 _ _ fact414 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1371 : SecondCountableTopology (sp22) :=
  propLogic9 _ _ fact415 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1372 : BaireSpace (sp22) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1373 : T0Space (sp22) :=
  propLogic9 _ _ fact417 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1374 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic18 _ _ fact500 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1375 : ¬(T1Space (sp5)) :=
  have _h2899 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1376 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h2902 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1377 : ¬(T2Space (sp5)) :=
  have _h2905 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1378 : TopologyByExample.DSpace (sp5) :=
  propLogic24 _ _ fact505 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1379 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic18 _ _ fact506 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1380 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic18 _ _ fact507 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1381 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ fact508 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1382 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic27 _ _ _ fact509 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1383 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic18 _ _ fact510 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1384 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic18 _ _ fact511 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1385 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic18 _ _ fact514 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1386 : ¬(CompactSpace (sp5)) :=
  propLogic18 _ _ fact516 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1387 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic18 _ _ fact518 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1388 : ¬(PrespectralSpace (sp5)) :=
  propLogic18 _ _ fact520 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic18 _ _ fact522 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1390 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic18 _ _ fact524 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h2934 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1392 : ¬(Finite (sp5)) :=
  propLogic18 _ _ fact526 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1393 : Countable (sp5) :=
  propLogic24 _ _ fact528 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1394 : FirstCountableTopology (sp5) :=
  propLogic24 _ _ fact530 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1395 : SecondCountableTopology (sp5) :=
  propLogic24 _ _ fact532 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1396 : BaireSpace (sp5) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1397 : T0Space (sp5) :=
  propLogic24 _ _ fact535 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1398 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic7 _ _ fact661 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1399 : ¬(T1Space (sp0)) :=
  propLogic2 _ _ fact1398 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1400 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic7 _ _ fact678 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic2 _ _ fact1400 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1402 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1403 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2961 : Nonempty (sp25) := condition663
  propLogic10 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1404 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic5 _ _ fact1403 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1405 : ¬(T2Space (sp0)) :=
  propLogic35 _ _ _ fact1402 fact1404 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1406 : TopologyByExample.DSpace (sp0) :=
  propLogic9 _ _ fact667 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1407 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic7 _ _ fact668 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1408 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic7 _ _ fact669 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic5 _ _ fact670 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1410 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact671 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic7 _ _ fact672 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1412 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic7 _ _ fact673 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1413 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic7 _ _ fact674 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1414 : CompactSpace (sp0) :=
  propLogic9 _ _ fact675 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1415 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic7 _ _ fact676 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1416 : ¬(PrespectralSpace (sp0)) :=
  propLogic7 _ _ fact677 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1417 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic7 _ _ fact679 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1418 : PreconnectedSpace (sp0) :=
  propLogic0 _ _ fact1402 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1419 : ¬(IndiscreteTopology (sp0)) :=
  propLogic1 _ _ fact1417 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1420 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic38 _ _ _ fact1418 fact1419 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1421 : ¬(Finite (sp0)) :=
  propLogic7 _ _ fact681 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1422 : Countable (sp0) :=
  propLogic9 _ _ fact682 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1423 : FirstCountableTopology (sp0) :=
  propLogic9 _ _ fact683 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1424 : SecondCountableTopology (sp0) :=
  propLogic9 _ _ fact684 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1425 : BaireSpace (sp0) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1426 : T0Space (sp0) :=
  propLogic9 _ _ fact686 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1427 : TopologyByExample.TDSpace (sp9) :=
  propLogic24 _ _ fact687 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1428 : Nonempty (CofiniteTopology ℕ) := by
  have h3012 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3012
  have h3011 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3012
    exact (inferInstance))
  exact h3011
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1429 : Nonempty (sp29) := by
  have h3013 : Nonempty (CofiniteTopology ℕ) := condition1428
  let : Nonempty (CofiniteTopology ℕ) := h3013
  have h3010 : Nonempty (sp29) := inferInstance
  exact h3010
private theorem fact1430 : ¬(T1Space (sp9)) :=
  have _h3014 : Nonempty (sp29) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3017 : Nonempty (sp29) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1432 : ¬(T2Space (sp9)) :=
  have _h3020 : Nonempty (sp29) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1433 : TopologyByExample.DSpace (sp9) :=
  propLogic24 _ _ fact693 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1434 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic18 _ _ fact694 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic18 _ _ fact695 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1436 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact696 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1437 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic27 _ _ _ fact697 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1438 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic18 _ _ fact698 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1439 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic18 _ _ fact699 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1440 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic18 _ _ fact700 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1441 : CompactSpace (sp9) :=
  propLogic24 _ _ fact701 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1442 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic18 _ _ fact702 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1443 : ¬(PrespectralSpace (sp9)) :=
  propLogic18 _ _ fact703 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1444 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic18 _ _ fact704 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic18 _ _ fact705 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3049 : Nonempty (sp29) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1447 : ¬(Finite (sp9)) :=
  propLogic18 _ _ fact707 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1448 : Countable (sp9) :=
  propLogic24 _ _ fact708 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1449 : FirstCountableTopology (sp9) :=
  propLogic24 _ _ fact709 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1450 : SecondCountableTopology (sp9) :=
  propLogic24 _ _ fact710 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1451 : BaireSpace (sp9) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1452 : T0Space (sp9) :=
  propLogic24 _ _ fact712 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1453 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic18 _ _ fact793 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1454 : Nonempty (sp51) := by
  have h3067 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h3067
  have h3066 : Nonempty (sp51) := inferInstance
  exact h3066
private theorem fact1455 : ¬(T1Space (sp27)) :=
  have _h3068 : Nonempty (sp51) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3071 : Nonempty (sp51) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1457 : ¬(T2Space (sp27)) :=
  have _h3074 : Nonempty (sp51) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1458 : TopologyByExample.DSpace (sp27) :=
  propLogic24 _ _ fact797 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic18 _ _ fact798 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic18 _ _ fact799 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic14 _ _ fact800 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic27 _ _ _ fact801 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic18 _ _ fact802 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic18 _ _ fact803 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1465 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic18 _ _ fact804 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1466 : ¬(CompactSpace (sp27)) :=
  propLogic18 _ _ fact805 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1467 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic18 _ _ fact806 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1468 : ¬(PrespectralSpace (sp27)) :=
  propLogic18 _ _ fact807 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1469 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic24 _ _ fact808 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic18 _ _ fact809 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3103 : Nonempty (sp51) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1472 : ¬(Finite (sp27)) :=
  propLogic18 _ _ fact811 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1473 : Countable (sp27) :=
  propLogic24 _ _ fact812 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1474 : FirstCountableTopology (sp27) :=
  propLogic24 _ _ fact813 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1475 : SecondCountableTopology (sp27) :=
  propLogic24 _ _ fact814 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1476 : BaireSpace (sp27) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1477 : T0Space (sp27) :=
  propLogic24 _ _ fact816 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1478 : TopologyByExample.TDSpace (sp54) :=
  propLogic24 _ _ fact841 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1479 : Nonempty (sp66) := by
  have h3121 : Nonempty ℚ := condition140
  let : Nonempty ℚ := h3121
  have h3120 : Nonempty (sp66) := inferInstance
  exact h3120
private theorem fact1480 : ¬(T1Space (sp54)) :=
  have _h3122 : Nonempty (sp66) := condition1479
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1481 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h3125 : Nonempty (sp66) := condition1479
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1482 : ¬(T2Space (sp54)) :=
  have _h3128 : Nonempty (sp66) := condition1479
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1483 : TopologyByExample.DSpace (sp54) :=
  propLogic24 _ _ fact845 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1484 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic18 _ _ fact846 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1485 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic18 _ _ fact847 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1486 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic14 _ _ fact848 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1487 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic27 _ _ _ fact849 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1488 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic18 _ _ fact850 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1489 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic18 _ _ fact851 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1490 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic18 _ _ fact852 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1491 : ¬(CompactSpace (sp54)) :=
  propLogic18 _ _ fact853 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1492 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic18 _ _ fact854 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1493 : ¬(PrespectralSpace (sp54)) :=
  propLogic18 _ _ fact855 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1494 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic24 _ _ fact856 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1495 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic18 _ _ fact857 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1496 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3157 : Nonempty (sp66) := condition1479
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1497 : ¬(Finite (sp54)) :=
  propLogic18 _ _ fact859 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1498 : Countable (sp54) :=
  propLogic24 _ _ fact860 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1499 : FirstCountableTopology (sp54) :=
  propLogic24 _ _ fact861 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1500 : SecondCountableTopology (sp54) :=
  propLogic24 _ _ fact862 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1501 : BaireSpace (sp54) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1502 : T0Space (sp54) :=
  propLogic24 _ _ fact864 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1503 : TopologyByExample.TDSpace (sp64) :=
  propLogic9 _ _ Shared03.fact941 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1504 : ¬(T1Space (sp64)) :=
  have _h3174 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1505 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3177 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1506 : ¬(T2Space (sp64)) :=
  have _h3180 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1507 : TopologyByExample.DSpace (sp64) :=
  propLogic9 _ _ Shared03.fact933 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1508 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic9 _ _ Shared03.fact969 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1509 : TopologyByExample.SoberSpace (sp64) :=
  propLogic9 _ _ Shared03.fact938 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1510 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic5 _ _ Shared03.fact953 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1511 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic98 _ _ _ Shared03.fact968 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1512 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact955 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1513 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact954 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1514 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact965 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1515 : ¬(CompactSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact958 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1516 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact919 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1517 : ¬(PrespectralSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact959 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1518 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic9 _ _ Shared03.fact957 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1519 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic7 _ _ Shared03.fact967 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1520 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3209 : Nonempty ℚ := condition140
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1521 : ¬(Finite (sp64)) :=
  propLogic7 _ _ Shared03.fact966 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1522 : Countable (sp64) :=
  propLogic9 _ _ Shared03.fact31 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1523 : FirstCountableTopology (sp64) :=
  propLogic9 _ _ Shared03.fact33 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1524 : SecondCountableTopology (sp64) :=
  propLogic9 _ _ Shared03.fact34 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1525 : BaireSpace (sp64) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1526 : T0Space (sp64) :=
  propLogic9 _ _ Shared03.fact944 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1527 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic18 _ _ fact990 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1528 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3229 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1529 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3228 : Nonempty (CofiniteTopology ℕ) := condition1428
  let : Nonempty (CofiniteTopology ℕ) := h3228
  have h3230 : Nonempty TopologyByExample.NatTopScottSpace := condition1528
  let : Nonempty TopologyByExample.NatTopScottSpace := h3230
  have h3227 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1530 : Nonempty (sp28) := by
  have h3231 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1529
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3231
  have h3226 : Nonempty (sp28) := inferInstance
  exact h3226
private theorem fact1531 : ¬(T1Space (sp8)) :=
  have _h3232 : Nonempty (sp28) := condition1530
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1532 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h3235 : Nonempty (sp28) := condition1530
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1533 : ¬(T2Space (sp8)) :=
  have _h3238 : Nonempty (sp28) := condition1530
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1534 : TopologyByExample.DSpace (sp8) :=
  propLogic24 _ _ fact995 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1535 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic18 _ _ fact996 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1536 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic18 _ _ fact997 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1537 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic14 _ _ fact998 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1538 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic27 _ _ _ fact999 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1539 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic18 _ _ fact1000 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1540 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic18 _ _ fact1001 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1541 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic18 _ _ fact1002 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1542 : CompactSpace (sp8) :=
  propLogic24 _ _ fact1003 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1543 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic18 _ _ fact1004 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1544 : ¬(PrespectralSpace (sp8)) :=
  propLogic18 _ _ fact1005 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1545 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic24 _ _ fact1006 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1546 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic18 _ _ fact1007 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h3267 : Nonempty (sp28) := condition1530
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1548 : ¬(Finite (sp8)) :=
  propLogic18 _ _ fact1009 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1549 : Countable (sp8) :=
  propLogic24 _ _ fact1010 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1550 : FirstCountableTopology (sp8) :=
  propLogic24 _ _ fact1011 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1551 : SecondCountableTopology (sp8) :=
  propLogic24 _ _ fact1012 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1552 : BaireSpace (sp8) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1553 : T0Space (sp8) :=
  propLogic24 _ _ fact1014 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1554 : TopologyByExample.TDSpace (sp30) :=
  propLogic24 _ _ fact1015 («conditional_rule.closed-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1555 : Nonempty (sp56) := by
  have h3285 : Nonempty (CofiniteTopology ℕ) := condition1428
  let : Nonempty (CofiniteTopology ℕ) := h3285
  have h3284 : Nonempty (sp56) := inferInstance
  exact h3284
private theorem fact1556 : ¬(T1Space (sp30)) :=
  have _h3286 : Nonempty (sp56) := condition1555
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1557 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3289 : Nonempty (sp56) := condition1555
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1558 : ¬(T2Space (sp30)) :=
  have _h3292 : Nonempty (sp56) := condition1555
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1559 : TopologyByExample.DSpace (sp30) :=
  propLogic24 _ _ fact1020 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1560 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic18 _ _ fact1021 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1561 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic18 _ _ fact1022 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1562 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic14 _ _ fact1023 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1563 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic27 _ _ _ fact1024 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1564 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ fact1025 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1565 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ fact1026 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1566 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic18 _ _ fact1027 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1567 : CompactSpace (sp30) :=
  propLogic24 _ _ fact1028 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1568 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic18 _ _ fact1029 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1569 : ¬(PrespectralSpace (sp30)) :=
  propLogic18 _ _ fact1030 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1570 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic24 _ _ fact1031 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1571 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ fact1032 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1572 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3321 : Nonempty (sp56) := condition1555
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1573 : ¬(Finite (sp30)) :=
  propLogic18 _ _ fact1034 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1574 : Countable (sp30) :=
  propLogic24 _ _ fact1035 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1575 : FirstCountableTopology (sp30) :=
  propLogic24 _ _ fact1036 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1576 : SecondCountableTopology (sp30) :=
  propLogic24 _ _ fact1037 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1577 : BaireSpace (sp30) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1578 : T0Space (sp30) :=
  propLogic24 _ _ fact1039 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact1579 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic16 _ _ _ fact1145 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1580 : ¬(T1Space (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1581 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1582 : ¬(T2Space (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1583 : TopologyByExample.DSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1058 fact1153 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1584 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic22 _ _ _ Shared02.fact253 fact1152 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1585 : TopologyByExample.SoberSpace (sp57) :=
  propLogic22 _ _ _ Shared02.fact247 fact1151 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1586 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic16 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1587 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic16 _ _ _ fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1588 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic16 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1589 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic16 _ _ _ fact1161 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1590 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1040 fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1591 : ¬(CompactSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1592 : LocallyCompactSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1039 fact1167 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1593 : PrespectralSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1036 fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1594 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1093 fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1596 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1597 : ¬(Finite (sp57)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1598 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1599 : Countable (sp57) :=
  propLogic22 _ _ _ Shared03.fact1062 fact1598 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1600 : FirstCountableTopology (sp57) :=
  propLogic22 _ _ _ Shared03.fact1045 fact1181 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1601 : SecondCountableTopology (sp57) :=
  propLogic22 _ _ _ Shared03.fact1063 fact1180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1602 : BaireSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1116 fact1184 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1603 : T0Space (sp57) :=
  propLogic22 _ _ _ Shared03.fact1070 fact1150 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1604 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic15 _ _ _ fact1145 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1605 : ¬(T1Space (sp53)) :=
  propLogic25 _ _ _ Shared03.fact576 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1606 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact562 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1607 : ¬(T2Space (sp53)) :=
  propLogic25 _ _ _ Shared03.fact578 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1608 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact556 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact561 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1610 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic15 _ _ _ fact1157 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1612 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact565 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic15 _ _ _ fact1162 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic15 _ _ _ fact1161 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1615 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic62 _ _ _ fact1168 Shared03.fact548 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1616 : CompactSpace (sp53) :=
  propLogic62 _ _ _ fact1170 Shared03.fact541 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1617 : LocallyCompactSpace (sp53) :=
  propLogic62 _ _ _ fact1167 Shared03.fact547 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1618 : PrespectralSpace (sp53) :=
  propLogic62 _ _ _ fact1166 Shared03.fact544 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1619 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic62 _ _ _ fact1174 Shared02.fact146 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1620 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact583 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1621 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic25 _ _ _ Shared03.fact587 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1622 : ¬(Finite (sp53)) :=
  propLogic25 _ _ _ Shared02.fact162 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1623 : Countable (sp53) :=
  propLogic62 _ _ _ fact1598 Shared03.fact553 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1624 : FirstCountableTopology (sp53) :=
  propLogic62 _ _ _ fact1181 Shared03.fact558 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1625 : SecondCountableTopology (sp53) :=
  propLogic62 _ _ _ fact1180 Shared03.fact552 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1626 : BaireSpace (sp53) :=
  propLogic62 _ _ _ fact1184 Shared03.fact528 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1627 : T0Space (sp53) :=
  propLogic62 _ _ _ fact1150 Shared03.fact551 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1628 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic18 _ _ fact1579 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1629 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3435 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1630 : Nonempty (sp57) := by
  have h3436 : Nonempty TopologyByExample.KhalimskyLine := condition1629
  let : Nonempty TopologyByExample.KhalimskyLine := h3436
  have h3434 : Nonempty (sp57) := inferInstance
  exact h3434
private theorem fact1631 : ¬(T1Space (sp36)) :=
  have _h3437 : Nonempty (sp57) := condition1630
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3440 : Nonempty (sp57) := condition1630
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1633 : ¬(T2Space (sp36)) :=
  have _h3443 : Nonempty (sp57) := condition1630
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1634 : TopologyByExample.DSpace (sp36) :=
  propLogic24 _ _ fact1583 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1635 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic24 _ _ fact1584 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1636 : TopologyByExample.SoberSpace (sp36) :=
  propLogic24 _ _ fact1585 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1637 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic18 _ _ fact1586 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1638 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic18 _ _ fact1587 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1639 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic18 _ _ fact1588 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1640 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic18 _ _ fact1589 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1641 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ fact1590 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1642 : CompactSpace (sp36) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1643 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ fact1592 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1644 : PrespectralSpace (sp36) :=
  propLogic24 _ _ fact1593 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1645 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic24 _ _ fact1594 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1646 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic18 _ _ fact1595 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3472 : Nonempty (sp57) := condition1630
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1648 : ¬(Finite (sp36)) :=
  propLogic18 _ _ fact1597 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1649 : Countable (sp36) :=
  propLogic24 _ _ fact1599 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1650 : FirstCountableTopology (sp36) :=
  propLogic24 _ _ fact1600 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1651 : SecondCountableTopology (sp36) :=
  propLogic24 _ _ fact1601 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1652 : BaireSpace (sp36) :=
  propLogic24 _ _ fact1602 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1653 : T0Space (sp36) :=
  propLogic24 _ _ fact1603 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1654 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1655 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic2 _ _ fact1654 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1656 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1159 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1657 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic32 _ _ _ fact1165 fact1656 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1658 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1659 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic38 _ _ _ fact1170 fact1658 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1660 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1661 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1660 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1662 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1654 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1663 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic38 _ _ _ fact1661 fact1662 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1664 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1665 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1666 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact890 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1667 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact1666 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1668 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1669 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact1668 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1670 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact894 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1671 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h3516 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h3516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1672 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3519 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3520 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3519
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3520
  have h3518 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3519
    let h_nonempty := h3520
    exact (inferInstance))
  exact h3518
private theorem fact1673 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3517 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3521 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic16 _ _ _ Shared03.fact134 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1674 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3524 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3524
  have h3525 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3525
  have h3523 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1675 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3527 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3527
private theorem fact1676 : ¬(TopologyByExample.TDSpace (sp7)) :=
  have _h3526 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1673 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1677 : ¬(T1Space (sp7)) :=
  have _h3531 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3532 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic25 _ _ _ Shared03.fact781 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1678 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3535 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3536 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic83 _ _ _ Shared02.fact328 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1679 : ¬(T2Space (sp7)) :=
  have _h3539 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3540 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic25 _ _ _ Shared02.fact335 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1680 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3544 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3545 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic16 _ _ _ Shared03.fact116 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1681 : ¬(TopologyByExample.DSpace (sp7)) :=
  have _h3547 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3548 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1680 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1682 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3552 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3553 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic57 _ _ _ _ _ Shared03.fact229 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1683 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  have _h3555 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3556 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic26 _ _ _ _ _ fact1682 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1684 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3560 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3561 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic20 _ _ _ Shared03.fact230 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1685 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  have _h3563 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3564 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1684 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1686 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3568 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3569 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic20 _ _ _ Shared03.fact142 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1687 : ¬(AlexandrovDiscrete (sp7)) :=
  have _h3571 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3572 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1686 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3576 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3577 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic57 _ _ _ _ _ Shared03.fact221 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1689 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  have _h3579 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3580 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic26 _ _ _ _ _ fact1688 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1690 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3584 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3585 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic20 _ _ _ Shared03.fact149 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1691 : ¬(TopologyByExample.BSpace (sp7)) :=
  have _h3587 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3588 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1690 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1692 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3592 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3593 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic20 _ _ _ Shared03.fact148 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1693 : ¬(TopologyByExample.CSpace (sp7)) :=
  have _h3595 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3596 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1692 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1694 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared03.fact184 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1695 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic21 _ _ _ fact1694 Shared03.fact549 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1696 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared03.fact168 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1697 : CompactSpace (sp7) :=
  propLogic21 _ _ _ fact1696 Shared03.fact542 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1698 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared03.fact183 Shared03.fact111 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1699 : LocallyCompactSpace (sp7) :=
  propLogic21 _ _ _ fact1698 Shared03.fact529 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1700 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3612 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3613 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic16 _ _ _ Shared03.fact98 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1701 : ¬(PrespectralSpace (sp7)) :=
  have _h3615 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3616 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic15 _ _ _ fact1700 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1702 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  have _h3619 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3620 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic19 _ _ _ _ _ Shared03.fact539 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  have _h3623 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3624 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic25 _ _ _ Shared03.fact771 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1704 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3627 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3628 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic25 _ _ _ Shared02.fact338 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1705 : ¬(Finite (sp7)) :=
  have _h3631 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3632 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic25 _ _ _ Shared02.fact326 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1706 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared03.fact194 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1707 : Countable (sp7) :=
  propLogic21 _ _ _ fact1706 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1708 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3640 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic5 _ _ Shared03.fact141 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1709 : ¬(FirstCountableTopology (sp7)) :=
  have _h3642 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic5 _ _ fact1708 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1710 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3646 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic5 _ _ Shared03.fact225 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1711 : ¬(SecondCountableTopology (sp7)) :=
  have _h3648 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic5 _ _ fact1710 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1712 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3652 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1671
  have _h3653 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1672
  propLogic54 _ _ _ _ _ _ _ Shared03.fact445 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1713 : ¬(BaireSpace (sp7)) :=
  have _h3655 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1674
  have _h3656 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1675
  propLogic46 _ _ _ _ _ _ _ fact1712 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1714 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ Shared03.fact243 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1715 : T0Space (sp7) :=
  propLogic21 _ _ _ fact1714 Shared03.fact572 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1716 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact134 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1717 : ¬(T1Space (sp37)) :=
  propLogic16 _ _ _ Shared01.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1718 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic20 _ _ _ Shared02.fact471 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1719 : ¬(T2Space (sp37)) :=
  propLogic20 _ _ _ Shared02.fact481 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1720 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact116 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1721 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact229 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1722 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact230 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1723 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic20 _ _ _ Shared03.fact142 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1724 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact221 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1725 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact149 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1726 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact148 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1727 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic22 _ _ _ Shared03.fact184 Shared03.fact112 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1728 : CompactSpace (sp37) :=
  propLogic22 _ _ _ Shared03.fact168 Shared03.fact108 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1729 : LocallyCompactSpace (sp37) :=
  propLogic22 _ _ _ Shared03.fact183 Shared03.fact111 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1730 : ¬(PrespectralSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact98 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1731 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic22 _ _ _ Shared03.fact448 Shared03.fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1732 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic16 _ _ _ Shared03.fact128 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1733 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic20 _ _ _ Shared02.fact485 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1734 : ¬(Finite (sp37)) :=
  propLogic20 _ _ _ Shared03.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1735 : Countable (sp37) :=
  propLogic22 _ _ _ Shared03.fact194 Shared03.fact114 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1736 : ¬(FirstCountableTopology (sp37)) :=
  propLogic20 _ _ _ Shared03.fact141 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1737 : ¬(SecondCountableTopology (sp37)) :=
  propLogic20 _ _ _ Shared03.fact225 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1738 : ¬(BaireSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact445 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1739 : T0Space (sp37) :=
  propLogic22 _ _ _ Shared03.fact243 Shared03.fact118 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1740 : ¬(T1Space (sp15)) :=
  propLogic20 _ _ _ Shared03.fact137 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1741 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact126 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1742 : ¬(T2Space (sp15)) :=
  propLogic20 _ _ _ Shared03.fact138 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1743 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact129 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1744 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1745 : ¬(Finite (sp15)) :=
  propLogic20 _ _ _ Shared03.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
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
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact778, Shared00.fact781, Shared00.fact774, Shared00.fact782, Shared00.fact772, Shared00.fact783, Shared00.fact776, fact168, fact170, fact172, fact174, Shared00.fact771, fact177, Shared00.fact775, fact180, Shared00.fact767, fact183, fact185, fact187, fact189, Shared00.fact773, fact192, Shared00.fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared00.fact778) (dec_false Shared00.fact781) (dec_false Shared00.fact774) (dec_false Shared00.fact782) (dec_false Shared00.fact772) (dec_false Shared00.fact783) (dec_false Shared00.fact776) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_false fact174) (dec_true Shared00.fact771) (dec_false fact177) (dec_true Shared00.fact775) (dec_false fact180) (dec_false Shared00.fact767) (dec_false fact183) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_true Shared00.fact773) (dec_true fact192) (dec_false Shared00.fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact779, realises339⟩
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
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact356, fact357, fact358, fact359, fact361, fact362, fact363, fact364, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact368, realises368⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_true fact390) (dec_false fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact392, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact393, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact393) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_true fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact417, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact984, Shared03.fact985, Shared03.fact982, Shared03.fact986, Shared03.fact473, Shared03.fact498, Shared03.fact499, Shared03.fact972, Shared03.fact484, Shared03.fact974, Shared03.fact976, Shared03.fact980, Shared03.fact978, Shared03.fact979, Shared03.fact973, Shared03.fact977, Shared03.fact983, Shared03.fact987, Shared03.fact981, Shared03.fact971, Shared03.fact477, Shared03.fact476, Shared03.fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact984) (dec_false Shared03.fact985) (dec_false Shared03.fact982) (dec_false Shared03.fact986) (dec_false Shared03.fact473) (dec_false Shared03.fact498) (dec_false Shared03.fact499) (dec_false Shared03.fact972) (dec_true Shared03.fact484) (dec_false Shared03.fact974) (dec_true Shared03.fact976) (dec_true Shared03.fact980) (dec_false Shared03.fact978) (dec_true Shared03.fact979) (dec_false Shared03.fact973) (dec_true Shared03.fact977) (dec_false Shared03.fact983) (dec_false Shared03.fact987) (dec_false Shared03.fact981) (dec_false Shared03.fact971) (dec_true Shared03.fact477) (dec_true Shared03.fact476) (dec_false Shared03.fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact497, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_true fact430) (dec_true fact431) (dec_false fact432) (dec_true fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_false fact440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact441, realises402⟩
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
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared03.fact941, Shared03.fact932, Shared03.fact956, Shared03.fact52, Shared03.fact933, Shared03.fact969, Shared03.fact938, Shared03.fact953, Shared03.fact968, Shared03.fact955, Shared03.fact954, Shared03.fact965, Shared03.fact958, Shared03.fact919, Shared03.fact959, Shared03.fact957, Shared03.fact967, Shared03.fact970, Shared03.fact966, Shared03.fact31, Shared03.fact33, Shared03.fact34, Shared03.fact920⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared03.fact941) (dec_true Shared03.fact932) (dec_true Shared03.fact956) (dec_true Shared03.fact52) (dec_true Shared03.fact933) (dec_true Shared03.fact969) (dec_true Shared03.fact938) (dec_false Shared03.fact953) (dec_false Shared03.fact968) (dec_false Shared03.fact955) (dec_false Shared03.fact954) (dec_false Shared03.fact965) (dec_false Shared03.fact958) (dec_false Shared03.fact919) (dec_false Shared03.fact959) (dec_true Shared03.fact957) (dec_false Shared03.fact967) (dec_true Shared03.fact970) (dec_false Shared03.fact966) (dec_true Shared03.fact31) (dec_true Shared03.fact33) (dec_true Shared03.fact34) (dec_false Shared03.fact920)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared03.fact944, realises498⟩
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
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨Shared03.fact1268, fact1316, fact1317, fact1318, Shared03.fact1255, Shared03.fact1272, Shared03.fact1266, Shared03.fact1237, Shared03.fact1262, Shared03.fact1238, Shared03.fact1244, Shared03.fact1250, fact355, Shared03.fact1259, Shared03.fact1248, Shared03.fact1246, fact360, fact1319, fact1320, Shared03.fact1252, Shared03.fact1257, Shared03.fact1264, Shared03.fact1243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false Shared03.fact1268) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true Shared03.fact1255) (dec_true Shared03.fact1272) (dec_true Shared03.fact1266) (dec_false Shared03.fact1237) (dec_true Shared03.fact1262) (dec_false Shared03.fact1238) (dec_false Shared03.fact1244) (dec_true Shared03.fact1250) (dec_true fact355) (dec_true Shared03.fact1259) (dec_true Shared03.fact1248) (dec_false Shared03.fact1246) (dec_false fact360) (dec_false fact1319) (dec_false fact1320) (dec_false Shared03.fact1252) (dec_true Shared03.fact1257) (dec_true Shared03.fact1264) (dec_true Shared03.fact1243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, Shared03.fact1270, realises947⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_true fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1344, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1345, fact1347, fact1349, fact1353, fact1346, fact1348, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1345) (dec_false fact1347) (dec_false fact1349) (dec_false fact1353) (dec_false fact1346) (dec_false fact1348) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_false fact1361) (dec_false fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1373, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1397, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1398, fact1399, fact1401, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1400, fact1417, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1398) (dec_false fact1399) (dec_false fact1401) (dec_false fact1405) (dec_true fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1400) (dec_false fact1417) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1426, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1427, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1427) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1452, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1453, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1453) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1477, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1478, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1478) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1502, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_true fact1523) (dec_true fact1524) (dec_true fact1525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1526, realises1063⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1527, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1527) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1553, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1554, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1554) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1578, realises1068⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1599, fact1600, fact1601, fact1602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_true fact1602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1603, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1627, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1628, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1628) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1653, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact1145, fact1655, fact1657, fact1659, fact1153, fact1152, fact1151, fact1157, fact1159, fact1162, fact1161, fact1168, fact1170, fact1167, fact1166, fact1174, fact1165, fact1663, fact1656, fact1598, fact1181, fact1180, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact1145) (dec_false fact1655) (dec_false fact1657) (dec_false fact1659) (dec_true fact1153) (dec_true fact1152) (dec_true fact1151) (dec_false fact1157) (dec_false fact1159) (dec_false fact1162) (dec_false fact1161) (dec_true fact1168) (dec_true fact1170) (dec_true fact1167) (dec_true fact1166) (dec_true fact1174) (dec_true fact1165) (dec_false fact1663) (dec_false fact1656) (dec_true fact1598) (dec_true fact1181) (dec_true fact1180) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact1150, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact891, fact899, fact907, fact911, fact915, fact914, fact913, fact890, fact1664, fact902, fact1665, fact1667, fact909, fact1666, fact903, fact1669, fact1668, fact906, fact893, fact931, fact933, fact935, fact1670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact891) (dec_false fact899) (dec_false fact907) (dec_false fact911) (dec_true fact915) (dec_true fact914) (dec_true fact913) (dec_true fact890) (dec_true fact1664) (dec_true fact902) (dec_true fact1665) (dec_true fact1667) (dec_true fact909) (dec_true fact1666) (dec_true fact903) (dec_true fact1669) (dec_true fact1668) (dec_false fact906) (dec_true fact893) (dec_true fact931) (dec_true fact933) (dec_true fact935) (dec_true fact1670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact889, realises1115⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1676, fact1677, fact1678, fact1679, fact1681, fact1683, fact1685, fact1687, fact1689, fact1691, fact1693, fact1695, fact1697, fact1699, fact1701, fact1702, fact1703, fact1704, fact1705, fact1707, fact1709, fact1711, fact1713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679) (dec_false fact1681) (dec_false fact1683) (dec_false fact1685) (dec_false fact1687) (dec_false fact1689) (dec_false fact1691) (dec_false fact1693) (dec_true fact1695) (dec_true fact1697) (dec_true fact1699) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1707) (dec_false fact1709) (dec_false fact1711) (dec_false fact1713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1715, realises1127⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_false fact1730) (dec_true fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_true fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1739, realises1130⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨Shared01.fact1058, fact1740, fact1741, fact1742, Shared01.fact1046, Shared01.fact1062, Shared01.fact1056, Shared01.fact1025, Shared01.fact1052, Shared01.fact1027, Shared01.fact1034, Shared01.fact1042, Shared01.fact1038, Shared01.fact1051, Shared01.fact1040, Shared01.fact1036, fact1743, fact1744, fact1745, Shared01.fact1044, Shared01.fact1049, Shared01.fact1054, Shared01.fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false Shared01.fact1058) (dec_false fact1740) (dec_false fact1741) (dec_false fact1742) (dec_false Shared01.fact1046) (dec_false Shared01.fact1062) (dec_false Shared01.fact1056) (dec_false Shared01.fact1025) (dec_false Shared01.fact1052) (dec_false Shared01.fact1027) (dec_true Shared01.fact1034) (dec_true Shared01.fact1042) (dec_true Shared01.fact1038) (dec_true Shared01.fact1051) (dec_false Shared01.fact1040) (dec_true Shared01.fact1036) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_true Shared01.fact1044) (dec_true Shared01.fact1049) (dec_true Shared01.fact1054) (dec_true Shared01.fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, Shared01.fact1060, realises1134⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
