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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp18 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp22 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := (TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp32 := (ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp34 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp38 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp40 := (TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)
private noncomputable abbrev sp41 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp43 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp50 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp52 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp59 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp60 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp62 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp64 := (ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp65 := (ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp67 := (TopologyByExample.Pseudocircle) × (ℚ)
private noncomputable abbrev sp68 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp69 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact126 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1 : ¬(T1Space (sp61)) :=
  propLogic37 _ _ _ Shared02.fact367 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact366 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(T2Space (sp61)) :=
  propLogic37 _ _ _ Shared02.fact368 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : TopologyByExample.DSpace (sp61) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared02.fact120 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact123 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact124 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic37 _ _ _ Shared02.fact93 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic39 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact98 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact97 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact106 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact12 : ¬(CompactSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact104 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact13 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact107 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact14 : ¬(PrespectralSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact108 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact15 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic54 _ _ _ Shared01.fact652 Shared02.fact102 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact117 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact370 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact18 : ¬(Finite (sp61)) :=
  propLogic37 _ _ _ Shared02.fact111 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact19 : ¬(Countable (sp61)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact20 : ¬(FirstCountableTopology (sp61)) :=
  propLogic37 _ _ _ Shared02.fact92 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact21 : ¬(SecondCountableTopology (sp61)) :=
  propLogic37 _ _ _ Shared02.fact96 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact22 : ¬(BaireSpace (sp61)) :=
  propLogic37 _ _ _ Shared02.fact365 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact23 : T0Space (sp61) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared02.fact128 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact24 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic31 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty ℝ := by
  have h54 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition26 : Nonempty (ℝ × ℝ) := by
  have h55 : Nonempty ℝ := condition25
  let : Nonempty ℝ := h55
  have h56 : Nonempty ℝ := condition25
  let : Nonempty ℝ := h56
  have h53 : Nonempty (ℝ × ℝ) := inferInstance
  exact h53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition27 : Nonempty (sp61) := by
  have h57 : Nonempty (ℝ × ℝ) := condition26
  let : Nonempty (ℝ × ℝ) := h57
  have h52 : Nonempty (sp61) := inferInstance
  exact h52
private theorem fact28 : ¬(T1Space (sp39)) :=
  have _h58 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact29 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h61 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact30 : ¬(T2Space (sp39)) :=
  have _h64 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact31 : TopologyByExample.DSpace (sp39) :=
  propLogic33 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact32 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic31 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic31 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact34 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic31 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact35 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic31 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact36 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic31 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact37 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic31 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact38 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic31 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact39 : CompactSpace (sp39) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact40 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic31 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact41 : ¬(PrespectralSpace (sp39)) :=
  propLogic31 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact42 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic33 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact43 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic31 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h93 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact45 : ¬(Finite (sp39)) :=
  propLogic31 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact46 : ¬(Countable (sp39)) :=
  propLogic31 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact47 : ¬(FirstCountableTopology (sp39)) :=
  propLogic31 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact48 : ¬(SecondCountableTopology (sp39)) :=
  propLogic31 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact49 : ¬(BaireSpace (sp39)) :=
  propLogic31 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact50 : T0Space (sp39) :=
  propLogic33 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact51 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact776 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact52 : ¬(T1Space (sp42)) :=
  propLogic30 _ _ _ Shared02.fact778 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact53 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact769 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact54 : ¬(T2Space (sp42)) :=
  propLogic30 _ _ _ Shared02.fact779 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact55 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact766 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact780 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact57 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact775 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact58 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact59 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact62 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared02.fact763 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact63 : ¬(CompactSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact64 : LocallyCompactSpace (sp42) :=
  propLogic32 _ _ _ Shared01.fact667 Shared02.fact770 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact65 : ¬(PrespectralSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact66 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic32 _ _ _ Shared01.fact652 Shared02.fact760 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact67 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact68 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact69 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : ¬(Countable (sp42)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact71 : ¬(FirstCountableTopology (sp42)) :=
  propLogic30 _ _ _ Shared02.fact768 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact72 : ¬(SecondCountableTopology (sp42)) :=
  propLogic30 _ _ _ Shared02.fact774 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact73 : ¬(BaireSpace (sp42)) :=
  propLogic30 _ _ _ Shared02.fact757 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact74 : T0Space (sp42) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared02.fact777 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact75 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact895 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact76 : ¬(T1Space (sp53)) :=
  propLogic30 _ _ _ Shared00.fact898 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact889 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(T2Space (sp53)) :=
  propLogic30 _ _ _ Shared00.fact900 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : TopologyByExample.DSpace (sp53) :=
  propLogic32 _ _ _ Shared03.fact1155 Shared00.fact884 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact901 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact894 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact83 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact84 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared00.fact881 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact87 : ¬(CompactSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact88 : LocallyCompactSpace (sp53) :=
  propLogic32 _ _ _ Shared01.fact667 Shared00.fact890 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact89 : ¬(PrespectralSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact90 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic32 _ _ _ Shared01.fact652 Shared00.fact876 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact91 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact93 : ¬(Finite (sp53)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact94 : ¬(Countable (sp53)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : ¬(FirstCountableTopology (sp53)) :=
  propLogic30 _ _ _ Shared00.fact887 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : ¬(SecondCountableTopology (sp53)) :=
  propLogic30 _ _ _ Shared00.fact893 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact97 : ¬(BaireSpace (sp53)) :=
  propLogic30 _ _ _ Shared00.fact873 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : T0Space (sp53) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared00.fact896 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact99 : TopologyByExample.TDSpace (sp32) :=
  propLogic32 _ _ _ Shared02.fact893 Shared00.fact712 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact100 : ¬(T1Space (sp32)) :=
  propLogic30 _ _ _ Shared00.fact714 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic30 _ _ _ Shared00.fact709 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(T2Space (sp32)) :=
  propLogic30 _ _ _ Shared00.fact717 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact142 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact185 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact168 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic30 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact162 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact98 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact102 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic27 _ _ _ Shared02.fact517 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(CompactSpace (sp32)) :=
  propLogic27 _ _ _ Shared02.fact524 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic27 _ _ _ Shared02.fact508 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(PrespectralSpace (sp32)) :=
  propLogic27 _ _ _ Shared00.fact1141 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic32 _ _ _ Shared00.fact1139 Shared03.fact1014 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic27 _ _ _ Shared02.fact525 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic30 _ _ _ Shared00.fact720 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(Finite (sp32)) :=
  propLogic30 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : Countable (sp32) :=
  propLogic32 _ _ _ Shared02.fact503 Shared03.fact138 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(FirstCountableTopology (sp32)) :=
  propLogic30 _ _ _ Shared03.fact148 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(SecondCountableTopology (sp32)) :=
  propLogic30 _ _ _ Shared03.fact165 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(BaireSpace (sp32)) :=
  propLogic30 _ _ _ Shared00.fact703 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : T0Space (sp32) :=
  propLogic32 _ _ _ Shared02.fact529 Shared03.fact180 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : TopologyByExample.TDSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact893 Shared03.fact442 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact124 : ¬(T1Space (sp34)) :=
  propLogic37 _ _ _ Shared03.fact444 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact437 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact126 : ¬(T2Space (sp34)) :=
  propLogic37 _ _ _ Shared03.fact445 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact127 : TopologyByExample.DSpace (sp34) :=
  propLogic54 _ _ _ Shared02.fact887 Shared03.fact434 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact128 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact446 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact129 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact441 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact130 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic37 _ _ _ Shared03.fact426 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact131 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact132 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact427 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact133 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact429 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact134 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic39 _ _ _ Shared02.fact517 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact135 : ¬(CompactSpace (sp34)) :=
  propLogic39 _ _ _ Shared02.fact524 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact136 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic39 _ _ _ Shared02.fact508 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact137 : ¬(PrespectralSpace (sp34)) :=
  propLogic39 _ _ _ Shared00.fact1141 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact138 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic54 _ _ _ Shared00.fact1139 Shared03.fact430 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic39 _ _ _ Shared02.fact525 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact447 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact141 : ¬(Finite (sp34)) :=
  propLogic37 _ _ _ Shared03.fact435 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact142 : Countable (sp34) :=
  propLogic54 _ _ _ Shared02.fact503 Shared03.fact433 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact143 : ¬(FirstCountableTopology (sp34)) :=
  propLogic37 _ _ _ Shared03.fact436 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact144 : ¬(SecondCountableTopology (sp34)) :=
  propLogic37 _ _ _ Shared03.fact440 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact145 : ¬(BaireSpace (sp34)) :=
  propLogic37 _ _ _ Shared03.fact428 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact146 : T0Space (sp34) :=
  propLogic54 _ _ _ Shared02.fact529 Shared03.fact443 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact147 : TopologyByExample.TDSpace (sp59) :=
  propLogic54 _ _ _ Shared02.fact893 Shared03.fact21 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T1Space (sp59) :=
  propLogic54 _ _ _ Shared02.fact514 Shared03.fact12 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact16 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact150 : ¬(T2Space (sp59)) :=
  propLogic37 _ _ _ Shared03.fact23 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : TopologyByExample.DSpace (sp59) :=
  propLogic54 _ _ _ Shared02.fact887 Shared03.fact13 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact152 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact15 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact20 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact154 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic37 _ _ _ Shared03.fact1 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact18 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact3 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact2 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact158 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic39 _ _ _ Shared02.fact517 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(CompactSpace (sp59)) :=
  propLogic39 _ _ _ Shared02.fact524 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact160 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic39 _ _ _ Shared02.fact508 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : ¬(PrespectralSpace (sp59)) :=
  propLogic39 _ _ _ Shared00.fact1141 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact162 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic54 _ _ _ Shared00.fact1139 Shared03.fact6 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic39 _ _ _ Shared02.fact525 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact164 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(Finite (sp59)) :=
  propLogic37 _ _ _ Shared03.fact14 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact166 : Countable (sp59) :=
  propLogic54 _ _ _ Shared02.fact503 Shared03.fact11 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : ¬(FirstCountableTopology (sp59)) :=
  propLogic37 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact168 : ¬(SecondCountableTopology (sp59)) :=
  propLogic37 _ _ _ Shared03.fact19 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : ¬(BaireSpace (sp59)) :=
  propLogic37 _ _ _ Shared03.fact4 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact170 : T0Space (sp59) :=
  propLogic54 _ _ _ Shared02.fact529 Shared03.fact22 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact171 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic27 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(T1Space (sp14)) :=
  propLogic27 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact173 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic27 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : ¬(T2Space (sp14)) :=
  propLogic27 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic30 _ _ _ Shared01.fact744 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic30 _ _ _ Shared01.fact769 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic30 _ _ _ Shared01.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic27 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic30 _ _ _ Shared01.fact756 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact180 : TopologyByExample.BSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact679 Shared01.fact720 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact181 : TopologyByExample.CSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact680 Shared01.fact726 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact689 Shared01.fact739 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact183 : CompactSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact687 Shared01.fact733 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact184 : LocallyCompactSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact681 Shared01.fact755 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact185 : PrespectralSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact688 Shared01.fact736 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic32 _ _ _ Shared00.fact686 Shared01.fact730 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact187 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic27 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic27 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact189 : ¬(Finite (sp14)) :=
  propLogic27 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(Countable (sp14)) :=
  propLogic27 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : FirstCountableTopology (sp14) :=
  propLogic32 _ _ _ Shared00.fact691 Shared01.fact750 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(SecondCountableTopology (sp14)) :=
  propLogic30 _ _ _ Shared01.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact193 : ¬(BaireSpace (sp14)) :=
  propLogic30 _ _ _ Shared01.fact723 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : T0Space (sp14) :=
  propLogic32 _ _ _ Shared00.fact675 Shared01.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : TopologyByExample.TDSpace (sp41) :=
  propLogic32 _ _ _ Shared03.fact1158 Shared01.fact834 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact196 : ¬(T1Space (sp41)) :=
  propLogic30 _ _ _ Shared01.fact837 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact197 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic30 _ _ _ Shared01.fact827 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact198 : ¬(T2Space (sp41)) :=
  propLogic30 _ _ _ Shared01.fact838 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : TopologyByExample.DSpace (sp41) :=
  propLogic32 _ _ _ Shared03.fact1155 Shared01.fact824 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ _ Shared01.fact839 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ _ Shared01.fact833 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared01.fact822 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : ¬(CompactSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : LocallyCompactSpace (sp41) :=
  propLogic32 _ _ _ Shared01.fact667 Shared01.fact828 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : ¬(PrespectralSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic30 _ _ _ Shared01.fact820 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact213 : ¬(Finite (sp41)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact214 : ¬(Countable (sp41)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact215 : FirstCountableTopology (sp41) :=
  propLogic32 _ _ _ Shared01.fact666 Shared01.fact826 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact216 : SecondCountableTopology (sp41) :=
  propLogic32 _ _ _ Shared01.fact672 Shared01.fact832 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact217 : ¬(BaireSpace (sp41)) :=
  propLogic30 _ _ _ Shared01.fact818 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact218 : T0Space (sp41) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared01.fact835 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h446 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition220 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h448 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h448
private theorem fact221 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h447 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h449 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic34 _ _ _ Shared00.fact692 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact222 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic30 _ _ _ fact221 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact223 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic34 _ _ _ fact222 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact224 : ¬(T1Space (sp2)) :=
  propLogic29 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact225 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact982 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact226 : ¬(T2Space (sp2)) :=
  propLogic29 _ _ _ Shared03.fact1007 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact227 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact972 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact228 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact1008 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact229 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact994 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact230 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h468 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h469 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic34 _ _ _ Shared00.fact678 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact231 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic30 _ _ _ fact230 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact232 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic34 _ _ _ fact231 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact233 : TopologyByExample.CSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact583 Shared00.fact680 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact234 : TopologyByExample.DSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact586 Shared00.fact682 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact235 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic13 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp48)))
private theorem fact236 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact1181 fact235 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact237 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact990 fact236 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact238 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic27 _ _ _ Shared02.fact1054 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic34 _ _ _ fact238 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic27 _ _ _ Shared02.fact1053 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic34 _ _ _ fact240 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact242 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact122 Shared00.fact689 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact243 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic32 _ _ _ Shared02.fact1064 fact242 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact244 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact971 fact243 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact245 : ¬(CompactSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact964 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact246 : LocallyCompactSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact121 Shared00.fact681 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact247 : LocallyCompactSpace (sp20) :=
  propLogic32 _ _ _ Shared02.fact1063 fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact248 : LocallyCompactSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact983 fact247 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact249 : PrespectralSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact584 Shared00.fact688 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact250 : PrespectralSpace (sp20) :=
  propLogic32 _ _ _ Shared02.fact1061 fact249 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact251 : PrespectralSpace (sp2) :=
  propLogic53 _ _ _ Shared03.fact968 fact250 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact252 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h514 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h515 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic61 _ _ _ _ _ Shared03.fact105 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact253 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic30 _ _ _ fact252 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact254 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic34 _ _ _ fact253 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact255 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact985 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact1009 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact257 : ¬(Finite (sp2)) :=
  propLogic29 _ _ _ Shared03.fact974 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact258 : ¬(Countable (sp48)) :=
  have _h528 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h529 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic34 _ _ _ Shared00.fact677 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact259 : ¬(Countable (sp20)) :=
  propLogic30 _ _ _ fact258 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact260 : ¬(Countable (sp2)) :=
  propLogic34 _ _ _ fact259 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact261 : FirstCountableTopology (sp48) :=
  propLogic6 _ _ _ Shared03.fact588 Shared00.fact691 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact262 : FirstCountableTopology (sp20) :=
  propLogic32 _ _ _ Shared03.fact1173 fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact263 : FirstCountableTopology (sp2) :=
  propLogic53 _ _ _ Shared03.fact976 fact262 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact264 : SecondCountableTopology (sp48) :=
  propLogic6 _ _ _ Shared03.fact595 Shared00.fact676 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact265 : SecondCountableTopology (sp20) :=
  propLogic32 _ _ _ Shared03.fact1172 fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact266 : SecondCountableTopology (sp2) :=
  propLogic53 _ _ _ Shared03.fact993 fact265 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact267 : ¬(BaireSpace (sp2)) :=
  propLogic29 _ _ _ Shared03.fact960 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact268 : T0Space (sp48) :=
  propLogic6 _ _ _ Shared03.fact176 Shared00.fact675 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact269 : T0Space (sp20) :=
  propLogic32 _ _ _ Shared03.fact1205 fact268 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact270 : T0Space (sp2) :=
  propLogic53 _ _ _ Shared03.fact997 fact269 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact271 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1277 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact272 : ¬(T1Space (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1279 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1273 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact274 : ¬(T2Space (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1280 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact1390 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact1403 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact1400 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact278 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1263 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact1397 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact280 : TopologyByExample.BSpace (sp0) :=
  propLogic53 _ _ _ Shared00.fact1264 Shared00.fact1374 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact281 : TopologyByExample.CSpace (sp0) :=
  propLogic53 _ _ _ Shared00.fact1265 Shared00.fact1379 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact282 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic53 _ _ _ Shared00.fact1269 Shared00.fact1389 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact283 : ¬(CompactSpace (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1267 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact284 : LocallyCompactSpace (sp0) :=
  propLogic53 _ _ _ Shared00.fact1274 Shared00.fact1395 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact285 : PrespectralSpace (sp0) :=
  propLogic53 _ _ _ Shared00.fact1268 Shared00.fact1387 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact286 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact1382 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1275 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1281 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact289 : ¬(Finite (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1271 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact290 : ¬(Countable (sp0)) :=
  propLogic29 _ _ _ Shared00.fact1270 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact291 : FirstCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared00.fact1272 Shared00.fact1393 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact292 : SecondCountableTopology (sp0) :=
  propLogic53 _ _ _ Shared00.fact1276 Shared00.fact1399 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact293 : ¬(BaireSpace (sp0)) :=
  propLogic34 _ _ _ Shared00.fact1375 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact294 : T0Space (sp0) :=
  propLogic53 _ _ _ Shared00.fact1278 Shared00.fact1402 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact295 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic37 _ _ _ fact221 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact296 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic37 _ _ _ fact295 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact297 : ¬(T1Space (sp11)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact299 : ¬(T2Space (sp11)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact300 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact301 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic37 _ _ _ fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact302 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic37 _ _ _ fact302 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact305 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic37 _ _ _ fact304 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact306 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic37 _ _ _ fact230 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact307 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic37 _ _ _ fact306 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact308 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact989 fact235 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact309 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact988 fact308 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact310 : TopologyByExample.BSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact581 Shared00.fact679 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact311 : TopologyByExample.BSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact1121 fact310 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact312 : TopologyByExample.BSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact966 fact311 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact313 : TopologyByExample.CSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact1124 fact233 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact314 : TopologyByExample.CSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact986 fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact315 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact130 fact242 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact316 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact970 fact315 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact317 : ¬(CompactSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact318 : LocallyCompactSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact129 fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact319 : LocallyCompactSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact969 fact318 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact320 : PrespectralSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact704 fact249 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact321 : PrespectralSpace (sp11) :=
  propLogic54 _ _ _ Shared03.fact967 fact320 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact322 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic37 _ _ _ fact252 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact323 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic37 _ _ _ fact322 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact326 : ¬(Finite (sp11)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact327 : ¬(Countable (sp28)) :=
  propLogic37 _ _ _ fact258 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact328 : ¬(Countable (sp11)) :=
  propLogic37 _ _ _ fact327 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact329 : FirstCountableTopology (sp28) :=
  propLogic54 _ _ _ Shared03.fact883 fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact330 : FirstCountableTopology (sp11) :=
  propLogic54 _ _ _ Shared03.fact975 fact329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact331 : SecondCountableTopology (sp28) :=
  propLogic54 _ _ _ Shared03.fact892 fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact332 : SecondCountableTopology (sp11) :=
  propLogic54 _ _ _ Shared03.fact992 fact331 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact333 : ¬(BaireSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact334 : ¬(BaireSpace (sp11)) :=
  propLogic37 _ _ _ fact333 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact335 : T0Space (sp28) :=
  propLogic54 _ _ _ Shared03.fact179 fact268 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact336 : T0Space (sp11) :=
  propLogic54 _ _ _ Shared03.fact996 fact335 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact337 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic37 _ _ _ fact222 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact338 : ¬(T1Space (sp9)) :=
  propLogic39 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact340 : ¬(T2Space (sp9)) :=
  propLogic39 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact341 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact344 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic37 _ _ _ fact231 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact345 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact989 fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic37 _ _ _ fact238 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic37 _ _ _ fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact348 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact130 fact243 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact349 : CompactSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact111 Shared00.fact687 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact350 : CompactSpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact1281 fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact351 : CompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact116 fact350 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact352 : LocallyCompactSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact129 fact247 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact353 : PrespectralSpace (sp9) :=
  propLogic54 _ _ _ Shared03.fact704 fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact354 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic37 _ _ _ fact253 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h724 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h725 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic29 _ _ _ Shared03.fact158 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact356 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic30 _ _ _ fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic37 _ _ _ fact356 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact359 : ¬(Finite (sp9)) :=
  propLogic39 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact360 : ¬(Countable (sp9)) :=
  propLogic37 _ _ _ fact259 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact361 : FirstCountableTopology (sp9) :=
  propLogic54 _ _ _ Shared03.fact883 fact262 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact362 : SecondCountableTopology (sp9) :=
  propLogic54 _ _ _ Shared03.fact892 fact265 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact363 : ¬(BaireSpace (sp9)) :=
  propLogic39 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact364 : T0Space (sp9) :=
  propLogic54 _ _ _ Shared03.fact179 fact269 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact365 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact366 : ¬(T1Space (sp4)) :=
  propLogic27 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact367 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact368 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact369 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1390 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact370 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1403 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact371 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1400 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact372 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic27 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact373 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1397 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact374 : TopologyByExample.BSpace (sp4) :=
  propLogic32 _ _ _ Shared00.fact679 Shared00.fact1374 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact375 : TopologyByExample.CSpace (sp4) :=
  propLogic32 _ _ _ Shared00.fact680 Shared00.fact1379 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact376 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared00.fact689 Shared00.fact1389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact377 : CompactSpace (sp4) :=
  propLogic32 _ _ _ Shared00.fact687 Shared00.fact1384 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact378 : LocallyCompactSpace (sp4) :=
  propLogic32 _ _ _ Shared00.fact681 Shared00.fact1395 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact379 : PrespectralSpace (sp4) :=
  propLogic32 _ _ _ Shared00.fact688 Shared00.fact1387 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact380 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1382 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact381 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact382 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact383 : ¬(Finite (sp4)) :=
  propLogic27 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact384 : ¬(Countable (sp4)) :=
  propLogic27 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact385 : FirstCountableTopology (sp4) :=
  propLogic32 _ _ _ Shared00.fact691 Shared00.fact1393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact386 : SecondCountableTopology (sp4) :=
  propLogic32 _ _ _ Shared00.fact676 Shared00.fact1399 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact387 : ¬(BaireSpace (sp4)) :=
  propLogic30 _ _ _ Shared00.fact1375 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact388 : T0Space (sp4) :=
  propLogic32 _ _ _ Shared00.fact675 Shared00.fact1402 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact389 : ¬(T1Space (sp28)) :=
  propLogic39 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact390 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact391 : ¬(T2Space (sp28)) :=
  propLogic39 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact392 : CompactSpace (sp28) :=
  propLogic54 _ _ _ Shared03.fact116 fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic37 _ _ _ fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic39 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact395 : ¬(Finite (sp28)) :=
  propLogic39 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact396 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic37 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact397 : ¬(T1Space (sp63)) :=
  propLogic37 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact398 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic37 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact399 : ¬(T2Space (sp63)) :=
  propLogic37 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact400 : TopologyByExample.DSpace (sp63) :=
  propLogic54 _ _ _ Shared02.fact887 Shared00.fact682 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact401 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic54 _ _ _ Shared02.fact901 Shared00.fact684 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact402 : TopologyByExample.SoberSpace (sp63) :=
  propLogic54 _ _ _ Shared02.fact516 Shared00.fact683 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic37 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact404 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic39 _ _ _ Shared00.fact1154 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact405 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic39 _ _ _ Shared00.fact1133 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact406 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic39 _ _ _ Shared00.fact1132 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact407 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic39 _ _ _ Shared02.fact517 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact408 : ¬(CompactSpace (sp63)) :=
  propLogic39 _ _ _ Shared02.fact524 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact409 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic39 _ _ _ Shared02.fact508 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact410 : ¬(PrespectralSpace (sp63)) :=
  propLogic39 _ _ _ Shared00.fact1141 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact411 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic54 _ _ _ Shared00.fact1139 Shared00.fact686 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic37 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact413 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic37 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact414 : ¬(Finite (sp63)) :=
  propLogic37 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact415 : ¬(Countable (sp63)) :=
  propLogic37 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact416 : FirstCountableTopology (sp63) :=
  propLogic54 _ _ _ Shared01.fact421 Shared00.fact691 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact417 : SecondCountableTopology (sp63) :=
  propLogic54 _ _ _ Shared01.fact422 Shared00.fact676 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact418 : ¬(BaireSpace (sp63)) :=
  propLogic39 _ _ _ Shared02.fact509 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact419 : T0Space (sp63) :=
  propLogic54 _ _ _ Shared02.fact529 Shared00.fact675 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact420 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic31 _ _ fact396 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition421 : Nonempty ℚ := by
  have h857 : Nonempty ℚ := inferInstance
  exact h857
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition422 : Nonempty (sp63) := by
  have h858 : Nonempty ℚ := condition421
  let : Nonempty ℚ := h858
  have h856 : Nonempty (sp63) := inferInstance
  exact h856
private theorem fact423 : ¬(T1Space (sp45)) :=
  have _h859 : Nonempty (sp63) := condition422
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact424 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h862 : Nonempty (sp63) := condition422
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact425 : ¬(T2Space (sp45)) :=
  have _h865 : Nonempty (sp63) := condition422
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact426 : TopologyByExample.DSpace (sp45) :=
  propLogic33 _ _ fact400 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact427 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic33 _ _ fact401 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact428 : TopologyByExample.SoberSpace (sp45) :=
  propLogic33 _ _ fact402 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact429 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic31 _ _ fact403 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact430 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic31 _ _ fact404 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact431 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ fact405 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact432 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ fact406 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact433 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ fact407 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact434 : CompactSpace (sp45) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact435 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ fact409 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact436 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ fact410 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact437 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic33 _ _ fact411 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact438 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ fact412 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact439 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h894 : Nonempty (sp63) := condition422
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact440 : ¬(Finite (sp45)) :=
  propLogic31 _ _ fact414 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact441 : ¬(Countable (sp45)) :=
  propLogic31 _ _ fact415 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact442 : FirstCountableTopology (sp45) :=
  propLogic33 _ _ fact416 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact443 : SecondCountableTopology (sp45) :=
  propLogic33 _ _ fact417 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact444 : ¬(BaireSpace (sp45)) :=
  propLogic31 _ _ fact418 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact445 : T0Space (sp45) :=
  propLogic33 _ _ fact419 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact446 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic37 _ _ _ Shared02.fact1149 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact447 : ¬(T1Space (sp64)) :=
  propLogic37 _ _ _ Shared01.fact1031 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic37 _ _ _ Shared01.fact1028 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact449 : ¬(T2Space (sp64)) :=
  propLogic37 _ _ _ Shared01.fact1032 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact450 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1168 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact451 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1202 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact452 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic37 _ _ _ Shared03.fact1203 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact453 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic39 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact454 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic39 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact455 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic39 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact456 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic39 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact457 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared02.fact1146 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact458 : ¬(CompactSpace (sp64)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact459 : LocallyCompactSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact667 Shared02.fact1145 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact460 : ¬(PrespectralSpace (sp64)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact461 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic54 _ _ _ Shared01.fact652 Shared02.fact534 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact463 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic39 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact464 : ¬(Finite (sp64)) :=
  propLogic39 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact465 : ¬(Countable (sp64)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact466 : FirstCountableTopology (sp64) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact1171 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact467 : SecondCountableTopology (sp64) :=
  propLogic54 _ _ _ Shared01.fact672 Shared03.fact1170 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact468 : ¬(BaireSpace (sp64)) :=
  propLogic37 _ _ _ Shared02.fact1138 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact469 : T0Space (sp64) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact1201 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact470 : TopologyByExample.TDSpace (sp65) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact726 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : ¬(T1Space (sp65)) :=
  propLogic37 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : ¬(T2Space (sp65)) :=
  propLogic37 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact477 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic39 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic39 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic39 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact480 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic39 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact481 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact130 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact482 : ¬(CompactSpace (sp65)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact483 : LocallyCompactSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact484 : ¬(PrespectralSpace (sp65)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact485 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic54 _ _ _ Shared01.fact652 Shared02.fact376 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact486 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(Finite (sp65)) :=
  propLogic37 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(Countable (sp65)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : FirstCountableTopology (sp65) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact883 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : SecondCountableTopology (sp65) :=
  propLogic54 _ _ _ Shared01.fact672 Shared03.fact892 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(BaireSpace (sp65)) :=
  propLogic37 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : T0Space (sp65) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact179 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact954 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(T1Space (sp51)) :=
  propLogic30 _ _ _ Shared01.fact810 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic30 _ _ _ Shared01.fact804 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(T2Space (sp51)) :=
  propLogic30 _ _ _ Shared01.fact812 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : TopologyByExample.DSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact1155 Shared03.fact942 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact958 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact952 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared02.fact921 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(CompactSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : LocallyCompactSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact667 Shared02.fact933 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(PrespectralSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic32 _ _ _ Shared01.fact652 Shared03.fact936 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : ¬(Finite (sp51)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(Countable (sp51)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : FirstCountableTopology (sp51) :=
  propLogic32 _ _ _ Shared01.fact666 Shared03.fact945 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : SecondCountableTopology (sp51) :=
  propLogic32 _ _ _ Shared01.fact672 Shared03.fact950 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(BaireSpace (sp51)) :=
  propLogic30 _ _ _ Shared01.fact789 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : T0Space (sp51) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared03.fact956 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : TopologyByExample.TDSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared00.fact573 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact519 : ¬(T1Space (sp55)) :=
  propLogic37 _ _ _ Shared00.fact576 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact520 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact566 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact521 : ¬(T2Space (sp55)) :=
  propLogic37 _ _ _ Shared00.fact577 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact522 : TopologyByExample.DSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared00.fact558 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact523 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact578 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact524 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact572 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact525 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic37 _ _ _ Shared00.fact534 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact526 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact570 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact527 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact541 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact528 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact529 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared00.fact556 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact530 : ¬(CompactSpace (sp55)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact531 : LocallyCompactSpace (sp55) :=
  propLogic54 _ _ _ Shared01.fact667 Shared00.fact567 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact532 : ¬(PrespectralSpace (sp55)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact533 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic54 _ _ _ Shared01.fact652 Shared00.fact551 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact534 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact535 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact579 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact536 : ¬(Finite (sp55)) :=
  propLogic37 _ _ _ Shared00.fact562 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact537 : ¬(Countable (sp55)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact538 : FirstCountableTopology (sp55) :=
  propLogic54 _ _ _ Shared01.fact666 Shared00.fact565 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact539 : SecondCountableTopology (sp55) :=
  propLogic54 _ _ _ Shared01.fact672 Shared00.fact571 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact540 : ¬(BaireSpace (sp55)) :=
  propLogic37 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact541 : T0Space (sp55) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared00.fact575 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact542 : TopologyByExample.TDSpace (sp69) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared03.fact561 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact543 : T1Space (sp69) :=
  propLogic54 _ _ _ Shared01.fact678 Shared03.fact528 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic37 _ _ _ Shared02.fact312 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact545 : ¬(T2Space (sp69)) :=
  propLogic37 _ _ _ Shared02.fact316 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : TopologyByExample.DSpace (sp69) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared03.fact540 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact557 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact558 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic37 _ _ _ Shared03.fact1077 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact550 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact1078 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact1050 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact1049 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact677 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : ¬(CompactSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : LocallyCompactSpace (sp69) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact676 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(PrespectralSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic54 _ _ _ Shared01.fact652 Shared02.fact295 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic37 _ _ _ Shared02.fact318 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(Finite (sp69)) :=
  propLogic37 _ _ _ Shared02.fact309 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : ¬(Countable (sp69)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : FirstCountableTopology (sp69) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact546 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact563 : SecondCountableTopology (sp69) :=
  propLogic54 _ _ _ Shared01.fact672 Shared03.fact545 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact564 : ¬(BaireSpace (sp69)) :=
  propLogic37 _ _ _ Shared03.fact531 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact565 : T0Space (sp69) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact564 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact566 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic31 _ _ fact446 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition567 : Nonempty (sp64) := by
  have h1152 : Nonempty (ℝ × ℝ) := condition26
  let : Nonempty (ℝ × ℝ) := h1152
  have h1151 : Nonempty (sp64) := inferInstance
  exact h1151
private theorem fact568 : ¬(T1Space (sp46)) :=
  have _h1153 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1156 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact570 : ¬(T2Space (sp46)) :=
  have _h1159 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact571 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic31 _ _ fact450 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic31 _ _ fact451 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic31 _ _ fact452 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact574 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic31 _ _ fact453 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic31 _ _ fact454 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic31 _ _ fact455 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic31 _ _ fact456 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact578 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic33 _ _ fact457 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact579 : CompactSpace (sp46) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact580 : LocallyCompactSpace (sp46) :=
  propLogic33 _ _ fact459 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact581 : ¬(PrespectralSpace (sp46)) :=
  propLogic31 _ _ fact460 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact582 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic33 _ _ fact461 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1188 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact585 : ¬(Finite (sp46)) :=
  propLogic31 _ _ fact464 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact586 : ¬(Countable (sp46)) :=
  propLogic31 _ _ fact465 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact587 : FirstCountableTopology (sp46) :=
  propLogic33 _ _ fact466 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact588 : SecondCountableTopology (sp46) :=
  propLogic33 _ _ fact467 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact589 : ¬(BaireSpace (sp46)) :=
  propLogic31 _ _ fact468 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact590 : T0Space (sp46) :=
  propLogic33 _ _ fact469 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact591 : TopologyByExample.TDSpace (sp56) :=
  propLogic33 _ _ fact542 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition592 : Nonempty (sp69) := by
  have h1206 : Nonempty (ℝ × ℝ) := condition26
  let : Nonempty (ℝ × ℝ) := h1206
  have h1205 : Nonempty (sp69) := inferInstance
  exact h1205
private theorem fact593 : ¬(T1Space (sp56)) :=
  have _h1207 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1210 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact595 : ¬(T2Space (sp56)) :=
  have _h1213 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact596 : TopologyByExample.DSpace (sp56) :=
  propLogic33 _ _ fact546 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic31 _ _ fact547 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic31 _ _ fact548 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact599 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic31 _ _ fact549 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic31 _ _ fact550 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic31 _ _ fact551 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic31 _ _ fact552 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic33 _ _ fact553 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact604 : CompactSpace (sp56) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact605 : LocallyCompactSpace (sp56) :=
  propLogic33 _ _ fact555 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact606 : ¬(PrespectralSpace (sp56)) :=
  propLogic31 _ _ fact556 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact607 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic33 _ _ fact557 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic31 _ _ fact558 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1242 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact610 : ¬(Finite (sp56)) :=
  propLogic31 _ _ fact560 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact611 : ¬(Countable (sp56)) :=
  propLogic31 _ _ fact561 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact612 : FirstCountableTopology (sp56) :=
  propLogic33 _ _ fact562 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact613 : SecondCountableTopology (sp56) :=
  propLogic33 _ _ fact563 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact614 : ¬(BaireSpace (sp56)) :=
  propLogic31 _ _ fact564 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact615 : T0Space (sp56) :=
  propLogic33 _ _ fact565 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact616 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1277 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact617 : ¬(T1Space (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1279 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1273 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact619 : ¬(T2Space (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1280 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact620 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact1066 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact1077 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact1072 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact623 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1263 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact624 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact988 Shared00.fact697 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact625 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic53 _ _ _ fact624 Shared02.fact1070 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact1055 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact1057 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact628 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic53 _ _ _ Shared00.fact1269 Shared02.fact1065 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact629 : ¬(CompactSpace (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1267 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact630 : LocallyCompactSpace (sp7) :=
  propLogic53 _ _ _ Shared00.fact1274 Shared02.fact1069 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact631 : PrespectralSpace (sp7) :=
  propLogic53 _ _ _ Shared00.fact1268 Shared02.fact1062 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact632 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic53 _ _ _ Shared00.fact1266 Shared02.fact1058 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact633 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1275 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact634 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1281 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact635 : ¬(Finite (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1271 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact636 : ¬(Countable (sp7)) :=
  propLogic29 _ _ _ Shared00.fact1270 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact637 : FirstCountableTopology (sp7) :=
  propLogic53 _ _ _ Shared00.fact1272 Shared02.fact1067 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact638 : SecondCountableTopology (sp7) :=
  propLogic53 _ _ _ Shared00.fact1276 Shared02.fact1071 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact639 : ¬(BaireSpace (sp7)) :=
  propLogic34 _ _ _ Shared02.fact1056 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact640 : T0Space (sp7) :=
  propLogic53 _ _ _ Shared00.fact1278 Shared02.fact1074 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact641 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic39 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic37 _ _ _ fact641 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact643 : ¬(T1Space (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact645 : ¬(T2Space (sp27)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact646 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact141 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic37 _ _ _ fact646 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic37 _ _ _ fact648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact651 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic37 _ _ _ fact650 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact652 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic39 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact653 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic37 _ _ _ fact652 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact654 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact697 Shared03.fact989 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact655 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact988 fact654 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact656 : TopologyByExample.BSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact679 Shared03.fact1121 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact657 : TopologyByExample.BSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact966 fact656 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact658 : TopologyByExample.CSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact680 Shared03.fact1124 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact659 : TopologyByExample.CSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact986 fact658 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact689 Shared03.fact130 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact970 fact660 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact662 : ¬(CompactSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact663 : LocallyCompactSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact681 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : LocallyCompactSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact969 fact663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact665 : PrespectralSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact688 Shared03.fact704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : PrespectralSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact967 fact665 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact667 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact686 Shared02.fact376 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic54 _ _ _ Shared03.fact1012 fact667 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact671 : ¬(Finite (sp27)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact672 : ¬(Countable (sp49)) :=
  propLogic39 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(Countable (sp27)) :=
  propLogic37 _ _ _ fact672 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact674 : FirstCountableTopology (sp49) :=
  propLogic54 _ _ _ Shared00.fact691 Shared03.fact883 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : FirstCountableTopology (sp27) :=
  propLogic54 _ _ _ Shared03.fact975 fact674 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact676 : SecondCountableTopology (sp49) :=
  propLogic54 _ _ _ Shared00.fact676 Shared03.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : SecondCountableTopology (sp27) :=
  propLogic54 _ _ _ Shared03.fact992 fact676 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact678 : ¬(BaireSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(BaireSpace (sp27)) :=
  propLogic37 _ _ _ fact678 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact680 : T0Space (sp49) :=
  propLogic54 _ _ _ Shared00.fact675 Shared03.fact179 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : T0Space (sp27) :=
  propLogic54 _ _ _ Shared03.fact996 fact680 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact682 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic27 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact683 : ¬(T1Space (sp30)) :=
  propLogic27 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact684 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic27 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact685 : ¬(T2Space (sp30)) :=
  propLogic27 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact686 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic30 _ _ _ Shared03.fact1066 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic30 _ _ _ Shared03.fact1088 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact688 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic30 _ _ _ Shared03.fact1083 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact689 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic27 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact690 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic30 _ _ _ Shared03.fact1079 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact691 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic30 _ _ _ Shared03.fact1051 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact692 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic30 _ _ _ Shared03.fact1053 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact693 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic32 _ _ _ Shared00.fact689 Shared03.fact1062 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact694 : CompactSpace (sp30) :=
  propLogic32 _ _ _ Shared00.fact687 Shared03.fact1058 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact695 : LocallyCompactSpace (sp30) :=
  propLogic32 _ _ _ Shared00.fact681 Shared03.fact1071 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact696 : PrespectralSpace (sp30) :=
  propLogic32 _ _ _ Shared00.fact688 Shared03.fact1060 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact697 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic32 _ _ _ Shared00.fact686 Shared03.fact1056 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic27 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic27 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact700 : ¬(Finite (sp30)) :=
  propLogic27 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact701 : ¬(Countable (sp30)) :=
  propLogic27 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact702 : FirstCountableTopology (sp30) :=
  propLogic32 _ _ _ Shared00.fact691 Shared03.fact1069 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact703 : SecondCountableTopology (sp30) :=
  propLogic32 _ _ _ Shared00.fact676 Shared03.fact1081 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact704 : ¬(BaireSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact682 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact705 : T0Space (sp30) :=
  propLogic32 _ _ _ Shared00.fact675 Shared03.fact1086 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact706 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic27 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact707 : ¬(T1Space (sp19)) :=
  propLogic27 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact708 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic27 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact709 : ¬(T2Space (sp19)) :=
  propLogic27 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact710 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic30 _ _ _ Shared02.fact1066 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact711 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic30 _ _ _ Shared02.fact1077 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact712 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic30 _ _ _ Shared02.fact1072 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact713 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic27 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact714 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact697 Shared02.fact1070 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact715 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic30 _ _ _ Shared02.fact1055 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact716 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic30 _ _ _ Shared02.fact1057 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact717 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact689 Shared02.fact1065 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact718 : CompactSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact687 Shared02.fact1060 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact719 : LocallyCompactSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact681 Shared02.fact1069 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact720 : PrespectralSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact688 Shared02.fact1062 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact721 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic32 _ _ _ Shared00.fact686 Shared02.fact1058 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact722 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic27 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic27 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact724 : ¬(Finite (sp19)) :=
  propLogic27 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact725 : ¬(Countable (sp19)) :=
  propLogic27 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact726 : FirstCountableTopology (sp19) :=
  propLogic32 _ _ _ Shared00.fact691 Shared02.fact1067 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact727 : SecondCountableTopology (sp19) :=
  propLogic32 _ _ _ Shared00.fact676 Shared02.fact1071 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact728 : ¬(BaireSpace (sp19)) :=
  propLogic30 _ _ _ Shared02.fact1056 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact729 : T0Space (sp19) :=
  propLogic32 _ _ _ Shared00.fact675 Shared02.fact1074 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact730 : ¬(T1Space (sp49)) :=
  propLogic37 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact731 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact732 : ¬(T2Space (sp49)) :=
  propLogic37 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact733 : CompactSpace (sp49) :=
  propLogic54 _ _ _ Shared00.fact687 Shared03.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic39 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic37 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact736 : ¬(Finite (sp49)) :=
  propLogic37 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (sp50))) :=
  propLogic37 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact738 : ¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (sp50))) :=
  propLogic39 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact739 : TopologyByExample.TDSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact597 Shared03.fact726 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(T1Space (sp52)) :=
  propLogic37 _ _ _ Shared03.fact730 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact885 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(T2Space (sp52)) :=
  propLogic37 _ _ _ Shared03.fact901 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact895 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : AlexandrovDiscrete (sp52) :=
  propLogic54 _ _ _ Shared03.fact120 Shared03.fact128 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : TopologyByExample.BSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact581 Shared03.fact1121 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : TopologyByExample.CSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact583 Shared03.fact1124 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact122 Shared03.fact130 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : CompactSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact111 Shared03.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : LocallyCompactSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact121 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : PrespectralSpace (sp52) :=
  propLogic54 _ _ _ Shared03.fact584 Shared03.fact704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic39 _ _ _ Shared03.fact158 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact905 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(Finite (sp52)) :=
  propLogic37 _ _ _ Shared03.fact880 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : FirstCountableTopology (sp52) :=
  propLogic54 _ _ _ Shared03.fact588 Shared03.fact883 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : SecondCountableTopology (sp52) :=
  propLogic54 _ _ _ Shared03.fact595 Shared03.fact892 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : ¬(BaireSpace (sp52)) :=
  propLogic37 _ _ _ Shared03.fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact759 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact760 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic46 _ _ _ fact758 fact759 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact761 : TopologyByExample.TDSpace (sp67) :=
  propLogic6 _ _ _ fact760 Shared02.fact893 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact762 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact763 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic10 _ _ _ fact762 fact758 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact764 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact765 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact766 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic18 _ _ fact765 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact767 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact764 fact766 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact768 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic41 _ _ _ fact763 fact767 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition769 : Nonempty TopologyByExample.Pseudocircle := by
  have h1553 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1553
private theorem fact770 : ¬(T1Space (sp67)) :=
  have _h1554 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1555 : Nonempty ℚ := condition421
  propLogic29 _ _ _ fact768 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact771 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact772 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact771 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact773 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact774 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic18 _ _ fact773 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact775 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact764 fact774 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact776 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic66 _ _ _ fact772 fact775 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact777 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1568 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1569 : Nonempty ℚ := condition421
  propLogic58 _ _ _ fact776 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact778 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact762 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact779 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact780 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact778 fact779 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact781 : ¬(T2Space (sp67)) :=
  have _h1576 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1577 : Nonempty ℚ := condition421
  propLogic29 _ _ _ fact780 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact782 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic10 _ _ _ fact762 fact758 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact783 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact782 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact784 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ _ fact758 fact783 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact785 : TopologyByExample.DSpace (sp67) :=
  propLogic6 _ _ _ fact784 Shared02.fact887 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact786 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic6 _ _ _ fact783 Shared02.fact901 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact787 : TopologyByExample.SoberSpace (sp67) :=
  propLogic6 _ _ _ fact782 Shared02.fact516 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact788 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h1592 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1593 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared00.fact1131 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h1596 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1597 : Nonempty ℚ := condition421
  propLogic62 _ _ _ _ _ Shared00.fact1154 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h1600 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1601 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared00.fact1133 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h1604 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1605 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared00.fact1132 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact792 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h1608 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1609 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared02.fact517 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact793 : ¬(CompactSpace (sp67)) :=
  have _h1612 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1613 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared02.fact524 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact794 : ¬(LocallyCompactSpace (sp67)) :=
  have _h1616 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1617 : Nonempty ℚ := condition421
  propLogic99 _ _ _ Shared02.fact508 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact795 : ¬(PrespectralSpace (sp67)) :=
  have _h1620 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1621 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared00.fact1141 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact796 : TopologyByExample.CoherentSpace (sp67) :=
  have _h1624 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1625 : Nonempty ℚ := condition421
  propLogic132 _ _ _ _ _ fact762 Shared00.fact1139 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h1628 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1629 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared02.fact525 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1632 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1633 : Nonempty ℚ := condition421
  propLogic29 _ _ _ fact775 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact799 : ¬(Finite (sp67)) :=
  have _h1636 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1637 : Nonempty ℚ := condition421
  propLogic34 _ _ _ Shared02.fact522 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact800 : Countable TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact762 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact801 : Countable (sp67) :=
  propLogic6 _ _ _ fact800 Shared02.fact503 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact802 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact803 : FirstCountableTopology (sp67) :=
  propLogic6 _ _ _ fact802 Shared01.fact421 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact804 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact805 : SecondCountableTopology (sp67) :=
  propLogic6 _ _ _ fact804 Shared01.fact422 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact806 : ¬(BaireSpace (sp67)) :=
  have _h1652 : Nonempty TopologyByExample.Pseudocircle := condition769
  have _h1653 : Nonempty ℚ := condition421
  propLogic60 _ _ _ _ _ _ _ Shared02.fact509 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact807 : T0Space (sp67) :=
  propLogic6 _ _ _ fact758 Shared02.fact529 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact808 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact809 : ¬(T1Space (sp37)) :=
  have _h1660 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1663 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact811 : ¬(T2Space (sp37)) :=
  have _h1666 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact812 : TopologyByExample.DSpace (sp37) :=
  propLogic33 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic28 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic36 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic31 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact820 : ¬(CompactSpace (sp37)) :=
  propLogic31 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact821 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact822 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact823 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic33 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1695 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact826 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact827 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact828 : ¬(FirstCountableTopology (sp37)) :=
  propLogic31 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact829 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact830 : BaireSpace (sp37) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact831 : T0Space (sp37) :=
  propLogic33 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact832 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic15 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact833 : ¬(T1Space (sp24)) :=
  propLogic18 _ _ fact832 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp24)))
private theorem fact834 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic15 _ _ fact32 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact834 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact836 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp39)))
private theorem fact837 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp39)) :=
  have _h1722 : Nonempty (sp61) := condition27
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp61)))
private theorem fact838 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic16 _ _ fact837 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp39)))
private theorem fact839 : ¬(T2Space (sp24)) :=
  propLogic23 _ _ _ fact836 fact838 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact840 : TopologyByExample.DSpace (sp24) :=
  propLogic20 _ _ fact31 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact841 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic15 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact842 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic16 _ _ fact34 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact843 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic107 _ _ _ fact35 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact844 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact845 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic15 _ _ fact37 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact846 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic15 _ _ fact38 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact847 : CompactSpace (sp24) :=
  propLogic20 _ _ fact39 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact848 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic15 _ _ fact40 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact849 : ¬(PrespectralSpace (sp24)) :=
  propLogic15 _ _ fact41 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact850 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic20 _ _ fact42 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic15 _ _ fact43 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact852 : LocallyPathConnectedSpace (sp24) :=
  propLogic12 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp39)))
private theorem fact853 : LocallyConnectedSpace (sp24) :=
  propLogic1 _ _ fact852 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact854 : CountablyCompactSpace (sp39) :=
  propLogic12 _ («conditional_rule.open-extension-countably-compact» (X := (sp61)))
private theorem fact855 : CountablyCompactSpace (sp24) :=
  propLogic20 _ _ fact854 («conditional_rule.closed-extension-countably-compact» (X := (sp39)))
private theorem fact856 : ¬(FirstCountableTopology (sp24)) :=
  propLogic15 _ _ fact47 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact857 : ¬(PerfectlyNormalSpace (sp24)) :=
  propLogic25 _ _ _ fact855 fact856 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp24)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic25 _ _ _ fact853 fact857 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp24)))
private theorem fact859 : ¬(Finite (sp24)) :=
  propLogic15 _ _ fact45 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact860 : ¬(Countable (sp24)) :=
  propLogic15 _ _ fact46 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact861 : ¬(SecondCountableTopology (sp24)) :=
  propLogic15 _ _ fact48 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact862 : BaireSpace (sp24) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact863 : T0Space (sp24) :=
  propLogic20 _ _ fact50 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact864 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic30 _ _ _ Shared02.fact672 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact865 : ¬(T1Space (sp31)) :=
  propLogic30 _ _ _ Shared02.fact675 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact866 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic30 _ _ _ Shared02.fact666 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact867 : ¬(T2Space (sp31)) :=
  propLogic30 _ _ _ Shared02.fact676 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact868 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic30 _ _ _ Shared02.fact663 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact869 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic30 _ _ _ Shared02.fact677 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact870 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic30 _ _ _ Shared02.fact670 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact871 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic27 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact872 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic27 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact873 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic27 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact874 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic27 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact875 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic32 _ _ _ Shared03.fact1149 Shared02.fact661 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact876 : ¬(CompactSpace (sp31)) :=
  propLogic27 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact877 : LocallyCompactSpace (sp31) :=
  propLogic32 _ _ _ Shared01.fact667 Shared02.fact667 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact878 : ¬(PrespectralSpace (sp31)) :=
  propLogic27 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact879 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic32 _ _ _ Shared01.fact652 Shared02.fact656 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact880 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic27 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact881 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic27 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact882 : ¬(Finite (sp31)) :=
  propLogic27 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact883 : ¬(Countable (sp31)) :=
  propLogic27 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact884 : ¬(FirstCountableTopology (sp31)) :=
  propLogic30 _ _ _ Shared02.fact665 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact885 : ¬(SecondCountableTopology (sp31)) :=
  propLogic30 _ _ _ Shared02.fact669 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact886 : BaireSpace (sp31) :=
  propLogic32 _ _ _ Shared01.fact646 Shared02.fact653 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact887 : T0Space (sp31) :=
  propLogic32 _ _ _ Shared03.fact1161 Shared02.fact674 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact888 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : ¬(T1Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact928 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic37 _ _ _ Shared03.fact924 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact891 : ¬(T2Space (sp66)) :=
  propLogic37 _ _ _ Shared03.fact929 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : TopologyByExample.DSpace (sp66) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared03.fact922 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact679 Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : TopologyByExample.SoberSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact674 Shared03.fact920 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact895 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic39 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact896 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact897 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact898 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact899 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact917 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact900 : ¬(CompactSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact901 : LocallyCompactSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact916 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact902 : ¬(PrespectralSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact903 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact652 Shared03.fact913 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact904 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic39 _ _ _ Shared01.fact680 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact906 : ¬(Finite (sp66)) :=
  propLogic39 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact907 : ¬(Countable (sp66)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact908 : ¬(FirstCountableTopology (sp66)) :=
  propLogic37 _ _ _ Shared03.fact907 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact909 : ¬(SecondCountableTopology (sp66)) :=
  propLogic37 _ _ _ Shared03.fact926 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact910 : BaireSpace (sp66) :=
  propLogic54 _ _ _ Shared01.fact646 Shared03.fact911 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact911 : T0Space (sp66) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact919 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact912 : TopologyByExample.TDSpace (sp17) :=
  propLogic33 _ _ Shared00.fact1486 («conditional_rule.closed-extension-t-d» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition913 : Nonempty ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) := by
  have h1874 : Nonempty ℚ := condition421
  let : Nonempty ℚ := h1874
  have h1873 : Nonempty ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) := inferInstance
  exact h1873
private theorem fact914 : ¬(T1Space (sp17)) :=
  have _h1875 : Nonempty ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition913
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact915 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1878 : Nonempty ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition913
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact916 : ¬(T2Space (sp17)) :=
  have _h1881 : Nonempty ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition913
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact917 : TopologyByExample.DSpace (sp17) :=
  propLogic33 _ _ Shared00.fact1470 («conditional_rule.closed-extension-d-space» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact918 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1490 («conditional_rule.closed-extension-well-filtered» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact919 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1483 («conditional_rule.closed-extension-sober» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact920 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic28 _ _ Shared00.fact1457 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact921 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic36 _ _ _ Shared00.fact1479 («conditional_rule.closed-extension-scott» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact922 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1459 («conditional_rule.closed-extension-b-space» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact923 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1461 («conditional_rule.closed-extension-c-space» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact924 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1466 («conditional_rule.closed-extension-core-compact» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact925 : ¬(CompactSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1464 («conditional_rule.closed-extension-compact» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact926 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1475 («conditional_rule.closed-extension-locally-compact» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact927 : ¬(PrespectralSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1465 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact928 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1463 («conditional_rule.closed-extension-coherent» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact929 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ Shared00.fact1477 («conditional_rule.closed-extension-noetherian» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact930 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1910 : Nonempty ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition913
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact931 : ¬(Finite (sp17)) :=
  propLogic31 _ _ Shared00.fact1472 («conditional_rule.closed-extension-finite» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact932 : Countable (sp17) :=
  propLogic33 _ _ Shared00.fact1468 («conditional_rule.closed-extension-countable» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact933 : ¬(FirstCountableTopology (sp17)) :=
  propLogic31 _ _ Shared00.fact1474 («conditional_rule.closed-extension-first-countable» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact934 : ¬(SecondCountableTopology (sp17)) :=
  propLogic31 _ _ Shared00.fact1481 («conditional_rule.closed-extension-second-countable» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact935 : BaireSpace (sp17) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact936 : T0Space (sp17) :=
  propLogic33 _ _ Shared00.fact1488 («conditional_rule.closed-extension-t0» (X := ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
private theorem fact937 : TopologyByExample.TDSpace (sp16) :=
  propLogic33 _ _ fact99 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition938 : Nonempty (sp32) := by
  have h1928 : Nonempty ℚ := condition421
  let : Nonempty ℚ := h1928
  have h1927 : Nonempty (sp32) := inferInstance
  exact h1927
private theorem fact939 : ¬(T1Space (sp16)) :=
  have _h1929 : Nonempty (sp32) := condition938
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1932 : Nonempty (sp32) := condition938
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact941 : ¬(T2Space (sp16)) :=
  have _h1935 : Nonempty (sp32) := condition938
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact942 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic31 _ _ fact103 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact104 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact105 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic28 _ _ fact106 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic36 _ _ _ fact107 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact108 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact109 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact949 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic31 _ _ fact110 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact950 : ¬(CompactSpace (sp16)) :=
  propLogic31 _ _ fact111 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact951 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic31 _ _ fact112 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact952 : ¬(PrespectralSpace (sp16)) :=
  propLogic31 _ _ fact113 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact953 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic33 _ _ fact114 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact115 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1964 : Nonempty (sp32) := condition938
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact956 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact117 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact957 : Countable (sp16) :=
  propLogic33 _ _ fact118 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact958 : ¬(FirstCountableTopology (sp16)) :=
  propLogic31 _ _ fact119 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact959 : ¬(SecondCountableTopology (sp16)) :=
  propLogic31 _ _ fact120 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact960 : BaireSpace (sp16) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact961 : T0Space (sp16) :=
  propLogic33 _ _ fact122 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact962 : TopologyByExample.TDSpace (sp33) :=
  propLogic33 _ _ fact147 («conditional_rule.closed-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition963 : Nonempty (sp59) := by
  have h1982 : Nonempty ℚ := condition421
  let : Nonempty ℚ := h1982
  have h1981 : Nonempty (sp59) := inferInstance
  exact h1981
private theorem fact964 : ¬(T1Space (sp33)) :=
  have _h1983 : Nonempty (sp59) := condition963
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp59)))
private theorem fact965 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1986 : Nonempty (sp59) := condition963
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp59)))
private theorem fact966 : ¬(T2Space (sp33)) :=
  have _h1989 : Nonempty (sp59) := condition963
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp59)))
private theorem fact967 : TopologyByExample.DSpace (sp33) :=
  propLogic33 _ _ fact151 («conditional_rule.closed-extension-d-space» (X := (sp59)))
private theorem fact968 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic31 _ _ fact152 («conditional_rule.closed-extension-well-filtered» (X := (sp59)))
private theorem fact969 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic31 _ _ fact153 («conditional_rule.closed-extension-sober» (X := (sp59)))
private theorem fact970 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic28 _ _ fact154 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp59)))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic36 _ _ _ fact155 («conditional_rule.closed-extension-scott» (X := (sp59)))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic31 _ _ fact156 («conditional_rule.closed-extension-b-space» (X := (sp59)))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic31 _ _ fact157 («conditional_rule.closed-extension-c-space» (X := (sp59)))
private theorem fact974 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic31 _ _ fact158 («conditional_rule.closed-extension-core-compact» (X := (sp59)))
private theorem fact975 : ¬(CompactSpace (sp33)) :=
  propLogic31 _ _ fact159 («conditional_rule.closed-extension-compact» (X := (sp59)))
private theorem fact976 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic31 _ _ fact160 («conditional_rule.closed-extension-locally-compact» (X := (sp59)))
private theorem fact977 : ¬(PrespectralSpace (sp33)) :=
  propLogic31 _ _ fact161 («conditional_rule.closed-extension-compact-open-basis» (X := (sp59)))
private theorem fact978 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic33 _ _ fact162 («conditional_rule.closed-extension-coherent» (X := (sp59)))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic31 _ _ fact163 («conditional_rule.closed-extension-noetherian» (X := (sp59)))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2018 : Nonempty (sp59) := condition963
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact981 : ¬(Finite (sp33)) :=
  propLogic31 _ _ fact165 («conditional_rule.closed-extension-finite» (X := (sp59)))
private theorem fact982 : Countable (sp33) :=
  propLogic33 _ _ fact166 («conditional_rule.closed-extension-countable» (X := (sp59)))
private theorem fact983 : ¬(FirstCountableTopology (sp33)) :=
  propLogic31 _ _ fact167 («conditional_rule.closed-extension-first-countable» (X := (sp59)))
private theorem fact984 : ¬(SecondCountableTopology (sp33)) :=
  propLogic31 _ _ fact168 («conditional_rule.closed-extension-second-countable» (X := (sp59)))
private theorem fact985 : BaireSpace (sp33) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp59)))
private theorem fact986 : T0Space (sp33) :=
  propLogic33 _ _ fact170 («conditional_rule.closed-extension-t0» (X := (sp59)))
private theorem fact987 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact988 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic37 _ _ _ fact987 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact989 : ¬(T1Space (sp36)) :=
  propLogic39 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact990 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic39 _ _ _ Shared01.fact288 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact991 : ¬(T2Space (sp36)) :=
  propLogic39 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact992 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact993 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact994 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact993 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact995 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic6 _ _ _ fact992 fact994 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact996 : TopologyByExample.DSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact276 fact995 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact997 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact314 fact994 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact998 : TopologyByExample.SoberSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact301 fact993 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact999 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic26 _ _ _ fact992 fact987 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1000 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic37 _ _ _ fact999 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1001 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic37 _ _ _ fact1001 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1004 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic2 _ _ fact1003 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1005 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic37 _ _ _ fact1004 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1006 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic37 _ _ _ fact1003 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1007 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1008 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1009 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic0 _ _ fact1008 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1010 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1009 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1011 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact273 fact1010 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1012 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1013 : CompactSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact264 fact1012 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1014 : LocallyCompactSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact289 fact1009 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1015 : PrespectralSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact268 fact1008 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1016 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1017 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact261 fact1016 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1018 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic39 _ _ _ Shared01.fact277 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic39 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1020 : ¬(Finite (sp36)) :=
  propLogic39 _ _ _ Shared01.fact278 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1021 : ¬(Countable (sp36)) :=
  propLogic39 _ _ _ Shared01.fact275 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1022 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1023 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1024 : FirstCountableTopology (sp36) :=
  propLogic54 _ _ _ Shared01.fact283 fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1025 : ¬(SecondCountableTopology (sp36)) :=
  propLogic39 _ _ _ Shared01.fact295 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1026 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1027 : BaireSpace (sp36) :=
  propLogic54 _ _ _ Shared01.fact257 fact1026 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1028 : T0Space (sp36) :=
  propLogic54 _ _ _ Shared01.fact307 fact992 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1029 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1180 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1030 : ¬(T1Space (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1182 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1031 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1175 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1032 : ¬(T2Space (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1183 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1033 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1095 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1034 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic34 _ _ _ fact1033 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1035 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1036 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic34 _ _ _ fact1035 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1037 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1108 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1038 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic34 _ _ _ fact1037 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1039 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1166 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1040 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact1235 fact235 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1041 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact1234 fact1040 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1167 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1169 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic54 _ _ _ Shared01.fact1226 fact242 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1045 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic53 _ _ _ Shared01.fact1172 fact1044 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1046 : ¬(CompactSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1170 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1047 : LocallyCompactSpace (sp23) :=
  propLogic54 _ _ _ Shared01.fact1225 fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1048 : LocallyCompactSpace (sp1) :=
  propLogic53 _ _ _ Shared01.fact1176 fact1047 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1049 : PrespectralSpace (sp23) :=
  propLogic54 _ _ _ Shared01.fact1218 fact249 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1050 : PrespectralSpace (sp1) :=
  propLogic53 _ _ _ Shared01.fact1171 fact1049 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1051 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic37 _ _ _ fact252 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1052 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic34 _ _ _ fact1051 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1053 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1177 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1054 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1184 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1055 : ¬(Finite (sp1)) :=
  propLogic29 _ _ _ Shared01.fact1173 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1056 : ¬(Countable (sp23)) :=
  propLogic37 _ _ _ fact258 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1057 : ¬(Countable (sp1)) :=
  propLogic34 _ _ _ fact1056 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1058 : FirstCountableTopology (sp23) :=
  propLogic54 _ _ _ Shared03.fact1098 fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1059 : FirstCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared03.fact1228 fact1058 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1060 : SecondCountableTopology (sp23) :=
  propLogic54 _ _ _ Shared03.fact1104 fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1061 : SecondCountableTopology (sp1) :=
  propLogic53 _ _ _ Shared03.fact1241 fact1060 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1062 : BaireSpace (sp48) :=
  have _h2167 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h2168 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic63 _ _ _ _ _ _ _ Shared03.fact582 Shared00.fact681 Shared00.fact684 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1063 : BaireSpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact1090 fact1062 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1064 : BaireSpace (sp1) :=
  propLogic53 _ _ _ Shared03.fact1213 fact1063 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1065 : T0Space (sp23) :=
  propLogic54 _ _ _ Shared03.fact1106 fact268 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1066 : T0Space (sp1) :=
  propLogic53 _ _ _ Shared03.fact1247 fact1065 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1067 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic37 _ _ _ fact222 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1068 : ¬(T1Space (sp8)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1069 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1070 : ¬(T2Space (sp8)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1071 : TopologyByExample.DSpace (sp20) :=
  propLogic32 _ _ _ Shared02.fact1245 fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1072 : TopologyByExample.DSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact987 fact1071 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1073 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact600 Shared00.fact684 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1074 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic32 _ _ _ Shared02.fact1252 fact1073 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1075 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic54 _ _ _ Shared01.fact347 fact1074 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1076 : TopologyByExample.SoberSpace (sp48) :=
  propLogic6 _ _ _ Shared03.fact596 Shared00.fact683 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1077 : TopologyByExample.SoberSpace (sp20) :=
  propLogic32 _ _ _ Shared02.fact1248 fact1076 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1078 : TopologyByExample.SoberSpace (sp8) :=
  propLogic54 _ _ _ Shared01.fact341 fact1077 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic37 _ _ _ fact231 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1080 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact988 fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ _ fact238 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic37 _ _ _ fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact970 fact243 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1084 : ¬(CompactSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1085 : LocallyCompactSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact969 fact247 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1086 : PrespectralSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact967 fact250 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1087 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic37 _ _ _ fact253 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1090 : ¬(Finite (sp8)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1091 : ¬(Countable (sp8)) :=
  propLogic37 _ _ _ fact259 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1092 : FirstCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared03.fact975 fact262 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1093 : SecondCountableTopology (sp8) :=
  propLogic54 _ _ _ Shared03.fact992 fact265 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1094 : BaireSpace (sp20) :=
  propLogic32 _ _ _ Shared03.fact1212 fact1062 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1095 : BaireSpace (sp8) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1094 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1096 : T0Space (sp8) :=
  propLogic54 _ _ _ Shared03.fact996 fact269 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1097 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic27 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1098 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic37 _ _ _ fact1097 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1099 : ¬(T1Space (sp3)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1100 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1101 : ¬(T2Space (sp3)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1102 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic30 _ _ _ Shared01.fact700 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1103 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic37 _ _ _ fact1102 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ _ Shared01.fact714 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1105 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic37 _ _ _ fact1104 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1106 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ _ Shared01.fact708 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1107 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic37 _ _ _ fact1106 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1108 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic27 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1109 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic37 _ _ _ fact1108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1110 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic30 _ _ _ Shared01.fact705 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1111 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic37 _ _ _ fact1110 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1112 : TopologyByExample.BSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact679 Shared01.fact686 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1113 : TopologyByExample.BSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact966 fact1112 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1114 : TopologyByExample.CSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact680 Shared01.fact692 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1115 : TopologyByExample.CSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact986 fact1114 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1116 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact689 Shared01.fact698 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1117 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact970 fact1116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1118 : ¬(CompactSpace (sp3)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1119 : LocallyCompactSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact681 Shared01.fact704 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1120 : LocallyCompactSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact969 fact1119 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1121 : PrespectralSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact688 Shared01.fact697 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : PrespectralSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact967 fact1121 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1123 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic30 _ _ _ Shared01.fact693 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic37 _ _ _ fact1123 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1127 : ¬(Finite (sp3)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1128 : ¬(Countable (sp12)) :=
  propLogic27 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1129 : ¬(Countable (sp3)) :=
  propLogic37 _ _ _ fact1128 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1130 : FirstCountableTopology (sp12) :=
  propLogic32 _ _ _ Shared00.fact691 Shared01.fact702 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1131 : FirstCountableTopology (sp3) :=
  propLogic54 _ _ _ Shared03.fact975 fact1130 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1132 : SecondCountableTopology (sp12) :=
  propLogic32 _ _ _ Shared00.fact676 Shared01.fact707 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1133 : SecondCountableTopology (sp3) :=
  propLogic54 _ _ _ Shared03.fact992 fact1132 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1134 : BaireSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact685 Shared01.fact691 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1135 : BaireSpace (sp3) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1134 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1136 : T0Space (sp12) :=
  propLogic32 _ _ _ Shared00.fact675 Shared01.fact711 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1137 : T0Space (sp3) :=
  propLogic54 _ _ _ Shared03.fact996 fact1136 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1138 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic37 _ _ _ fact221 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1139 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic37 _ _ _ fact1138 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1140 : ¬(T1Space (sp10)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1141 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1142 : ¬(T2Space (sp10)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1143 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic37 _ _ _ fact1033 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1144 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic37 _ _ _ fact1035 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1145 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic37 _ _ _ fact1037 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1146 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic37 _ _ _ fact230 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic37 _ _ _ fact1146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1148 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact988 fact1040 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1149 : TopologyByExample.BSpace (sp23) :=
  propLogic54 _ _ _ Shared00.fact506 fact310 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1150 : TopologyByExample.BSpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact966 fact1149 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1151 : TopologyByExample.CSpace (sp23) :=
  propLogic54 _ _ _ Shared00.fact508 fact233 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1152 : TopologyByExample.CSpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact986 fact1151 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1153 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact970 fact1044 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1154 : ¬(CompactSpace (sp10)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1155 : LocallyCompactSpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact969 fact1047 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1156 : PrespectralSpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact967 fact1049 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1157 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic37 _ _ _ fact1051 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1160 : ¬(Finite (sp10)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1161 : ¬(Countable (sp10)) :=
  propLogic37 _ _ _ fact1056 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1162 : FirstCountableTopology (sp10) :=
  propLogic54 _ _ _ Shared03.fact975 fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1163 : SecondCountableTopology (sp10) :=
  propLogic54 _ _ _ Shared03.fact992 fact1060 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1164 : BaireSpace (sp10) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1063 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1165 : T0Space (sp10) :=
  propLogic54 _ _ _ Shared03.fact996 fact1065 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1166 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic37 _ _ _ fact221 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1167 : ¬(T1Space (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1168 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1169 : ¬(T2Space (sp26)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1170 : TopologyByExample.DSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact987 fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1171 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact347 fact1073 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1172 : TopologyByExample.SoberSpace (sp26) :=
  propLogic54 _ _ _ Shared01.fact341 fact1076 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1173 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic37 _ _ _ fact230 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1174 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact988 fact235 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1175 : TopologyByExample.BSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact966 fact310 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1176 : TopologyByExample.CSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact986 fact233 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1177 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact970 fact242 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1178 : ¬(CompactSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1179 : LocallyCompactSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact969 fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1180 : PrespectralSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact967 fact249 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1181 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic37 _ _ _ fact252 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1182 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1183 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1184 : ¬(Finite (sp26)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1185 : ¬(Countable (sp26)) :=
  propLogic37 _ _ _ fact258 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1186 : FirstCountableTopology (sp26) :=
  propLogic54 _ _ _ Shared03.fact975 fact261 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1187 : SecondCountableTopology (sp26) :=
  propLogic54 _ _ _ Shared03.fact992 fact264 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1188 : BaireSpace (sp26) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1062 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1189 : T0Space (sp26) :=
  propLogic54 _ _ _ Shared03.fact996 fact268 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1190 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic30 _ _ _ fact1138 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1191 : ¬(T1Space (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1112 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1192 : ¬(T1Space (sp6)) :=
  propLogic30 _ _ _ fact1191 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1193 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic30 _ _ _ fact1193 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1195 : ¬(T2Space (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1196 : ¬(T2Space (sp6)) :=
  propLogic30 _ _ _ fact1195 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1197 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic30 _ _ _ fact1033 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1198 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic30 _ _ _ fact1035 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1199 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic30 _ _ _ fact1037 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1200 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic30 _ _ _ fact1146 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1201 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic32 _ _ _ Shared03.fact1181 fact1040 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1202 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic27 _ _ _ Shared02.fact1054 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1203 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic27 _ _ _ Shared02.fact1053 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1204 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic32 _ _ _ Shared02.fact1064 fact1044 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1205 : CompactSpace (sp23) :=
  propLogic54 _ _ _ Shared03.fact1282 fact349 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1206 : CompactSpace (sp6) :=
  propLogic32 _ _ _ Shared03.fact1281 fact1205 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1207 : LocallyCompactSpace (sp6) :=
  propLogic32 _ _ _ Shared02.fact1063 fact1047 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1208 : PrespectralSpace (sp6) :=
  propLogic32 _ _ _ Shared02.fact1061 fact1049 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1209 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic30 _ _ _ fact1051 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic37 _ _ _ fact355 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1211 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic30 _ _ _ fact1210 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic30 _ _ _ fact1212 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1214 : ¬(Finite (sp23)) :=
  propLogic39 _ _ _ Shared03.fact1101 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1215 : ¬(Finite (sp6)) :=
  propLogic30 _ _ _ fact1214 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1216 : ¬(Countable (sp6)) :=
  propLogic30 _ _ _ fact1056 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1217 : FirstCountableTopology (sp6) :=
  propLogic32 _ _ _ Shared03.fact1173 fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1218 : SecondCountableTopology (sp6) :=
  propLogic32 _ _ _ Shared03.fact1172 fact1060 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1219 : BaireSpace (sp6) :=
  propLogic32 _ _ _ Shared03.fact1212 fact1063 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1220 : T0Space (sp6) :=
  propLogic32 _ _ _ Shared03.fact1205 fact1065 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1221 : ¬(T1Space (sp48)) :=
  have _h2486 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h2487 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic29 _ _ _ Shared03.fact598 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1222 : ¬(T1Space (sp20)) :=
  propLogic30 _ _ _ fact1221 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2492 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h2493 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic58 _ _ _ Shared03.fact590 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic30 _ _ _ fact1223 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1225 : ¬(T2Space (sp48)) :=
  have _h2498 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h2499 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic29 _ _ _ Shared03.fact599 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1226 : ¬(T2Space (sp20)) :=
  propLogic30 _ _ _ fact1225 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2504 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h2505 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic29 _ _ _ Shared03.fact601 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic30 _ _ _ fact1227 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1229 : ¬(Finite (sp48)) :=
  have _h2510 : Nonempty TopologyByExample.PosetTwoZeros := condition219
  have _h2511 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  propLogic29 _ _ _ Shared03.fact587 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1230 : ¬(Finite (sp20)) :=
  propLogic30 _ _ _ fact1229 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1231 : ¬(T1Space (sp12)) :=
  propLogic27 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1232 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic27 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1233 : ¬(T2Space (sp12)) :=
  propLogic27 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1234 : CompactSpace (sp12) :=
  propLogic32 _ _ _ Shared00.fact687 Shared01.fact695 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1235 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic27 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1236 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic27 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1237 : ¬(Finite (sp12)) :=
  propLogic27 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1238 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic31 _ _ fact446 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1239 : ¬(T1Space (sp44)) :=
  have _h2531 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1240 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2534 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1241 : ¬(T2Space (sp44)) :=
  have _h2537 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1242 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic31 _ _ fact450 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1243 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic31 _ _ fact451 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1244 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic31 _ _ fact452 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1245 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ fact453 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1246 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic36 _ _ _ fact454 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1247 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic31 _ _ fact455 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1248 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic31 _ _ fact456 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1249 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic33 _ _ fact457 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1250 : ¬(CompactSpace (sp44)) :=
  propLogic31 _ _ fact458 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1251 : LocallyCompactSpace (sp44) :=
  propLogic33 _ _ fact459 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1252 : ¬(PrespectralSpace (sp44)) :=
  propLogic31 _ _ fact460 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1253 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic33 _ _ fact461 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1254 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic31 _ _ fact462 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1255 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2566 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1256 : ¬(Finite (sp44)) :=
  propLogic31 _ _ fact464 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1257 : ¬(Countable (sp44)) :=
  propLogic31 _ _ fact465 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1258 : FirstCountableTopology (sp44) :=
  propLogic33 _ _ fact466 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1259 : SecondCountableTopology (sp44) :=
  propLogic33 _ _ fact467 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1260 : BaireSpace (sp44) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1261 : T0Space (sp44) :=
  propLogic33 _ _ fact469 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1262 : TopologyByExample.TDSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1158 Shared00.fact525 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(T1Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1112 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(T2Space (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1095 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1107 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1108 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic39 _ _ _ Shared02.fact144 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic39 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic39 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic39 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared01.fact1226 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(CompactSpace (sp60)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : LocallyCompactSpace (sp60) :=
  propLogic54 _ _ _ Shared01.fact667 Shared01.fact1225 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : ¬(PrespectralSpace (sp60)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic54 _ _ _ Shared01.fact652 Shared02.fact1185 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : ¬(Finite (sp60)) :=
  propLogic37 _ _ _ Shared03.fact1101 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1281 : ¬(Countable (sp60)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : FirstCountableTopology (sp60) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact1098 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1283 : SecondCountableTopology (sp60) :=
  propLogic54 _ _ _ Shared01.fact672 Shared03.fact1104 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : BaireSpace (sp60) :=
  propLogic54 _ _ _ Shared01.fact646 Shared03.fact1090 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1285 : T0Space (sp60) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact1106 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1286 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic31 _ _ fact494 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1287 : Nonempty (sp51) := by
  have h2632 : Nonempty (ℝ × ℝ) := condition26
  let : Nonempty (ℝ × ℝ) := h2632
  have h2631 : Nonempty (sp51) := inferInstance
  exact h2631
private theorem fact1288 : ¬(T1Space (sp29)) :=
  have _h2633 : Nonempty (sp51) := condition1287
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h2636 : Nonempty (sp51) := condition1287
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1290 : ¬(T2Space (sp29)) :=
  have _h2639 : Nonempty (sp51) := condition1287
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1291 : TopologyByExample.DSpace (sp29) :=
  propLogic33 _ _ fact498 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic31 _ _ fact499 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic31 _ _ fact500 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic28 _ _ fact501 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic36 _ _ _ fact502 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ fact503 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ fact504 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1298 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic33 _ _ fact505 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1299 : ¬(CompactSpace (sp29)) :=
  propLogic31 _ _ fact506 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1300 : LocallyCompactSpace (sp29) :=
  propLogic33 _ _ fact507 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1301 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ fact508 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1302 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic33 _ _ fact509 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ fact510 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h2668 : Nonempty (sp51) := condition1287
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1305 : ¬(Finite (sp29)) :=
  propLogic31 _ _ fact512 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1306 : ¬(Countable (sp29)) :=
  propLogic31 _ _ fact513 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1307 : FirstCountableTopology (sp29) :=
  propLogic33 _ _ fact514 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1308 : SecondCountableTopology (sp29) :=
  propLogic33 _ _ fact515 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1309 : BaireSpace (sp29) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1310 : T0Space (sp29) :=
  propLogic33 _ _ fact517 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1311 : TopologyByExample.TDSpace (sp54) :=
  propLogic33 _ _ fact542 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1312 : ¬(T1Space (sp54)) :=
  have _h2685 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2688 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1314 : ¬(T2Space (sp54)) :=
  have _h2691 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1315 : TopologyByExample.DSpace (sp54) :=
  propLogic33 _ _ fact546 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1316 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic31 _ _ fact547 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1317 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic31 _ _ fact548 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic28 _ _ fact549 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic36 _ _ _ fact550 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ fact551 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ fact552 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic33 _ _ fact553 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1323 : ¬(CompactSpace (sp54)) :=
  propLogic31 _ _ fact554 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1324 : LocallyCompactSpace (sp54) :=
  propLogic33 _ _ fact555 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1325 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ fact556 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1326 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic33 _ _ fact557 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ fact558 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1328 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2720 : Nonempty (sp69) := condition592
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1329 : ¬(Finite (sp54)) :=
  propLogic31 _ _ fact560 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1330 : ¬(Countable (sp54)) :=
  propLogic31 _ _ fact561 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1331 : FirstCountableTopology (sp54) :=
  propLogic33 _ _ fact562 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1332 : SecondCountableTopology (sp54) :=
  propLogic33 _ _ fact563 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1333 : BaireSpace (sp54) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1334 : T0Space (sp54) :=
  propLogic33 _ _ fact565 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1335 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact171 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : ¬(T1Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact367 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : ¬(T2Space (sp62)) :=
  propLogic37 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1339 : TopologyByExample.DSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact1155 Shared03.fact358 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1340 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic54 _ _ _ Shared01.fact679 Shared03.fact360 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1341 : TopologyByExample.SoberSpace (sp62) :=
  propLogic54 _ _ _ Shared01.fact674 Shared03.fact359 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1342 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic37 _ _ _ Shared03.fact357 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact218 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact153 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact159 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic54 _ _ _ Shared03.fact1149 Shared03.fact126 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : ¬(CompactSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact168 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : LocallyCompactSpace (sp62) :=
  propLogic54 _ _ _ Shared01.fact667 Shared03.fact125 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1349 : ¬(PrespectralSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact171 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1350 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic54 _ _ _ Shared01.fact652 Shared03.fact362 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic39 _ _ _ Shared02.fact214 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact372 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1353 : ¬(Finite (sp62)) :=
  propLogic37 _ _ _ Shared03.fact364 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1354 : ¬(Countable (sp62)) :=
  propLogic39 _ _ _ Shared02.fact190 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1355 : FirstCountableTopology (sp62) :=
  propLogic54 _ _ _ Shared01.fact666 Shared03.fact366 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1356 : SecondCountableTopology (sp62) :=
  propLogic54 _ _ _ Shared01.fact672 Shared03.fact365 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : BaireSpace (sp62) :=
  propLogic54 _ _ _ Shared01.fact646 Shared03.fact361 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : T0Space (sp62) :=
  propLogic54 _ _ _ Shared03.fact1161 Shared03.fact177 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic15 _ _ fact566 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1360 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic15 _ _ fact571 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1361 : ¬(T1Space (sp25)) :=
  propLogic18 _ _ fact1360 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp25)))
private theorem fact1362 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic15 _ _ fact572 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic2 _ _ fact1362 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1364 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1365 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h2797 : Nonempty (sp64) := condition567
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1366 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic16 _ _ fact1365 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1367 : ¬(T2Space (sp25)) :=
  propLogic23 _ _ _ fact1364 fact1366 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1368 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic15 _ _ fact573 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1369 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic16 _ _ fact574 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1370 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic107 _ _ _ fact575 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1371 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic15 _ _ fact576 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic15 _ _ fact577 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1373 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic20 _ _ fact578 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1374 : CompactSpace (sp25) :=
  propLogic20 _ _ fact579 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1375 : LocallyCompactSpace (sp25) :=
  propLogic20 _ _ fact580 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1376 : ¬(PrespectralSpace (sp25)) :=
  propLogic15 _ _ fact581 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1377 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic20 _ _ fact582 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic15 _ _ fact583 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic23 _ _ _ fact1375 fact1376 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp25)))
private theorem fact1380 : ¬(Finite (sp25)) :=
  propLogic15 _ _ fact585 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1381 : ¬(Countable (sp25)) :=
  propLogic15 _ _ fact586 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1382 : FirstCountableTopology (sp25) :=
  propLogic20 _ _ fact587 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1383 : SecondCountableTopology (sp25) :=
  propLogic20 _ _ fact588 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1384 : BaireSpace (sp25) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1385 : T0Space (sp25) :=
  propLogic20 _ _ fact590 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1386 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1277 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1387 : ¬(T1Space (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1279 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1273 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1389 : ¬(T2Space (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1280 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1390 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic34 _ _ _ Shared02.fact1189 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1391 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic34 _ _ _ Shared02.fact1223 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1392 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic34 _ _ _ Shared02.fact1217 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1263 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1394 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic53 _ _ _ fact624 Shared02.fact1207 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact1521 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic34 _ _ _ Shared00.fact1522 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1397 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic53 _ _ _ Shared00.fact1269 Shared00.fact1525 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1398 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1267 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1399 : LocallyCompactSpace (sp5) :=
  propLogic53 _ _ _ Shared00.fact1274 Shared00.fact1528 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1400 : PrespectralSpace (sp5) :=
  propLogic53 _ _ _ Shared00.fact1268 Shared00.fact1524 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1401 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic53 _ _ _ Shared00.fact1266 Shared02.fact1186 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1275 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1403 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1281 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1404 : ¬(Finite (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1271 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1405 : ¬(Countable (sp5)) :=
  propLogic29 _ _ _ Shared00.fact1270 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1406 : FirstCountableTopology (sp5) :=
  propLogic53 _ _ _ Shared00.fact1272 Shared02.fact1195 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1407 : SecondCountableTopology (sp5) :=
  propLogic53 _ _ _ Shared00.fact1276 Shared02.fact1240 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1408 : BaireSpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact1211 Shared00.fact685 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1409 : BaireSpace (sp5) :=
  propLogic53 _ _ _ fact1408 Shared02.fact1177 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1410 : T0Space (sp5) :=
  propLogic53 _ _ _ Shared00.fact1278 Shared02.fact1221 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1411 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic29 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic37 _ _ _ fact1411 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1413 : ¬(T1Space (sp18)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1415 : ¬(T2Space (sp18)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1416 : TopologyByExample.DSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact682 Shared02.fact1245 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1417 : TopologyByExample.DSpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact987 fact1416 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1418 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact684 Shared02.fact1252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1419 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic54 _ _ _ Shared01.fact347 fact1418 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1420 : TopologyByExample.SoberSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact683 Shared02.fact1248 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1421 : TopologyByExample.SoberSpace (sp18) :=
  propLogic54 _ _ _ Shared01.fact341 fact1420 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic29 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic37 _ _ _ fact1422 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1424 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact697 Shared03.fact1181 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1425 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact988 fact1424 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1426 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact1054 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic37 _ _ _ fact1426 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic34 _ _ _ Shared02.fact1053 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1429 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic37 _ _ _ fact1428 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1430 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact689 Shared02.fact1064 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1431 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact970 fact1430 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1432 : ¬(CompactSpace (sp18)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1433 : LocallyCompactSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact681 Shared02.fact1063 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1434 : LocallyCompactSpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact969 fact1433 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1435 : PrespectralSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact688 Shared02.fact1061 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1436 : PrespectralSpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact967 fact1435 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1437 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact686 Shared03.fact1299 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1438 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact1012 fact1437 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1439 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1440 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1441 : ¬(Finite (sp18)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1442 : ¬(Countable (sp38)) :=
  propLogic29 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1443 : ¬(Countable (sp18)) :=
  propLogic37 _ _ _ fact1442 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1444 : FirstCountableTopology (sp38) :=
  propLogic53 _ _ _ Shared00.fact691 Shared03.fact1173 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1445 : FirstCountableTopology (sp18) :=
  propLogic54 _ _ _ Shared03.fact975 fact1444 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1446 : SecondCountableTopology (sp38) :=
  propLogic53 _ _ _ Shared00.fact676 Shared03.fact1172 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1447 : SecondCountableTopology (sp18) :=
  propLogic54 _ _ _ Shared03.fact992 fact1446 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1448 : BaireSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact685 Shared03.fact1212 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1449 : BaireSpace (sp18) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1448 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1450 : T0Space (sp38) :=
  propLogic53 _ _ _ Shared00.fact675 Shared03.fact1205 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1451 : T0Space (sp18) :=
  propLogic54 _ _ _ Shared03.fact996 fact1450 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1452 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic39 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1453 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic37 _ _ _ fact1452 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1454 : ¬(T1Space (sp22)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1455 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1456 : ¬(T2Space (sp22)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1457 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1095 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1458 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic37 _ _ _ fact1457 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1107 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1460 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic37 _ _ _ fact1459 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1461 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1108 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1462 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic37 _ _ _ fact1461 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1463 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic39 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic37 _ _ _ fact1463 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1465 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact697 Shared03.fact1235 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1466 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact988 fact1465 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1467 : TopologyByExample.BSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact679 Shared00.fact506 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1468 : TopologyByExample.BSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact966 fact1467 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1469 : TopologyByExample.CSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact680 Shared00.fact508 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1470 : TopologyByExample.CSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact986 fact1469 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1471 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact689 Shared01.fact1226 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact970 fact1471 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1473 : ¬(CompactSpace (sp22)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1474 : LocallyCompactSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact681 Shared01.fact1225 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1475 : LocallyCompactSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact969 fact1474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1476 : PrespectralSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact688 Shared01.fact1218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1477 : PrespectralSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact967 fact1476 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1478 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact686 Shared02.fact1185 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1479 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact1012 fact1478 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1480 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1481 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1482 : ¬(Finite (sp22)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1483 : ¬(Countable (sp43)) :=
  propLogic39 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1484 : ¬(Countable (sp22)) :=
  propLogic37 _ _ _ fact1483 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1485 : FirstCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared00.fact691 Shared03.fact1098 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1486 : FirstCountableTopology (sp22) :=
  propLogic54 _ _ _ Shared03.fact975 fact1485 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1487 : SecondCountableTopology (sp43) :=
  propLogic54 _ _ _ Shared00.fact676 Shared03.fact1104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1488 : SecondCountableTopology (sp22) :=
  propLogic54 _ _ _ Shared03.fact992 fact1487 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1489 : BaireSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact685 Shared03.fact1090 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1490 : BaireSpace (sp22) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1489 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1491 : T0Space (sp43) :=
  propLogic54 _ _ _ Shared00.fact675 Shared03.fact1106 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1492 : T0Space (sp22) :=
  propLogic54 _ _ _ Shared03.fact996 fact1491 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp43)))
private theorem fact1493 : TopologyByExample.DSpace (sp47) :=
  propLogic53 _ _ _ Shared03.fact987 Shared00.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1494 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic53 _ _ _ Shared01.fact347 Shared00.fact684 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1495 : TopologyByExample.SoberSpace (sp47) :=
  propLogic53 _ _ _ Shared01.fact341 Shared00.fact683 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1496 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact682 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1497 : Nonempty (sp30) := by
  have h3061 : Nonempty TopologyByExample.PowerNatScottSpace := condition220
  let : Nonempty TopologyByExample.PowerNatScottSpace := h3061
  have h3060 : Nonempty (sp30) := inferInstance
  exact h3060
private theorem fact1498 : ¬(T1Space (sp13)) :=
  have _h3062 : Nonempty (sp30) := condition1497
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1499 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3065 : Nonempty (sp30) := condition1497
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1500 : ¬(T2Space (sp13)) :=
  have _h3068 : Nonempty (sp30) := condition1497
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1501 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic31 _ _ fact686 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1502 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact687 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1503 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact688 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1504 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic28 _ _ fact689 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1505 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic36 _ _ _ fact690 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1506 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact691 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1507 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact692 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1508 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic33 _ _ fact693 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1509 : CompactSpace (sp13) :=
  propLogic33 _ _ fact694 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1510 : LocallyCompactSpace (sp13) :=
  propLogic33 _ _ fact695 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1511 : PrespectralSpace (sp13) :=
  propLogic33 _ _ fact696 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1512 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic33 _ _ fact697 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact698 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3097 : Nonempty (sp30) := condition1497
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1515 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact700 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1516 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact701 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1517 : FirstCountableTopology (sp13) :=
  propLogic33 _ _ fact702 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1518 : SecondCountableTopology (sp13) :=
  propLogic33 _ _ fact703 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1519 : BaireSpace (sp13) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1520 : T0Space (sp13) :=
  propLogic33 _ _ fact705 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1521 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic39 _ _ _ Shared00.fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1522 : ¬(T1Space (sp15)) :=
  propLogic39 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic39 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1524 : ¬(T2Space (sp15)) :=
  propLogic39 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1525 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic37 _ _ _ Shared02.fact1189 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic37 _ _ _ Shared02.fact1223 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic37 _ _ _ Shared02.fact1217 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic39 _ _ _ Shared00.fact678 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1529 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact697 Shared02.fact1207 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1530 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic37 _ _ _ Shared00.fact1521 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1531 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic37 _ _ _ Shared00.fact1522 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1532 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact689 Shared00.fact1525 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1533 : CompactSpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact687 Shared02.fact1233 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1534 : LocallyCompactSpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact681 Shared00.fact1528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1535 : PrespectralSpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact688 Shared00.fact1524 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact686 Shared02.fact1186 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic39 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic39 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1539 : ¬(Finite (sp15)) :=
  propLogic39 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1540 : ¬(Countable (sp15)) :=
  propLogic39 _ _ _ Shared00.fact677 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1541 : FirstCountableTopology (sp15) :=
  propLogic54 _ _ _ Shared00.fact691 Shared02.fact1195 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1542 : SecondCountableTopology (sp15) :=
  propLogic54 _ _ _ Shared00.fact676 Shared02.fact1240 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1543 : BaireSpace (sp15) :=
  propLogic54 _ _ _ Shared00.fact685 Shared02.fact1177 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1544 : T0Space (sp15) :=
  propLogic54 _ _ _ Shared00.fact675 Shared02.fact1221 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1545 : ¬(T1Space (sp38)) :=
  propLogic29 _ _ _ Shared00.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic29 _ _ _ Shared00.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1547 : ¬(T2Space (sp38)) :=
  propLogic29 _ _ _ Shared00.fact698 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1548 : CompactSpace (sp38) :=
  propLogic53 _ _ _ Shared00.fact687 Shared03.fact1281 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1549 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic29 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1550 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic29 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1551 : ¬(Finite (sp38)) :=
  propLogic29 _ _ _ Shared00.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1552 : ¬(T1Space (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1112 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1554 : ¬(T2Space (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1114 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1555 : CompactSpace (sp43) :=
  propLogic54 _ _ _ Shared00.fact687 Shared03.fact1282 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic39 _ _ _ Shared00.fact696 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1118 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : ¬(Finite (sp43)) :=
  propLogic37 _ _ _ Shared03.fact1101 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : TopologyByExample.TDSpace (sp68) :=
  propLogic20 _ _ Shared02.fact893 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1560 : ¬(T1Space (sp68)) :=
  have _h3190 : Nonempty ℚ := condition421
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1561 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h3193 : Nonempty ℚ := condition421
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1562 : ¬(T2Space (sp68)) :=
  have _h3196 : Nonempty ℚ := condition421
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1563 : TopologyByExample.DSpace (sp68) :=
  propLogic20 _ _ Shared02.fact887 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1564 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic20 _ _ Shared02.fact901 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1565 : TopologyByExample.SoberSpace (sp68) :=
  propLogic20 _ _ Shared02.fact516 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1566 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic16 _ _ Shared00.fact1131 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1567 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic107 _ _ _ Shared00.fact1154 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1568 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic15 _ _ Shared00.fact1133 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1569 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic15 _ _ Shared00.fact1132 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1570 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact517 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1571 : ¬(CompactSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact524 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1572 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact508 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1573 : ¬(PrespectralSpace (sp68)) :=
  propLogic15 _ _ Shared00.fact1141 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1574 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic20 _ _ Shared00.fact1139 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1575 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic15 _ _ Shared02.fact525 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1576 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h3225 : Nonempty ℚ := condition421
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1577 : ¬(Finite (sp68)) :=
  propLogic15 _ _ Shared02.fact522 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1578 : Countable (sp68) :=
  propLogic20 _ _ Shared02.fact503 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1579 : FirstCountableTopology (sp68) :=
  propLogic20 _ _ Shared01.fact421 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1580 : SecondCountableTopology (sp68) :=
  propLogic20 _ _ Shared01.fact422 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1581 : BaireSpace (sp68) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1582 : T0Space (sp68) :=
  propLogic20 _ _ Shared02.fact529 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1583 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic37 _ _ _ fact987 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1584 : ¬(T1Space (sp58)) :=
  propLogic39 _ _ _ Shared03.fact1001 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1586 : ¬(T2Space (sp58)) :=
  propLogic39 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1587 : TopologyByExample.DSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact987 fact995 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1588 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact347 fact994 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1589 : TopologyByExample.SoberSpace (sp58) :=
  propLogic54 _ _ _ Shared01.fact341 fact993 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1590 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic37 _ _ _ fact999 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1591 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic37 _ _ _ fact1001 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1592 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic37 _ _ _ fact1004 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1593 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic37 _ _ _ fact1003 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1594 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact970 fact1010 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1595 : ¬(CompactSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1596 : LocallyCompactSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact969 fact1009 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1597 : PrespectralSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact967 fact1008 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1598 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact1012 fact1016 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1599 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact984 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic39 _ _ _ Shared03.fact980 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1601 : ¬(Finite (sp58)) :=
  propLogic39 _ _ _ Shared03.fact973 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1602 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1603 : Countable (sp58) :=
  propLogic54 _ _ _ Shared03.fact991 fact1602 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1604 : FirstCountableTopology (sp58) :=
  propLogic54 _ _ _ Shared03.fact975 fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1605 : SecondCountableTopology (sp58) :=
  propLogic54 _ _ _ Shared03.fact992 fact1022 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1606 : BaireSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact1211 fact1026 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1607 : T0Space (sp58) :=
  propLogic54 _ _ _ Shared03.fact996 fact992 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1608 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic29 _ _ _ fact987 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : ¬(T1Space (sp57)) :=
  propLogic34 _ _ _ Shared01.fact213 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1610 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact211 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : ¬(T2Space (sp57)) :=
  propLogic34 _ _ _ Shared01.fact214 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1612 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact50 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact76 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact77 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1615 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic29 _ _ _ fact999 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1616 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact69 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1617 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic29 _ _ _ fact1004 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1618 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic29 _ _ _ fact1003 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1619 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic53 _ _ _ fact1010 Shared01.fact31 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1620 : CompactSpace (sp57) :=
  propLogic53 _ _ _ fact1012 Shared01.fact23 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1621 : LocallyCompactSpace (sp57) :=
  propLogic53 _ _ _ fact1009 Shared01.fact30 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1622 : PrespectralSpace (sp57) :=
  propLogic53 _ _ _ fact1008 Shared01.fact204 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1623 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic53 _ _ _ fact1016 Shared01.fact16 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1624 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact66 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic34 _ _ _ Shared01.fact215 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1626 : ¬(Finite (sp57)) :=
  propLogic34 _ _ _ Shared01.fact54 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1627 : Countable (sp57) :=
  propLogic53 _ _ _ fact1602 Shared01.fact44 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1628 : FirstCountableTopology (sp57) :=
  propLogic53 _ _ _ fact1023 Shared01.fact210 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1629 : SecondCountableTopology (sp57) :=
  propLogic53 _ _ _ fact1022 Shared01.fact43 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1630 : BaireSpace (sp57) :=
  propLogic53 _ _ _ fact1026 Shared01.fact202 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1631 : T0Space (sp57) :=
  propLogic53 _ _ _ fact992 Shared01.fact42 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1632 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic31 _ _ fact1583 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1633 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3339 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1634 : Nonempty (sp58) := by
  have h3340 : Nonempty TopologyByExample.KhalimskyLine := condition1633
  let : Nonempty TopologyByExample.KhalimskyLine := h3340
  have h3338 : Nonempty (sp58) := inferInstance
  exact h3338
private theorem fact1635 : ¬(T1Space (sp35)) :=
  have _h3341 : Nonempty (sp58) := condition1634
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1636 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3344 : Nonempty (sp58) := condition1634
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1637 : ¬(T2Space (sp35)) :=
  have _h3347 : Nonempty (sp58) := condition1634
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1638 : TopologyByExample.DSpace (sp35) :=
  propLogic33 _ _ fact1587 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1639 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic33 _ _ fact1588 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1640 : TopologyByExample.SoberSpace (sp35) :=
  propLogic33 _ _ fact1589 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1641 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic31 _ _ fact1590 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1642 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic31 _ _ fact1591 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1643 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic31 _ _ fact1592 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1644 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic31 _ _ fact1593 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1645 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic33 _ _ fact1594 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1646 : CompactSpace (sp35) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1647 : LocallyCompactSpace (sp35) :=
  propLogic33 _ _ fact1596 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1648 : PrespectralSpace (sp35) :=
  propLogic33 _ _ fact1597 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1649 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic33 _ _ fact1598 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1650 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic31 _ _ fact1599 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1651 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3376 : Nonempty (sp58) := condition1634
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1652 : ¬(Finite (sp35)) :=
  propLogic31 _ _ fact1601 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1653 : Countable (sp35) :=
  propLogic33 _ _ fact1603 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1654 : FirstCountableTopology (sp35) :=
  propLogic33 _ _ fact1604 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1655 : SecondCountableTopology (sp35) :=
  propLogic33 _ _ fact1605 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1656 : BaireSpace (sp35) :=
  propLogic33 _ _ fact1606 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1657 : T0Space (sp35) :=
  propLogic33 _ _ fact1607 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1658 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1659 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic18 _ _ fact1658 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1660 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic2 _ _ fact1001 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1661 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic7 _ _ _ fact1007 fact1660 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1662 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1663 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic25 _ _ _ fact1012 fact1662 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1664 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1665 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1666 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic2 _ _ fact1658 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1667 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic25 _ _ _ fact1665 fact1666 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1668 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1669 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact771 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1670 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1671 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1670 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1672 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic0 _ _ fact762 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1673 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1672 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1674 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact763 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1675 : TopologyByExample.TDSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact215 fact760 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1676 : ¬(T1Space (sp40)) :=
  propLogic34 _ _ _ fact768 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1677 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1678 : ¬(T2Space (sp40)) :=
  propLogic29 _ _ _ Shared03.fact217 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1679 : TopologyByExample.DSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact207 fact784 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1680 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact218 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1681 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact214 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1682 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic29 _ _ _ Shared03.fact190 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1683 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact213 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1684 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact194 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1685 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact193 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1686 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic53 _ _ _ Shared03.fact206 fact1671 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1687 : ¬(CompactSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact203 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1688 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact204 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1689 : ¬(PrespectralSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact205 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1690 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact201 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1691 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact212 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1692 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact219 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1693 : ¬(Finite (sp40)) :=
  propLogic29 _ _ _ Shared03.fact208 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1694 : Countable (sp40) :=
  propLogic53 _ _ _ Shared03.fact191 fact800 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1695 : ¬(FirstCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared03.fact189 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1696 : ¬(SecondCountableTopology (sp40)) :=
  propLogic29 _ _ _ Shared03.fact192 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1697 : ¬(BaireSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact200 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1698 : T0Space (sp40) :=
  propLogic53 _ _ _ Shared03.fact216 fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1699 : TopologyByExample.TDSpace (sp21) :=
  propLogic53 _ _ _ Shared00.fact420 fact760 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1700 : ¬(T1Space (sp21)) :=
  propLogic34 _ _ _ fact768 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1701 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact415 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1702 : ¬(T2Space (sp21)) :=
  propLogic29 _ _ _ Shared00.fact425 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1703 : TopologyByExample.DSpace (sp21) :=
  propLogic53 _ _ _ Shared00.fact413 fact784 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1704 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1705 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact419 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1706 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic29 _ _ _ Shared00.fact394 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1707 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1708 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact399 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1709 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1710 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic53 _ _ _ Shared00.fact408 fact1671 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1711 : ¬(CompactSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact406 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1712 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1713 : ¬(PrespectralSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact398 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1714 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1715 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact416 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1716 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact428 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1717 : ¬(Finite (sp21)) :=
  propLogic29 _ _ _ Shared00.fact414 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1718 : Countable (sp21) :=
  propLogic53 _ _ _ Shared00.fact410 fact800 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1719 : ¬(FirstCountableTopology (sp21)) :=
  propLogic29 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1720 : ¬(SecondCountableTopology (sp21)) :=
  propLogic29 _ _ _ Shared00.fact418 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1721 : BaireSpace (sp21) :=
  propLogic53 _ _ _ Shared00.fact400 fact1674 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
private theorem fact1722 : T0Space (sp21) :=
  propLogic53 _ _ _ Shared00.fact422 fact758 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) (Y := (TopologyByExample.Pseudocircle)))
-- 00001000000000010000000: sum(plane, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (32784 : Nat).testBit i.val) :=
  Core.mk_realises 32784 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32784 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact23, realises61⟩
-- 00001000000010010000000: open-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness78 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact24, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises78 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (36880 : Nat).testBit i.val) :=
  Core.mk_realises 36880 (dec_false fact24) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_true fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow78 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact50, realises78⟩
-- 00000000000101010000000: sum(plane, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43008 : Nat).testBit i.val) :=
  Core.mk_realises 43008 (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_true fact62) (dec_false fact63) (dec_true fact64) (dec_false fact65) (dec_true fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43008 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact74, realises90⟩
-- 00001000000101010000000: sum(plane, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43024 : Nat).testBit i.val) :=
  Core.mk_realises 43024 (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43024 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact98, realises92⟩
-- 10000000000000010001000: sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness167 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises167 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (557057 : Nat).testBit i.val) :=
  Core.mk_realises 557057 (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_true fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow167 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557057 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))), inferInstance, fact122, realises167⟩
-- 10001000000000010001000: sum(rationals, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness169 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises169 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (557073 : Nat).testBit i.val) :=
  Core.mk_realises 557073 (dec_true fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_true fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557073 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact146, realises169⟩
-- 11001000000000010001000: sum(rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact170, realises170⟩
-- 00000000011111110000100: sum(power-nat-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness311 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises311 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  Core.mk_realises 1113600 (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_true fact182) (dec_true fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow311 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact194, realises311⟩
-- 10001000000101000000110: sum(plane, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness342 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises342 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  Core.mk_realises 3155985 (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_true fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact215) (dec_true fact216) (dec_false fact217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow342 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact218, realises342⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact232, fact237, fact239, fact241, fact244, fact245, fact248, fact251, fact254, fact255, fact256, fact257, fact260, fact263, fact266, fact267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact232) (dec_true fact237) (dec_false fact239) (dec_false fact241) (dec_true fact244) (dec_false fact245) (dec_true fact248) (dec_true fact251) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact260) (dec_true fact263) (dec_true fact266) (dec_false fact267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact270, realises360⟩
-- 00000000011101100000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness361 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises361 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  Core.mk_realises 3173888 (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow361 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact294, realises361⟩
-- 00000000111101100000110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness362 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact296, fact297, fact298, fact299, fact301, fact303, fact305, fact307, fact309, fact312, fact314, fact316, fact317, fact319, fact321, fact323, fact324, fact325, fact326, fact328, fact330, fact332, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises362 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  Core.mk_realises 3174144 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact305) (dec_false fact307) (dec_true fact309) (dec_true fact312) (dec_true fact314) (dec_true fact316) (dec_false fact317) (dec_true fact319) (dec_true fact321) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_true fact330) (dec_true fact332) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow362 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact336, realises362⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact351, fact352, fact353, fact354, fact357, fact358, fact359, fact360, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_true fact351) (dec_true fact352) (dec_true fact353) (dec_false fact354) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact364, realises368⟩
-- 00000000011111100000110: sum(power-nat-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness369 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises369 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  Core.mk_realises 3177984 (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow369 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact388, realises369⟩
-- 00000000111111100000110: sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness370 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact295, fact389, fact390, fact391, fact300, fact302, fact304, fact306, fact308, fact311, fact313, fact315, fact392, fact318, fact320, fact322, fact393, fact394, fact395, fact327, fact329, fact331, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises370 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  Core.mk_realises 3178240 (dec_false fact295) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact300) (dec_false fact302) (dec_false fact304) (dec_false fact306) (dec_true fact308) (dec_true fact311) (dec_true fact313) (dec_true fact315) (dec_true fact392) (dec_true fact318) (dec_true fact320) (dec_false fact322) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact327) (dec_true fact329) (dec_true fact331) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact335, realises370⟩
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
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_true fact727) (dec_false fact728)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact729, realises416⟩
-- 00000000111111110000110: sum(power-nat-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness418 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact641, fact730, fact731, fact732, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact660, fact733, fact663, fact665, fact667, fact734, fact735, fact736, fact672, fact674, fact676, fact678⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises418 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  Core.mk_realises 3211008 (dec_false fact641) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_false fact652) (dec_true fact654) (dec_true fact656) (dec_true fact658) (dec_true fact660) (dec_true fact733) (dec_true fact663) (dec_true fact665) (dec_true fact667) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact672) (dec_true fact674) (dec_true fact676) (dec_false fact678)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow418 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact680, realises418⟩
-- 00000000111111100001110: sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness452 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact1138, Shared03.fact1140, Shared03.fact1133, Shared03.fact1141, Shared03.fact1131, Shared03.fact1142, Shared03.fact1137, Shared03.fact1120, Shared03.fact1135, Shared03.fact1122, Shared03.fact1125, Shared03.fact1129, Shared03.fact1127, Shared03.fact1134, Shared03.fact1128, Shared03.fact1126, fact737, Shared03.fact1143, fact738, Shared03.fact1130, Shared03.fact1132, Shared03.fact1136, Shared03.fact1123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises452 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  Core.mk_realises 3702528 (dec_false Shared03.fact1138) (dec_false Shared03.fact1140) (dec_false Shared03.fact1133) (dec_false Shared03.fact1141) (dec_false Shared03.fact1131) (dec_false Shared03.fact1142) (dec_false Shared03.fact1137) (dec_false Shared03.fact1120) (dec_true Shared03.fact1135) (dec_true Shared03.fact1122) (dec_true Shared03.fact1125) (dec_true Shared03.fact1129) (dec_true Shared03.fact1127) (dec_true Shared03.fact1134) (dec_true Shared03.fact1128) (dec_false Shared03.fact1126) (dec_false fact737) (dec_false Shared03.fact1143) (dec_false fact738) (dec_true Shared03.fact1130) (dec_true Shared03.fact1132) (dec_true Shared03.fact1136) (dec_false Shared03.fact1123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow452 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact1139, realises452⟩
-- 10000001111111100001110: sum(poset-two-zeros, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness453 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact739, fact740, fact741, fact742, Shared01.fact1287, fact743, fact744, fact745, Shared01.fact1290, fact746, fact747, fact748, fact749, fact750, fact751, Shared01.fact1285, fact752, fact753, fact754, Shared01.fact1286, fact755, fact756, fact757⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises453 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  Core.mk_realises 3702657 (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false Shared01.fact1287) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true Shared01.fact1290) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_false Shared01.fact1285) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true Shared01.fact1286) (dec_true fact755) (dec_true fact756) (dec_false fact757)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow453 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1291, realises453⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact761, fact770, fact777, fact781, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact801, fact803, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact761) (dec_false fact770) (dec_false fact777) (dec_false fact781) (dec_true fact785) (dec_true fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact801) (dec_true fact803) (dec_true fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact807, realises460⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared02.fact893, Shared02.fact514, Shared02.fact900, Shared02.fact506, Shared02.fact887, Shared02.fact901, Shared02.fact516, Shared00.fact1131, Shared00.fact1154, Shared00.fact1133, Shared00.fact1132, Shared02.fact517, Shared02.fact524, Shared02.fact508, Shared00.fact1141, Shared00.fact1139, Shared02.fact525, Shared00.fact1157, Shared02.fact522, Shared02.fact503, Shared01.fact421, Shared01.fact422, Shared02.fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared02.fact893) (dec_true Shared02.fact514) (dec_true Shared02.fact900) (dec_true Shared02.fact506) (dec_true Shared02.fact887) (dec_true Shared02.fact901) (dec_true Shared02.fact516) (dec_false Shared00.fact1131) (dec_false Shared00.fact1154) (dec_false Shared00.fact1133) (dec_false Shared00.fact1132) (dec_false Shared02.fact517) (dec_false Shared02.fact524) (dec_false Shared02.fact508) (dec_false Shared00.fact1141) (dec_true Shared00.fact1139) (dec_false Shared02.fact525) (dec_true Shared00.fact1157) (dec_false Shared02.fact522) (dec_true Shared02.fact503) (dec_true Shared01.fact421) (dec_true Shared01.fact422) (dec_false Shared02.fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact529, realises498⟩
-- 00001000000000010000001: closed-extension(sum(plane, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness580 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises580 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  Core.mk_realises 4227088 (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow580 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact831, realises580⟩
-- 00001000000010010000001: closed-extension(open-extension(sum(plane, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness597 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact832, fact833, fact835, fact839, fact840, fact834, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact858, fact859, fact860, fact856, fact861, fact862⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises597 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  Core.mk_realises 4231184 (dec_false fact832) (dec_false fact833) (dec_false fact835) (dec_false fact839) (dec_true fact840) (dec_false fact834) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact856) (dec_false fact861) (dec_true fact862)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow597 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact863, realises597⟩
-- 00000000000101010000001: sum(plane, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness609 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises609 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  Core.mk_realises 4237312 (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow609 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact887, realises609⟩
-- 00001110000101010000001: sum(plane, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness614 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises614 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  Core.mk_realises 4237424 (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_true fact892) (dec_true fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow614 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact911, realises614⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact912, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact912) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact936, realises676⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact937, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact937) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact961, realises704⟩
-- 10001000000000010001001: closed-extension(sum(rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness706 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact962, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises706 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  Core.mk_realises 4751377 (dec_true fact962) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow706 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751377 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact986, realises706⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact988, fact989, fact990, fact991, fact996, fact997, fact998, fact1000, fact1002, fact1005, fact1006, fact1011, fact1013, fact1014, fact1015, fact1017, fact1018, fact1019, fact1020, fact1021, fact1024, fact1025, fact1027⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_false fact1000) (dec_false fact1002) (dec_false fact1005) (dec_false fact1006) (dec_true fact1011) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1024) (dec_false fact1025) (dec_true fact1027)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1028, realises867⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1029, fact1030, fact1031, fact1032, fact1034, fact1036, fact1038, fact1039, fact1041, fact1042, fact1043, fact1045, fact1046, fact1048, fact1050, fact1052, fact1053, fact1054, fact1055, fact1057, fact1059, fact1061, fact1064⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1034) (dec_false fact1036) (dec_false fact1038) (dec_false fact1039) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1045) (dec_false fact1046) (dec_true fact1048) (dec_true fact1050) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1057) (dec_true fact1059) (dec_true fact1061) (dec_true fact1064)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1066, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1067, fact1068, fact1069, fact1070, fact1072, fact1075, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1095⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1072) (dec_true fact1075) (dec_true fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1095)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1096, realises935⟩
-- 00000000011101100000111: sum(khalimsky-line, sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness936 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1098, fact1099, fact1100, fact1101, fact1103, fact1105, fact1107, fact1109, fact1111, fact1113, fact1115, fact1117, fact1118, fact1120, fact1122, fact1124, fact1125, fact1126, fact1127, fact1129, fact1131, fact1133, fact1135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises936 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  Core.mk_realises 7368192 (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1103) (dec_false fact1105) (dec_false fact1107) (dec_false fact1109) (dec_false fact1111) (dec_true fact1113) (dec_true fact1115) (dec_true fact1117) (dec_false fact1118) (dec_true fact1120) (dec_true fact1122) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1129) (dec_true fact1131) (dec_true fact1133) (dec_true fact1135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow936 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1137, realises936⟩
-- 00000000111101100000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness937 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1147, fact1148, fact1150, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises937 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  Core.mk_realises 7368448 (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1147) (dec_true fact1148) (dec_true fact1150) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155) (dec_true fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow937 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1165, realises937⟩
-- 00001110111101100000111: sum(khalimsky-line, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness938 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises938 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  Core.mk_realises 7368560 (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_true fact1171) (dec_true fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow938 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1189, realises938⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1190, fact1192, fact1194, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1206, fact1207, fact1208, fact1209, fact1211, fact1213, fact1215, fact1216, fact1217, fact1218, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1190) (dec_false fact1192) (dec_false fact1194) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1211) (dec_false fact1213) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1220, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact222, fact1222, fact1224, fact1226, fact1071, fact1074, fact1077, fact231, fact236, fact238, fact240, fact243, fact350, fact247, fact250, fact253, fact356, fact1228, fact1230, fact259, fact262, fact265, fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false fact222) (dec_false fact1222) (dec_false fact1224) (dec_false fact1226) (dec_true fact1071) (dec_true fact1074) (dec_true fact1077) (dec_false fact231) (dec_true fact236) (dec_false fact238) (dec_false fact240) (dec_true fact243) (dec_true fact350) (dec_true fact247) (dec_true fact250) (dec_false fact253) (dec_false fact356) (dec_false fact1228) (dec_false fact1230) (dec_false fact259) (dec_true fact262) (dec_true fact265) (dec_true fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact269, realises947⟩
-- 00000000011111100000111: sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness948 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1097, fact1231, fact1232, fact1233, fact1102, fact1104, fact1106, fact1108, fact1110, fact1112, fact1114, fact1116, fact1234, fact1119, fact1121, fact1123, fact1235, fact1236, fact1237, fact1128, fact1130, fact1132, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises948 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  Core.mk_realises 7372288 (dec_false fact1097) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1102) (dec_false fact1104) (dec_false fact1106) (dec_false fact1108) (dec_false fact1110) (dec_true fact1112) (dec_true fact1114) (dec_true fact1116) (dec_true fact1234) (dec_true fact1119) (dec_true fact1121) (dec_false fact1123) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1128) (dec_true fact1130) (dec_true fact1132) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow948 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1136, realises948⟩
-- 00000000111111100000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness949 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1138, fact1191, fact1193, fact1195, fact1033, fact1035, fact1037, fact1146, fact1040, fact1149, fact1151, fact1044, fact1205, fact1047, fact1049, fact1051, fact1210, fact1212, fact1214, fact1056, fact1058, fact1060, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises949 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  Core.mk_realises 7372544 (dec_false fact1138) (dec_false fact1191) (dec_false fact1193) (dec_false fact1195) (dec_false fact1033) (dec_false fact1035) (dec_false fact1037) (dec_false fact1146) (dec_true fact1040) (dec_true fact1149) (dec_true fact1151) (dec_true fact1044) (dec_true fact1205) (dec_true fact1047) (dec_true fact1049) (dec_false fact1051) (dec_false fact1210) (dec_false fact1212) (dec_false fact1214) (dec_false fact1056) (dec_true fact1058) (dec_true fact1060) (dec_true fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow949 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1065, realises949⟩
-- 00001110111111100000111: product(poset-two-zeros, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness950 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) := ⟨fact221, fact1221, fact1223, fact1225, fact234, fact1073, fact1076, fact230, fact235, fact310, fact233, fact242, fact349, fact246, fact249, fact252, fact355, fact1227, fact1229, fact258, fact261, fact264, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises950 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  Core.mk_realises 7372656 (dec_false fact221) (dec_false fact1221) (dec_false fact1223) (dec_false fact1225) (dec_true fact234) (dec_true fact1073) (dec_true fact1076) (dec_false fact230) (dec_true fact235) (dec_true fact310) (dec_true fact233) (dec_true fact242) (dec_true fact349) (dec_true fact246) (dec_true fact249) (dec_false fact252) (dec_false fact355) (dec_false fact1227) (dec_false fact1229) (dec_false fact258) (dec_true fact261) (dec_true fact264) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow950 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)), inferInstance, fact268, realises950⟩
-- 00000000000101010000111: closed-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness966 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises966 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  Core.mk_realises 7383040 (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_true fact1259) (dec_true fact1260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow966 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1261, realises966⟩
-- 10000000000101010000111: sum(plane, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness967 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises967 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  Core.mk_realises 7383041 (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_true fact1282) (dec_true fact1283) (dec_true fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow967 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1285, realises967⟩
-- 00001000000101010000111: closed-extension(sum(plane, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness968 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1286, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises968 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  Core.mk_realises 7383056 (dec_false fact1286) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_false fact1299) (dec_true fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow968 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1310, realises968⟩
-- 10001000000101010000111: closed-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness969 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises969 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  Core.mk_realises 7383057 (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow969 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1334, realises969⟩
-- 00001110000101010000111: sum(plane, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness970 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises970 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  Core.mk_realises 7383152 (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow970 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1358, realises970⟩
-- 00000000000111010000111: closed-extension(open-extension(sum(plane, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness978 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1359, fact1361, fact1363, fact1367, fact1360, fact1362, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises978 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  Core.mk_realises 7387136 (dec_false fact1359) (dec_false fact1361) (dec_false fact1363) (dec_false fact1367) (dec_false fact1360) (dec_false fact1362) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow978 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1385, realises978⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_true fact1406) (dec_true fact1407) (dec_true fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1410, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1417, fact1419, fact1421, fact1423, fact1425, fact1427, fact1429, fact1431, fact1432, fact1434, fact1436, fact1438, fact1439, fact1440, fact1441, fact1443, fact1445, fact1447, fact1449⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1417) (dec_true fact1419) (dec_true fact1421) (dec_false fact1423) (dec_true fact1425) (dec_false fact1427) (dec_false fact1429) (dec_true fact1431) (dec_false fact1432) (dec_true fact1434) (dec_true fact1436) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1443) (dec_true fact1445) (dec_true fact1447) (dec_true fact1449)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1451, realises997⟩
-- 00000000111101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness999 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1453, fact1454, fact1455, fact1456, fact1458, fact1460, fact1462, fact1464, fact1466, fact1468, fact1470, fact1472, fact1473, fact1475, fact1477, fact1479, fact1480, fact1481, fact1482, fact1484, fact1486, fact1488, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises999 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  Core.mk_realises 7401216 (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1458) (dec_false fact1460) (dec_false fact1462) (dec_false fact1464) (dec_true fact1466) (dec_true fact1468) (dec_true fact1470) (dec_true fact1472) (dec_false fact1473) (dec_true fact1475) (dec_true fact1477) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1484) (dec_true fact1486) (dec_true fact1488) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow999 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1492, realises999⟩
-- 00001110111101110000111: sum(khalimsky-line, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1000 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) := ⟨Shared00.fact1277, Shared00.fact1279, Shared00.fact1273, Shared00.fact1280, fact1493, fact1494, fact1495, Shared00.fact1263, fact624, Shared00.fact1264, Shared00.fact1265, Shared00.fact1269, Shared00.fact1267, Shared00.fact1274, Shared00.fact1268, Shared00.fact1266, Shared00.fact1275, Shared00.fact1281, Shared00.fact1271, Shared00.fact1270, Shared00.fact1272, Shared00.fact1276, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1000 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  Core.mk_realises 7401328 (dec_false Shared00.fact1277) (dec_false Shared00.fact1279) (dec_false Shared00.fact1273) (dec_false Shared00.fact1280) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_false Shared00.fact1263) (dec_true fact624) (dec_true Shared00.fact1264) (dec_true Shared00.fact1265) (dec_true Shared00.fact1269) (dec_false Shared00.fact1267) (dec_true Shared00.fact1274) (dec_true Shared00.fact1268) (dec_true Shared00.fact1266) (dec_false Shared00.fact1275) (dec_false Shared00.fact1281) (dec_false Shared00.fact1271) (dec_false Shared00.fact1270) (dec_true Shared00.fact1272) (dec_true Shared00.fact1276) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1000 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared00.fact1278, realises1000⟩
-- 00000000000111110000111: closed-extension(sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1001 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1496, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1001 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  Core.mk_realises 7403520 (dec_false fact1496) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1001 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1520, realises1001⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_true fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1544, realises1007⟩
-- 00001110100111110000111: sum(power-nat-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1008 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1411, fact1545, fact1546, fact1547, fact1416, fact1418, fact1420, fact1422, fact1424, fact1426, fact1428, fact1430, fact1548, fact1433, fact1435, fact1437, fact1549, fact1550, fact1551, fact1442, fact1444, fact1446, fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1008 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  Core.mk_realises 7403888 (dec_false fact1411) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1416) (dec_true fact1418) (dec_true fact1420) (dec_false fact1422) (dec_true fact1424) (dec_false fact1426) (dec_false fact1428) (dec_true fact1430) (dec_true fact1548) (dec_true fact1433) (dec_true fact1435) (dec_true fact1437) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1442) (dec_true fact1444) (dec_true fact1446) (dec_true fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1008 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1450, realises1008⟩
-- 00000000111111110000111: sum(power-nat-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1010 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1452, fact1552, fact1553, fact1554, fact1457, fact1459, fact1461, fact1463, fact1465, fact1467, fact1469, fact1471, fact1555, fact1474, fact1476, fact1478, fact1556, fact1557, fact1558, fact1483, fact1485, fact1487, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1010 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  Core.mk_realises 7405312 (dec_false fact1452) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1457) (dec_false fact1459) (dec_false fact1461) (dec_false fact1463) (dec_true fact1465) (dec_true fact1467) (dec_true fact1469) (dec_true fact1471) (dec_true fact1555) (dec_true fact1474) (dec_true fact1476) (dec_true fact1478) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1483) (dec_true fact1485) (dec_true fact1487) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1010 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1491, realises1010⟩
-- 00001110111111110000111: power-nat-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1011 : (¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T1Space TopologyByExample.PowerNatScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T2Space TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (CompactSpace TopologyByExample.PowerNatScottSpace) ∧ (LocallyCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (PrespectralSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(Finite TopologyByExample.PowerNatScottSpace)) ∧ (¬(Countable TopologyByExample.PowerNatScottSpace)) ∧ (FirstCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (SecondCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (BaireSpace TopologyByExample.PowerNatScottSpace) := ⟨Shared00.fact692, Shared00.fact693, Shared00.fact695, Shared00.fact698, Shared00.fact682, Shared00.fact684, Shared00.fact683, Shared00.fact678, Shared00.fact697, Shared00.fact679, Shared00.fact680, Shared00.fact689, Shared00.fact687, Shared00.fact681, Shared00.fact688, Shared00.fact686, Shared00.fact696, Shared00.fact700, Shared00.fact690, Shared00.fact677, Shared00.fact691, Shared00.fact676, Shared00.fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1011 : Core.studyRow (TopologyByExample.PowerNatScottSpace) = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  Core.mk_realises 7405424 (dec_false Shared00.fact692) (dec_false Shared00.fact693) (dec_false Shared00.fact695) (dec_false Shared00.fact698) (dec_true Shared00.fact682) (dec_true Shared00.fact684) (dec_true Shared00.fact683) (dec_false Shared00.fact678) (dec_true Shared00.fact697) (dec_true Shared00.fact679) (dec_true Shared00.fact680) (dec_true Shared00.fact689) (dec_true Shared00.fact687) (dec_true Shared00.fact681) (dec_true Shared00.fact688) (dec_true Shared00.fact686) (dec_false Shared00.fact696) (dec_false Shared00.fact700) (dec_false Shared00.fact690) (dec_false Shared00.fact677) (dec_true Shared00.fact691) (dec_true Shared00.fact676) (dec_true Shared00.fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1011 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PowerNatScottSpace), inferInstance, Shared00.fact675, realises1011⟩
-- 00001110111111100001111: product(poset-two-zeros, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1055 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact172, Shared03.fact850, Shared03.fact846, Shared03.fact851, Shared03.fact843, Shared03.fact852, Shared03.fact849, Shared03.fact838, Shared03.fact847, Shared03.fact839, Shared03.fact841, Shared03.fact127, Shared03.fact114, Shared03.fact154, Shared03.fact842, Shared03.fact108, Shared03.fact159, Shared03.fact853, Shared03.fact844, Shared03.fact136, Shared03.fact845, Shared03.fact848, Shared03.fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1055 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  Core.mk_realises 7896944 (dec_false Shared03.fact172) (dec_false Shared03.fact850) (dec_false Shared03.fact846) (dec_false Shared03.fact851) (dec_true Shared03.fact843) (dec_true Shared03.fact852) (dec_true Shared03.fact849) (dec_false Shared03.fact838) (dec_true Shared03.fact847) (dec_true Shared03.fact839) (dec_true Shared03.fact841) (dec_true Shared03.fact127) (dec_true Shared03.fact114) (dec_true Shared03.fact154) (dec_true Shared03.fact842) (dec_false Shared03.fact108) (dec_false Shared03.fact159) (dec_false Shared03.fact853) (dec_false Shared03.fact844) (dec_true Shared03.fact136) (dec_true Shared03.fact845) (dec_true Shared03.fact848) (dec_true Shared03.fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1055 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact178, realises1055⟩
-- 10001111111111100001111: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1057 : (TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros) ∧ (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.DSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros) ∧ (AlexandrovDiscrete TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.BSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (PrespectralSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(Finite TopologyByExample.PosetTwoZeros)) ∧ (Countable TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (SecondCountableTopology TopologyByExample.PosetTwoZeros) ∧ (BaireSpace TopologyByExample.PosetTwoZeros) := ⟨Shared03.fact597, Shared03.fact598, Shared03.fact590, Shared03.fact599, Shared03.fact586, Shared03.fact600, Shared03.fact596, Shared03.fact120, Shared03.fact594, Shared03.fact581, Shared03.fact583, Shared03.fact122, Shared03.fact111, Shared03.fact121, Shared03.fact584, Shared03.fact105, Shared03.fact158, Shared03.fact601, Shared03.fact587, Shared03.fact134, Shared03.fact588, Shared03.fact595, Shared03.fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1057 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  Core.mk_realises 7897073 (dec_true Shared03.fact597) (dec_false Shared03.fact598) (dec_false Shared03.fact590) (dec_false Shared03.fact599) (dec_true Shared03.fact586) (dec_true Shared03.fact600) (dec_true Shared03.fact596) (dec_true Shared03.fact120) (dec_true Shared03.fact594) (dec_true Shared03.fact581) (dec_true Shared03.fact583) (dec_true Shared03.fact122) (dec_true Shared03.fact111) (dec_true Shared03.fact121) (dec_true Shared03.fact584) (dec_false Shared03.fact105) (dec_false Shared03.fact158) (dec_false Shared03.fact601) (dec_false Shared03.fact587) (dec_true Shared03.fact134) (dec_true Shared03.fact588) (dec_true Shared03.fact595) (dec_true Shared03.fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1057 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PosetTwoZeros), inferInstance, Shared03.fact176, realises1057⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1582, realises1063⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1603, fact1604, fact1605, fact1606⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605) (dec_true fact1606)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1607, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1631, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1632, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1632) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1657, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact987, fact1659, fact1661, fact1663, fact995, fact994, fact993, fact999, fact1001, fact1004, fact1003, fact1010, fact1012, fact1009, fact1008, fact1016, fact1007, fact1667, fact1660, fact1602, fact1023, fact1022, fact1026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact987) (dec_false fact1659) (dec_false fact1661) (dec_false fact1663) (dec_true fact995) (dec_true fact994) (dec_true fact993) (dec_false fact999) (dec_false fact1001) (dec_false fact1004) (dec_false fact1003) (dec_true fact1010) (dec_true fact1012) (dec_true fact1009) (dec_true fact1008) (dec_true fact1016) (dec_true fact1007) (dec_false fact1667) (dec_false fact1660) (dec_true fact1602) (dec_true fact1023) (dec_true fact1022) (dec_true fact1026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact992, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact760, fact768, fact776, fact780, fact784, fact783, fact782, fact759, fact1668, fact771, fact1669, fact1671, fact778, fact1670, fact772, fact1673, fact1672, fact775, fact762, fact800, fact802, fact804, fact1674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact760) (dec_false fact768) (dec_false fact776) (dec_false fact780) (dec_true fact784) (dec_true fact783) (dec_true fact782) (dec_true fact759) (dec_true fact1668) (dec_true fact771) (dec_true fact1669) (dec_true fact1671) (dec_true fact778) (dec_true fact1670) (dec_true fact772) (dec_true fact1673) (dec_true fact1672) (dec_false fact775) (dec_true fact762) (dec_true fact800) (dec_true fact802) (dec_true fact804) (dec_true fact1674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact758, realises1115⟩
-- 10001000000100000001000: sum(countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1201 : (TopologyByExample.TDSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) := ⟨fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1201 : Core.studyRow ((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (526353 : Nat).testBit i.val) :=
  Core.mk_realises 526353 (dec_true fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_true fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (526353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact1698, realises1201⟩
-- 10001000000100000001001: sum(duplicate-countable-branch-space, pseudocircle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1202 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle))) := ⟨fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1202 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)) = (fun i ↦ (4720657 : Nat).testBit i.val) :=
  Core.mk_realises 4720657 (dec_true fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_true fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1202 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4720657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) ⊕ (TopologyByExample.Pseudocircle)), inferInstance, fact1722, realises1202⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
