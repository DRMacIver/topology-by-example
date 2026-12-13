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
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableScottLattice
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
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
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
import TopologyByExample.Theorems.FamilyMainClosures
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
import TopologyByExample.Theorems.PolishSpacesProperties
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
public import TopologyByExample.OpenProblems.Solutions.TbeOp5131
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
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp15 := (TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp16 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp17 := (TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp31 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp32 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp33 := (TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp34 := (TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop
private noncomputable abbrev sp38 := (ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp39 := (TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp42 := (OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp44 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp45 := (OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp46 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp47 := (ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp48 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp52 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp54 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp55 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp56 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp57 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point
private noncomputable abbrev sp60 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp62 := TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp63 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp65 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp66 := (ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp67 := TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp68 := (ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp69 := (OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp70 := (ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)
private noncomputable abbrev sp71 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp72 := (TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)
private noncomputable abbrev sp73 := (ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp74 := (ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp75 := (ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp76 := (ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp77 := (ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp78 := TopologyByExample.ClosedExtension (ℝ × ℝ)
private noncomputable abbrev sp79 := OnePoint TopologyByExample.SequentialFan
private noncomputable abbrev sp80 := TopologyByExample.OpenExtension (ℝ × ℝ)
private noncomputable abbrev sp81 := (ℝ × ℝ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : TopologyByExample.TDSpace (sp45) :=
  propLogic55 _ _ _ Shared03.fact691 Shared03.fact1199 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact1 : ¬(T1Space (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1201 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1192 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact3 : ¬(T2Space (sp45)) :=
  propLogic41 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1187 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1203 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1198 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic41 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : CompactSpace (sp45) :=
  propLogic55 _ _ _ Shared03.fact673 Shared03.fact1183 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1182 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact18 : ¬(Finite (sp45)) :=
  propLogic41 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact19 : ¬(Countable (sp45)) :=
  propLogic44 _ _ _ Shared03.fact1186 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp45)) :=
  propLogic41 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp45)) :=
  propLogic41 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact22 : ¬(BaireSpace (sp45)) :=
  propLogic41 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact23 : T0Space (sp45) :=
  propLogic55 _ _ _ Shared03.fact696 Shared03.fact1200 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact25 : ¬(T1Space (sp39)) :=
  propLogic49 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1134 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact27 : ¬(T2Space (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1143 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.DSpace (sp39) :=
  propLogic52 _ _ _ Shared03.fact1152 Shared03.fact1131 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic52 _ _ _ Shared03.fact982 Shared03.fact1144 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact30 : TopologyByExample.SoberSpace (sp39) :=
  propLogic52 _ _ _ Shared03.fact981 Shared03.fact1139 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1122 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1137 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1123 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1125 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1129 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact36 : CompactSpace (sp39) :=
  propLogic52 _ _ _ Shared03.fact987 Shared03.fact1127 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1135 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1126 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1136 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1145 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(Finite (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1132 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(Countable (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1130 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1138 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact46 : ¬(BaireSpace (sp39)) :=
  propLogic51 _ _ _ Shared03.fact1124 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : T0Space (sp39) :=
  propLogic52 _ _ _ Shared03.fact1003 Shared03.fact1141 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact48 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1244 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(T2Space (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1253 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1254 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1249 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(CompactSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : LocallyCompactSpace (sp38) :=
  propLogic52 _ _ _ Shared03.fact880 Shared00.fact1245 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(PrespectralSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1237 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : ¬(Finite (sp38)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : ¬(Countable (sp38)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(FirstCountableTopology (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1243 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(SecondCountableTopology (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1248 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(BaireSpace (sp38)) :=
  propLogic51 _ _ _ Shared00.fact1235 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact691 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact68 : T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact891 Shared03.fact681 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact69 : TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact864 Shared03.fact687 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact70 : ¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact71 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact682 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact72 : TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact892 Shared03.fact698 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact73 : TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact887 Shared03.fact694 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact74 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact75 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact76 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact77 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact78 : ¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact79 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact80 : ¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact81 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact82 : TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact672 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact84 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact85 : ¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact86 : ¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact87 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact88 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact89 : ¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact90 : T0Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact696 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (OnePoint ℚ)))
private theorem fact91 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic41 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact92 : ¬(T1Space (sp72)) :=
  propLogic41 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact93 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic41 _ _ _ Shared01.fact1239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact94 : ¬(T2Space (sp72)) :=
  propLogic44 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact95 : TopologyByExample.DSpace (sp72) :=
  propLogic55 _ _ _ Shared03.fact1152 Shared03.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact96 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic55 _ _ _ Shared03.fact982 Shared03.fact698 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact97 : TopologyByExample.SoberSpace (sp72) :=
  propLogic55 _ _ _ Shared03.fact981 Shared03.fact694 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact98 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic44 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact99 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact100 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact101 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact102 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact103 : CompactSpace (sp72) :=
  propLogic55 _ _ _ Shared03.fact987 Shared03.fact673 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact104 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact105 : ¬(PrespectralSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact106 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic55 _ _ _ Shared01.fact1330 Shared03.fact672 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact107 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact108 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact109 : ¬(Finite (sp72)) :=
  propLogic44 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact110 : ¬(Countable (sp72)) :=
  propLogic41 _ _ _ Shared03.fact1842 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact111 : ¬(FirstCountableTopology (sp72)) :=
  propLogic44 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact112 : ¬(SecondCountableTopology (sp72)) :=
  propLogic44 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact113 : ¬(BaireSpace (sp72)) :=
  propLogic44 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact114 : T0Space (sp72) :=
  propLogic55 _ _ _ Shared03.fact1003 Shared03.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (OnePoint ℚ)))
private theorem fact115 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1259 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact116 : ¬(T1Space (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1261 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact117 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1253 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact118 : ¬(T2Space (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1263 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact119 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1248 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact120 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1264 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact121 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1258 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact122 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact125 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact126 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic52 _ _ _ Shared03.fact869 Shared02.fact1246 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact127 : ¬(CompactSpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact128 : LocallyCompactSpace (sp47) :=
  propLogic52 _ _ _ Shared03.fact880 Shared02.fact1254 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact129 : ¬(PrespectralSpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact130 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic52 _ _ _ Shared03.fact865 Shared02.fact1243 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact131 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact132 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact133 : ¬(Finite (sp47)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact134 : ¬(Countable (sp47)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact135 : ¬(FirstCountableTopology (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1251 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact136 : ¬(SecondCountableTopology (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1257 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact137 : ¬(BaireSpace (sp47)) :=
  propLogic51 _ _ _ Shared02.fact1240 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : T0Space (sp47) :=
  propLogic52 _ _ _ Shared03.fact890 Shared02.fact1260 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact1847 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(T1Space (sp61)) :=
  propLogic51 _ _ _ Shared03.fact1852 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1221 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(T2Space (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1232 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : TopologyByExample.DSpace (sp61) :=
  propLogic52 _ _ _ Shared03.fact874 Shared03.fact1845 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1233 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1226 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic52 _ _ _ Shared03.fact869 Shared03.fact1840 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact151 : ¬(CompactSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact152 : LocallyCompactSpace (sp61) :=
  propLogic52 _ _ _ Shared03.fact880 Shared02.fact1222 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact153 : ¬(PrespectralSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact154 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic52 _ _ _ Shared03.fact865 Shared02.fact1203 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact155 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact156 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact157 : ¬(Finite (sp61)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact158 : ¬(Countable (sp61)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact159 : ¬(FirstCountableTopology (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1220 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact160 : ¬(SecondCountableTopology (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1225 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact161 : ¬(BaireSpace (sp61)) :=
  propLogic51 _ _ _ Shared02.fact1199 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact162 : T0Space (sp61) :=
  propLogic52 _ _ _ Shared03.fact890 Shared03.fact1849 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact163 : TopologyByExample.TDSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact718 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact164 : ¬(T1Space (sp40)) :=
  propLogic44 _ _ _ Shared03.fact720 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact165 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact713 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact166 : ¬(T2Space (sp40)) :=
  propLogic44 _ _ _ Shared03.fact721 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact167 : TopologyByExample.DSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact710 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact168 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact722 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact169 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact717 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact170 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic44 _ _ _ Shared03.fact700 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact715 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact701 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact704 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact174 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact708 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact175 : ¬(CompactSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact176 : LocallyCompactSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact714 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact177 : ¬(PrespectralSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact178 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact706 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact181 : ¬(Finite (sp40)) :=
  propLogic44 _ _ _ Shared03.fact711 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact182 : ¬(Countable (sp40)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact183 : ¬(FirstCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared03.fact712 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact184 : ¬(SecondCountableTopology (sp40)) :=
  propLogic44 _ _ _ Shared03.fact716 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact185 : ¬(BaireSpace (sp40)) :=
  propLogic44 _ _ _ Shared03.fact703 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact186 : T0Space (sp40) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact719 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact187 : TopologyByExample.TDSpace (sp68) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact166 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact188 : T1Space (sp68) :=
  propLogic55 _ _ _ Shared03.fact891 Shared03.fact141 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic44 _ _ _ Shared02.fact1552 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact190 : ¬(T2Space (sp68)) :=
  propLogic44 _ _ _ Shared01.fact917 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact191 : TopologyByExample.DSpace (sp68) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact142 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact192 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact161 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact193 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact162 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact194 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic44 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact195 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact155 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact196 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact109 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact197 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact108 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact198 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact130 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact199 : ¬(CompactSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact200 : LocallyCompactSpace (sp68) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact129 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact201 : ¬(PrespectralSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact202 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact705 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact204 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic44 _ _ _ Shared01.fact923 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact205 : ¬(Finite (sp68)) :=
  propLogic44 _ _ _ Shared03.fact145 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact206 : ¬(Countable (sp68)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact207 : ¬(FirstCountableTopology (sp68)) :=
  propLogic44 _ _ _ Shared03.fact102 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact208 : ¬(SecondCountableTopology (sp68)) :=
  propLogic44 _ _ _ Shared03.fact158 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact209 : ¬(BaireSpace (sp68)) :=
  propLogic44 _ _ _ Shared03.fact702 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact210 : T0Space (sp68) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact170 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact211 : TopologyByExample.TDSpace (sp41) :=
  propLogic16 _ _ fact187 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty ℝ := by
  have h428 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty (ℝ × ℝ) := by
  have h429 : Nonempty ℝ := condition212
  let : Nonempty ℝ := h429
  have h430 : Nonempty ℝ := condition212
  let : Nonempty ℝ := h430
  have h427 : Nonempty (ℝ × ℝ) := inferInstance
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nonempty (sp68) := by
  have h431 : Nonempty (ℝ × ℝ) := condition213
  let : Nonempty (ℝ × ℝ) := h431
  have h426 : Nonempty (sp68) := inferInstance
  exact h426
private theorem fact215 : ¬(T1Space (sp41)) :=
  have _h432 : Nonempty (sp68) := condition214
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact216 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h435 : Nonempty (sp68) := condition214
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact217 : ¬(T2Space (sp41)) :=
  have _h438 : Nonempty (sp68) := condition214
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact218 : TopologyByExample.DSpace (sp41) :=
  propLogic16 _ _ fact191 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact219 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic18 _ _ fact192 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic18 _ _ fact193 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact221 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic18 _ _ fact194 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact222 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic18 _ _ fact195 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact223 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic18 _ _ fact196 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic18 _ _ fact197 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact225 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic16 _ _ fact198 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact226 : CompactSpace (sp41) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact227 : LocallyCompactSpace (sp41) :=
  propLogic16 _ _ fact200 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact228 : ¬(PrespectralSpace (sp41)) :=
  propLogic18 _ _ fact201 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact229 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic16 _ _ fact202 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic18 _ _ fact203 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h467 : Nonempty (sp68) := condition214
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact232 : ¬(Finite (sp41)) :=
  propLogic18 _ _ fact205 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact233 : ¬(Countable (sp41)) :=
  propLogic18 _ _ fact206 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact234 : ¬(FirstCountableTopology (sp41)) :=
  propLogic18 _ _ fact207 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact235 : ¬(SecondCountableTopology (sp41)) :=
  propLogic18 _ _ fact208 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact236 : ¬(BaireSpace (sp41)) :=
  propLogic18 _ _ fact209 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact237 : T0Space (sp41) :=
  propLogic16 _ _ fact210 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact238 : TopologyByExample.TDSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact691 Shared01.fact130 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : ¬(T1Space (sp42)) :=
  propLogic44 _ _ _ Shared01.fact1254 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic44 _ _ _ Shared01.fact1253 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(T2Space (sp42)) :=
  propLogic41 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic44 _ _ _ Shared01.fact101 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic44 _ _ _ Shared01.fact138 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic44 _ _ _ Shared01.fact126 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic41 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact250 : CompactSpace (sp42) :=
  propLogic55 _ _ _ Shared03.fact673 Shared01.fact84 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact251 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(PrespectralSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic44 _ _ _ Shared01.fact79 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(Finite (sp42)) :=
  propLogic41 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : Countable (sp42) :=
  propLogic55 _ _ _ Shared03.fact680 Shared01.fact98 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(FirstCountableTopology (sp42)) :=
  propLogic41 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(SecondCountableTopology (sp42)) :=
  propLogic41 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(BaireSpace (sp42)) :=
  propLogic41 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : T0Space (sp42) :=
  propLogic55 _ _ _ Shared03.fact696 Shared01.fact133 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : TopologyByExample.TDSpace (sp43) :=
  propLogic52 _ _ _ Shared03.fact691 Shared03.fact1045 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact263 : ¬(T1Space (sp43)) :=
  propLogic51 _ _ _ Shared03.fact1047 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact264 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact265 : ¬(T2Space (sp43)) :=
  propLogic49 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact266 : TopologyByExample.DSpace (sp43) :=
  propLogic52 _ _ _ Shared03.fact682 Shared03.fact1029 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact1043 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact269 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic49 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact271 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact272 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact273 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact274 : CompactSpace (sp43) :=
  propLogic52 _ _ _ Shared03.fact673 Shared03.fact1026 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact275 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact276 : ¬(PrespectralSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact277 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic51 _ _ _ Shared03.fact1024 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact280 : ¬(Finite (sp43)) :=
  propLogic49 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact281 : Countable (sp43) :=
  propLogic52 _ _ _ Shared03.fact680 Shared03.fact1028 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact282 : ¬(FirstCountableTopology (sp43)) :=
  propLogic49 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact283 : ¬(SecondCountableTopology (sp43)) :=
  propLogic49 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact284 : ¬(BaireSpace (sp43)) :=
  propLogic49 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact285 : T0Space (sp43) :=
  propLogic52 _ _ _ Shared03.fact696 Shared03.fact1046 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact286 : TopologyByExample.TDSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact691 Shared00.fact1400 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact287 : T1Space (sp32) :=
  propLogic55 _ _ _ Shared03.fact681 Shared00.fact1403 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact288 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1392 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact289 : ¬(T2Space (sp32)) :=
  propLogic41 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact290 : TopologyByExample.DSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact682 Shared00.fact1389 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1405 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact292 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1398 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact293 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic41 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact294 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact296 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact297 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact298 : CompactSpace (sp32) :=
  propLogic55 _ _ _ Shared03.fact673 Shared00.fact1377 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact299 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact300 : ¬(PrespectralSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact301 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic44 _ _ _ Shared00.fact1375 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact304 : ¬(Finite (sp32)) :=
  propLogic41 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact305 : Countable (sp32) :=
  propLogic55 _ _ _ Shared03.fact680 Shared00.fact1386 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact306 : ¬(FirstCountableTopology (sp32)) :=
  propLogic41 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact307 : ¬(SecondCountableTopology (sp32)) :=
  propLogic41 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact308 : ¬(BaireSpace (sp32)) :=
  propLogic41 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact309 : T0Space (sp32) :=
  propLogic55 _ _ _ Shared03.fact696 Shared00.fact1402 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact310 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic49 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact311 : ¬(T1Space (sp33)) :=
  propLogic49 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact312 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic49 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact313 : ¬(T2Space (sp33)) :=
  propLogic49 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact314 : TopologyByExample.DSpace (sp33) :=
  propLogic52 _ _ _ Shared03.fact207 Shared02.fact1288 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact315 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic52 _ _ _ Shared03.fact797 Shared02.fact1305 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact316 : TopologyByExample.SoberSpace (sp33) :=
  propLogic52 _ _ _ Shared03.fact796 Shared02.fact1301 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact317 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic49 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact318 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1297 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact319 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1272 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact320 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1275 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact321 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1282 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact322 : CompactSpace (sp33) :=
  propLogic52 _ _ _ Shared03.fact1609 Shared02.fact1278 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact323 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1291 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact324 : ¬(PrespectralSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1280 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact325 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1276 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact326 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1293 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact327 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic49 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact328 : ¬(Finite (sp33)) :=
  propLogic49 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact329 : Countable (sp33) :=
  propLogic52 _ _ _ Shared03.fact215 Shared02.fact1284 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact330 : ¬(FirstCountableTopology (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1290 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact331 : ¬(SecondCountableTopology (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1299 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact332 : ¬(BaireSpace (sp33)) :=
  propLogic51 _ _ _ Shared02.fact1274 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact333 : T0Space (sp33) :=
  propLogic52 _ _ _ Shared03.fact242 Shared02.fact1303 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact334 : TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic87 _ _ _ Shared03.fact694 Shared03.fact1899 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact335 : TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared02.fact1390 Shared03.fact691 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact336 : T1Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact675 Shared03.fact681 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact337 : TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared02.fact446 Shared03.fact687 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact338 : ¬(T2Space ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact697 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact339 : TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared03.fact682 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact340 : TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared02.fact1398 Shared03.fact698 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact341 : TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact677 Shared03.fact694 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact342 : ¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact657 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact343 : ¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact692 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact344 : ¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact345 : ¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact661 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact346 : ¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact679 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact347 : ¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact348 : ¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact660 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact349 : ¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact674 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact350 : TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact672 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact351 : ¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact690 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact352 : ¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact699 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact353 : ¬(Finite ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact685 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact354 : Countable ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact666 Shared03.fact680 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact355 : ¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact656 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact356 : ¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact693 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact357 : ¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ))) :=
  propLogic44 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact358 : T0Space ((ℚ) ⊕ (OnePoint ℚ)) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact696 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (OnePoint ℚ)))
private theorem fact359 : TopologyByExample.TDSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact691 Shared02.fact1948 («conditional_rule.sum-t-d» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact360 : T1Space (sp69) :=
  propLogic55 _ _ _ Shared03.fact681 Shared02.fact1941 («conditional_rule.sum-t1» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact361 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic44 _ _ _ Shared02.fact1944 («conditional_rule.sum-kc-space» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact362 : ¬(T2Space (sp69)) :=
  propLogic44 _ _ _ Shared00.fact792 («conditional_rule.sum-t2» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact363 : TopologyByExample.DSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact682 Shared02.fact1942 («conditional_rule.sum-d-space» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact364 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact698 Shared02.fact1959 («conditional_rule.sum-well-filtered» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact365 : TopologyByExample.SoberSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact694 Shared00.fact789 («conditional_rule.sum-sober» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact366 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic44 _ _ _ Shared00.fact770 («conditional_rule.sum-alexandrov» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact367 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact787 («conditional_rule.sum-scott» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact368 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact773 («conditional_rule.sum-b-space» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact369 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact772 («conditional_rule.sum-c-space» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact370 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact779 («conditional_rule.sum-core-compact» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact371 : CompactSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact673 Shared02.fact1929 («conditional_rule.sum-compact» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact372 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact771 («conditional_rule.sum-locally-compact» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact373 : ¬(PrespectralSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact777 («conditional_rule.sum-compact-open-basis» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact374 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic55 _ _ _ Shared03.fact672 Shared02.fact1926 («conditional_rule.sum-coherent» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact375 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact785 («conditional_rule.sum-noetherian» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact376 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic44 _ _ _ Shared00.fact794 («conditional_rule.sum-zero-dimensional» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact377 : ¬(Finite (sp69)) :=
  propLogic44 _ _ _ Shared00.fact783 («conditional_rule.sum-finite» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact378 : Countable (sp69) :=
  propLogic55 _ _ _ Shared03.fact680 Shared00.fact780 («conditional_rule.sum-countable» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact379 : ¬(FirstCountableTopology (sp69)) :=
  propLogic44 _ _ _ Shared00.fact769 («conditional_rule.sum-first-countable» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact380 : ¬(SecondCountableTopology (sp69)) :=
  propLogic44 _ _ _ Shared00.fact788 («conditional_rule.sum-second-countable» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact381 : ¬(BaireSpace (sp69)) :=
  propLogic41 _ _ _ Shared03.fact671 («conditional_rule.sum-baire» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact382 : T0Space (sp69) :=
  propLogic55 _ _ _ Shared03.fact696 Shared02.fact1954 («conditional_rule.sum-t0» (X := (OnePoint ℚ)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact383 : TopologyByExample.TDSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact888 Shared01.fact988 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(T1Space (sp35)) :=
  propLogic51 _ _ _ Shared01.fact991 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact980 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(T2Space (sp35)) :=
  propLogic51 _ _ _ Shared01.fact993 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact971 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact994 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact986 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact869 Shared01.fact966 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(CompactSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : LocallyCompactSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact880 Shared01.fact981 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(PrespectralSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic52 _ _ _ Shared03.fact865 Shared01.fact959 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(Finite (sp35)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(Countable (sp35)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : FirstCountableTopology (sp35) :=
  propLogic52 _ _ _ Shared03.fact879 Shared01.fact976 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(SecondCountableTopology (sp35)) :=
  propLogic51 _ _ _ Shared01.fact984 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact405 : ¬(BaireSpace (sp35)) :=
  propLogic51 _ _ _ Shared01.fact953 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : T0Space (sp35) :=
  propLogic52 _ _ _ Shared03.fact890 Shared01.fact989 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic49 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(T1Space (sp15)) :=
  propLogic49 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic49 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(T2Space (sp15)) :=
  propLogic49 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic51 _ _ _ Shared01.fact971 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic51 _ _ _ Shared01.fact994 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic51 _ _ _ Shared01.fact986 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic49 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic51 _ _ _ Shared01.fact982 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : TopologyByExample.BSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact898 Shared01.fact951 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : TopologyByExample.CSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact899 Shared01.fact956 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact909 Shared01.fact966 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : CompactSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact905 Shared01.fact961 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : LocallyCompactSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact908 Shared01.fact981 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact421 : PrespectralSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact906 Shared01.fact963 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic52 _ _ _ Shared03.fact904 Shared01.fact959 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact423 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic49 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic49 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact425 : ¬(Finite (sp15)) :=
  propLogic49 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(Countable (sp15)) :=
  propLogic49 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact427 : FirstCountableTopology (sp15) :=
  propLogic52 _ _ _ Shared03.fact911 Shared01.fact976 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : ¬(SecondCountableTopology (sp15)) :=
  propLogic51 _ _ _ Shared01.fact984 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact429 : ¬(BaireSpace (sp15)) :=
  propLogic51 _ _ _ Shared01.fact953 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : T0Space (sp15) :=
  propLogic52 _ _ _ Shared03.fact894 Shared01.fact989 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact432 : ¬(T2Space (sp46)) :=
  propLogic51 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact433 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact1050 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact1043 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact435 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact436 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact437 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact438 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact439 : ¬(CompactSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact440 : LocallyCompactSpace (sp46) :=
  propLogic52 _ _ _ Shared03.fact880 Shared03.fact1038 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact441 : ¬(PrespectralSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact442 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact1024 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact445 : ¬(Finite (sp46)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact446 : ¬(BaireSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact1022 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact447 : TopologyByExample.TDSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact888 Shared00.fact884 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact448 : T1Space (sp52) :=
  propLogic52 _ _ _ Shared03.fact891 Shared00.fact1051 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1049 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact450 : ¬(T2Space (sp52)) :=
  propLogic51 _ _ _ Shared00.fact1052 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact451 : TopologyByExample.DSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact874 Shared00.fact868 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact452 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact890 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact453 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact882 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact454 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact869 Shared00.fact1048 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(CompactSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : LocallyCompactSpace (sp52) :=
  propLogic52 _ _ _ Shared03.fact880 Shared00.fact1050 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(PrespectralSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact864 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(Finite (sp52)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(Countable (sp52)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : FirstCountableTopology (sp52) :=
  propLogic52 _ _ _ Shared03.fact879 Shared00.fact872 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : SecondCountableTopology (sp52) :=
  propLogic52 _ _ _ Shared03.fact885 Shared00.fact880 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(BaireSpace (sp52)) :=
  propLogic51 _ _ _ Shared00.fact860 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : T0Space (sp52) :=
  propLogic52 _ _ _ Shared03.fact890 Shared00.fact886 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition471 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h950 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h950
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition472 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h952 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h952
private theorem fact473 : ¬(TopologyByExample.TDSpace (sp55)) :=
  have _h951 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h953 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic53 _ _ _ Shared03.fact912 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact474 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic51 _ _ _ fact473 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact475 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic53 _ _ _ fact474 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact476 : ¬(T1Space (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1494 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact477 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1487 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact478 : ¬(T2Space (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1495 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact479 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1484 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1496 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1492 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact482 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h972 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h973 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic53 _ _ _ Shared03.fact897 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact483 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic51 _ _ _ fact482 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact484 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic53 _ _ _ fact483 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact485 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic93 _ _ _ _ _ Shared03.fact822 Shared03.fact919 Shared03.fact273 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact486 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic52 _ _ _ Shared03.fact1427 fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact487 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic87 _ _ _ Shared03.fact1490 fact486 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact488 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic49 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact489 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic53 _ _ _ fact488 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact490 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic49 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact491 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic53 _ _ _ fact490 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact492 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact273 Shared03.fact909 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact493 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic52 _ _ _ Shared03.fact1414 fact492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact494 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic87 _ _ _ Shared03.fact1482 fact493 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact495 : ¬(CompactSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact496 : LocallyCompactSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact272 Shared03.fact908 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact497 : LocallyCompactSpace (sp21) :=
  propLogic52 _ _ _ Shared03.fact1413 fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact498 : LocallyCompactSpace (sp2) :=
  propLogic87 _ _ _ Shared03.fact1488 fact497 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact499 : PrespectralSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact1149 Shared03.fact906 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact500 : PrespectralSpace (sp21) :=
  propLogic52 _ _ _ Shared03.fact1412 fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact501 : PrespectralSpace (sp2) :=
  propLogic87 _ _ _ Shared03.fact1481 fact500 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact502 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1014 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h1015 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic98 _ _ _ _ _ Shared03.fact262 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact503 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic51 _ _ _ fact502 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact504 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic53 _ _ _ fact503 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1489 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact506 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1497 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact507 : ¬(Finite (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1485 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact508 : ¬(Countable (sp55)) :=
  have _h1028 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h1029 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic53 _ _ _ Shared03.fact896 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact509 : ¬(Countable (sp21)) :=
  propLogic51 _ _ _ fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact510 : ¬(Countable (sp2)) :=
  propLogic53 _ _ _ fact509 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact511 : FirstCountableTopology (sp55) :=
  propLogic33 _ _ _ Shared03.fact1620 Shared03.fact911 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact512 : FirstCountableTopology (sp21) :=
  propLogic52 _ _ _ Shared03.fact1420 fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact513 : FirstCountableTopology (sp2) :=
  propLogic87 _ _ _ Shared03.fact1486 fact512 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact514 : SecondCountableTopology (sp55) :=
  propLogic33 _ _ _ Shared03.fact1629 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact515 : SecondCountableTopology (sp21) :=
  propLogic52 _ _ _ Shared03.fact1419 fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact516 : SecondCountableTopology (sp2) :=
  propLogic87 _ _ _ Shared03.fact1491 fact515 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact517 : ¬(BaireSpace (sp2)) :=
  propLogic50 _ _ _ Shared03.fact1477 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact518 : T0Space (sp55) :=
  propLogic33 _ _ _ Shared03.fact310 Shared03.fact894 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact519 : T0Space (sp21) :=
  propLogic52 _ _ _ Shared03.fact1400 fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact520 : T0Space (sp2) :=
  propLogic87 _ _ _ Shared03.fact1493 fact519 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp21)))
private theorem fact521 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1475 («conditional_rule.sum-t-d» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact522 : ¬(T1Space (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1477 («conditional_rule.sum-t1» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact523 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1470 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact524 : ¬(T2Space (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1478 («conditional_rule.sum-t2» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact525 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact1706 («conditional_rule.sum-d-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact526 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact1713 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact527 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact1711 («conditional_rule.sum-sober» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact528 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1453 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact529 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact1709 («conditional_rule.sum-scott» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact530 : TopologyByExample.BSpace (sp0) :=
  propLogic87 _ _ _ Shared00.fact1455 Shared02.fact1699 («conditional_rule.sum-b-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact531 : TopologyByExample.CSpace (sp0) :=
  propLogic87 _ _ _ Shared00.fact1457 Shared02.fact1701 («conditional_rule.sum-c-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact532 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic87 _ _ _ Shared00.fact1465 Shared02.fact1705 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact533 : ¬(CompactSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1460 («conditional_rule.sum-compact» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact534 : LocallyCompactSpace (sp0) :=
  propLogic87 _ _ _ Shared00.fact1471 Shared02.fact1708 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact535 : PrespectralSpace (sp0) :=
  propLogic87 _ _ _ Shared00.fact1462 Shared02.fact1704 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact536 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact1702 («conditional_rule.sum-coherent» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact537 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1472 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact538 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1479 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact539 : ¬(Finite (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1467 («conditional_rule.sum-finite» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact540 : ¬(Countable (sp0)) :=
  propLogic50 _ _ _ Shared00.fact1466 («conditional_rule.sum-countable» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact541 : FirstCountableTopology (sp0) :=
  propLogic87 _ _ _ Shared00.fact1469 Shared02.fact1707 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact542 : SecondCountableTopology (sp0) :=
  propLogic87 _ _ _ Shared00.fact1473 Shared02.fact1710 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact543 : ¬(BaireSpace (sp0)) :=
  propLogic53 _ _ _ Shared02.fact1700 («conditional_rule.sum-baire» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact544 : T0Space (sp0) :=
  propLogic87 _ _ _ Shared00.fact1476 Shared02.fact1712 («conditional_rule.sum-t0» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact545 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic44 _ _ _ fact473 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact546 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic44 _ _ _ fact545 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact547 : ¬(T1Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact548 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact549 : ¬(T2Space (sp11)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact550 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact551 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic44 _ _ _ fact550 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact552 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact553 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic44 _ _ _ fact552 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact554 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact555 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic44 _ _ _ fact554 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact556 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic44 _ _ _ fact482 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact557 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic44 _ _ _ fact556 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact558 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact607 fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact559 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact584 fact558 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact560 : TopologyByExample.BSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact819 Shared03.fact898 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact561 : TopologyByExample.BSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact601 fact560 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact562 : TopologyByExample.BSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact559 fact561 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact563 : TopologyByExample.CSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact820 Shared03.fact899 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact564 : TopologyByExample.CSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact602 fact563 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact565 : TopologyByExample.CSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact563 fact564 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact566 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact51 fact492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact571 fact566 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact568 : ¬(CompactSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact569 : LocallyCompactSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact50 fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact570 : LocallyCompactSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact570 fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact571 : PrespectralSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact604 fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact572 : PrespectralSpace (sp11) :=
  propLogic55 _ _ _ Shared03.fact568 fact571 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact573 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic44 _ _ _ fact502 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact574 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic44 _ _ _ fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact577 : ¬(Finite (sp11)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact578 : ¬(Countable (sp27)) :=
  propLogic44 _ _ _ fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact579 : ¬(Countable (sp11)) :=
  propLogic44 _ _ _ fact578 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact580 : FirstCountableTopology (sp27) :=
  propLogic55 _ _ _ Shared03.fact68 fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact581 : FirstCountableTopology (sp11) :=
  propLogic55 _ _ _ Shared03.fact575 fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact582 : SecondCountableTopology (sp27) :=
  propLogic55 _ _ _ Shared03.fact81 fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact583 : SecondCountableTopology (sp11) :=
  propLogic55 _ _ _ Shared03.fact585 fact582 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact584 : ¬(BaireSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact585 : ¬(BaireSpace (sp11)) :=
  propLogic44 _ _ _ fact584 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact586 : T0Space (sp27) :=
  propLogic55 _ _ _ Shared03.fact89 fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact587 : T0Space (sp11) :=
  propLogic55 _ _ _ Shared03.fact586 fact586 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp27)))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic44 _ _ _ fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact589 : ¬(T1Space (sp9)) :=
  propLogic41 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact591 : ¬(T2Space (sp9)) :=
  propLogic41 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact592 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic44 _ _ _ fact483 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact596 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact607 fact486 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact597 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic44 _ _ _ fact488 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact51 fact493 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact600 : CompactSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact265 Shared03.fact905 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact601 : CompactSpace (sp21) :=
  propLogic52 _ _ _ Shared02.fact1161 fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact602 : CompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact267 fact601 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact603 : LocallyCompactSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact50 fact497 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact604 : PrespectralSpace (sp9) :=
  propLogic55 _ _ _ Shared03.fact604 fact500 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact605 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic44 _ _ _ fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1226 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h1227 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic50 _ _ _ Shared03.fact297 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic51 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic44 _ _ _ fact607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact610 : ¬(Finite (sp9)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact611 : ¬(Countable (sp9)) :=
  propLogic44 _ _ _ fact509 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact612 : FirstCountableTopology (sp9) :=
  propLogic55 _ _ _ Shared03.fact68 fact512 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact613 : SecondCountableTopology (sp9) :=
  propLogic55 _ _ _ Shared03.fact81 fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact614 : ¬(BaireSpace (sp9)) :=
  propLogic41 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact615 : T0Space (sp9) :=
  propLogic55 _ _ _ Shared03.fact89 fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp21)))
private theorem fact616 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic49 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact617 : ¬(T1Space (sp4)) :=
  propLogic49 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic49 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact619 : ¬(T2Space (sp4)) :=
  propLogic49 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact620 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1706 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1713 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1711 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact623 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic49 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact624 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1709 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact625 : TopologyByExample.BSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact898 Shared02.fact1699 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact626 : TopologyByExample.CSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact899 Shared02.fact1701 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact627 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact909 Shared02.fact1705 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact628 : CompactSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact905 Shared02.fact1703 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact629 : LocallyCompactSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact908 Shared02.fact1708 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact630 : PrespectralSpace (sp4) :=
  propLogic52 _ _ _ Shared03.fact906 Shared02.fact1704 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact631 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1702 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic49 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic49 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact634 : ¬(Finite (sp4)) :=
  propLogic49 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact635 : ¬(Countable (sp4)) :=
  propLogic49 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact636 : FirstCountableTopology (sp4) :=
  propLogic52 _ _ _ Shared03.fact911 Shared02.fact1707 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact637 : SecondCountableTopology (sp4) :=
  propLogic52 _ _ _ Shared03.fact895 Shared02.fact1710 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact638 : ¬(BaireSpace (sp4)) :=
  propLogic51 _ _ _ Shared02.fact1700 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact639 : T0Space (sp4) :=
  propLogic52 _ _ _ Shared03.fact894 Shared02.fact1712 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact640 : ¬(T1Space (sp27)) :=
  propLogic41 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact641 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact642 : ¬(T2Space (sp27)) :=
  propLogic41 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact643 : CompactSpace (sp27) :=
  propLogic55 _ _ _ Shared03.fact267 fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact644 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic44 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic41 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact646 : ¬(Finite (sp27)) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp55)))
private theorem fact647 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact648 : ¬(T1Space (sp74)) :=
  propLogic44 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact649 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact650 : ¬(T2Space (sp74)) :=
  propLogic44 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact651 : TopologyByExample.DSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact1383 Shared03.fact900 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact652 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ Shared03.fact901 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
private theorem fact653 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic55 _ _ _ Shared02.fact1398 fact652 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact654 : TopologyByExample.SoberSpace (sp74) :=
  propLogic55 _ _ _ Shared03.fact677 Shared03.fact901 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact655 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic44 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact656 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic41 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact657 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic41 _ _ _ Shared01.fact1263 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact658 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic41 _ _ _ Shared01.fact1262 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact659 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic41 _ _ _ Shared03.fact678 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact660 : ¬(CompactSpace (sp74)) :=
  propLogic41 _ _ _ Shared03.fact688 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact661 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic41 _ _ _ Shared03.fact659 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact662 : ¬(PrespectralSpace (sp74)) :=
  propLogic41 _ _ _ Shared02.fact436 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact663 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic55 _ _ _ Shared01.fact1268 Shared03.fact904 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact665 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic44 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact666 : ¬(Finite (sp74)) :=
  propLogic44 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact667 : ¬(Countable (sp74)) :=
  propLogic44 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact668 : FirstCountableTopology (sp74) :=
  propLogic55 _ _ _ Shared03.fact686 Shared03.fact911 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact669 : SecondCountableTopology (sp74) :=
  propLogic55 _ _ _ Shared02.fact45 Shared03.fact895 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact670 : ¬(BaireSpace (sp74)) :=
  propLogic41 _ _ _ Shared03.fact670 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact671 : T0Space (sp74) :=
  propLogic55 _ _ _ Shared03.fact695 Shared03.fact894 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact672 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic18 _ _ fact647 («conditional_rule.open-extension-t-d» (X := (sp74)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition673 : Nonempty ℚ := by
  have h1361 : Nonempty ℚ := inferInstance
  exact h1361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition674 : Nonempty (sp74) := by
  have h1362 : Nonempty ℚ := condition673
  let : Nonempty ℚ := h1362
  have h1360 : Nonempty (sp74) := inferInstance
  exact h1360
private theorem fact675 : ¬(T1Space (sp50)) :=
  have _h1363 : Nonempty (sp74) := condition674
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp74)))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1366 : Nonempty (sp74) := condition674
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp74)))
private theorem fact677 : ¬(T2Space (sp50)) :=
  have _h1369 : Nonempty (sp74) := condition674
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp74)))
private theorem fact678 : TopologyByExample.DSpace (sp50) :=
  propLogic16 _ _ fact651 («conditional_rule.open-extension-d-space» (X := (sp74)))
private theorem fact679 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic16 _ _ fact653 («conditional_rule.open-extension-well-filtered» (X := (sp74)))
private theorem fact680 : TopologyByExample.SoberSpace (sp50) :=
  propLogic16 _ _ fact654 («conditional_rule.open-extension-sober» (X := (sp74)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic18 _ _ fact655 («conditional_rule.open-extension-alexandrov» (X := (sp74)))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic18 _ _ fact656 («conditional_rule.open-extension-scott» (X := (sp74)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic18 _ _ fact657 («conditional_rule.open-extension-b-space» (X := (sp74)))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic18 _ _ fact658 («conditional_rule.open-extension-c-space» (X := (sp74)))
private theorem fact685 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic18 _ _ fact659 («conditional_rule.open-extension-core-compact» (X := (sp74)))
private theorem fact686 : CompactSpace (sp50) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp74)))
private theorem fact687 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic18 _ _ fact661 («conditional_rule.open-extension-locally-compact» (X := (sp74)))
private theorem fact688 : ¬(PrespectralSpace (sp50)) :=
  propLogic18 _ _ fact662 («conditional_rule.open-extension-compact-open-basis» (X := (sp74)))
private theorem fact689 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic16 _ _ fact663 («conditional_rule.open-extension-coherent» (X := (sp74)))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic18 _ _ fact664 («conditional_rule.open-extension-noetherian» (X := (sp74)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1398 : Nonempty (sp74) := condition674
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp74)))
private theorem fact692 : ¬(Finite (sp50)) :=
  propLogic18 _ _ fact666 («conditional_rule.open-extension-finite» (X := (sp74)))
private theorem fact693 : ¬(Countable (sp50)) :=
  propLogic18 _ _ fact667 («conditional_rule.open-extension-countable» (X := (sp74)))
private theorem fact694 : FirstCountableTopology (sp50) :=
  propLogic16 _ _ fact668 («conditional_rule.open-extension-first-countable» (X := (sp74)))
private theorem fact695 : SecondCountableTopology (sp50) :=
  propLogic16 _ _ fact669 («conditional_rule.open-extension-second-countable» (X := (sp74)))
private theorem fact696 : ¬(BaireSpace (sp50)) :=
  propLogic18 _ _ fact670 («conditional_rule.open-extension-baire» (X := (sp74)))
private theorem fact697 : T0Space (sp50) :=
  propLogic16 _ _ fact671 («conditional_rule.open-extension-t0» (X := (sp74)))
private theorem fact698 : ¬(TopologyByExample.TDSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact1761 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact699 : ¬(T1Space (sp75)) :=
  propLogic44 _ _ _ Shared02.fact1337 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic44 _ _ _ Shared01.fact1292 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact701 : ¬(T2Space (sp75)) :=
  propLogic44 _ _ _ Shared01.fact1297 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact811 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact1474 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact1469 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic41 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact706 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact707 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact708 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact803 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact710 : ¬(CompactSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact711 : LocallyCompactSpace (sp75) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact802 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact712 : ¬(PrespectralSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact1454 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact714 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact715 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic41 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact716 : ¬(Finite (sp75)) :=
  propLogic41 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact717 : ¬(Countable (sp75)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact718 : FirstCountableTopology (sp75) :=
  propLogic55 _ _ _ Shared03.fact879 Shared03.fact1461 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact719 : SecondCountableTopology (sp75) :=
  propLogic55 _ _ _ Shared03.fact885 Shared03.fact1460 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact720 : ¬(BaireSpace (sp75)) :=
  propLogic44 _ _ _ Shared03.fact1468 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact721 : T0Space (sp75) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact831 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact722 : TopologyByExample.TDSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact90 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : ¬(T1Space (sp76)) :=
  propLogic44 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact724 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : ¬(T2Space (sp76)) :=
  propLogic44 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : ¬(TopologyByExample.DSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact728 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact729 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic41 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact730 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact731 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact732 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact733 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact51 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact734 : ¬(CompactSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact735 : LocallyCompactSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact736 : ¬(PrespectralSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact603 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact738 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(Finite (sp76)) :=
  propLogic44 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(Countable (sp76)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : FirstCountableTopology (sp76) :=
  propLogic55 _ _ _ Shared03.fact879 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : SecondCountableTopology (sp76) :=
  propLogic55 _ _ _ Shared03.fact885 Shared03.fact81 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(BaireSpace (sp76)) :=
  propLogic44 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : T0Space (sp76) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact89 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact238 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : ¬(T1Space (sp58)) :=
  propLogic51 _ _ _ Shared03.fact1499 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact1061 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(T2Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact1071 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : TopologyByExample.DSpace (sp58) :=
  propLogic52 _ _ _ Shared03.fact874 Shared03.fact208 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact234 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic52 _ _ _ Shared03.fact869 Shared03.fact199 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : ¬(CompactSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : LocallyCompactSpace (sp58) :=
  propLogic52 _ _ _ Shared03.fact880 Shared01.fact1062 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(PrespectralSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic52 _ _ _ Shared03.fact865 Shared01.fact1043 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(Finite (sp58)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(Countable (sp58)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : FirstCountableTopology (sp58) :=
  propLogic52 _ _ _ Shared03.fact879 Shared03.fact218 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : SecondCountableTopology (sp58) :=
  propLogic52 _ _ _ Shared03.fact885 Shared03.fact227 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(BaireSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact1039 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : T0Space (sp58) :=
  propLogic52 _ _ _ Shared03.fact890 Shared03.fact243 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : TopologyByExample.TDSpace (sp63) :=
  propLogic55 _ _ _ Shared03.fact888 Shared00.fact820 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact771 : ¬(T1Space (sp63)) :=
  propLogic44 _ _ _ Shared00.fact822 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact813 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact773 : ¬(T2Space (sp63)) :=
  propLogic44 _ _ _ Shared00.fact823 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact774 : TopologyByExample.DSpace (sp63) :=
  propLogic55 _ _ _ Shared03.fact874 Shared00.fact810 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact824 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact818 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact777 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic44 _ _ _ Shared00.fact796 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact816 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact800 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact804 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic55 _ _ _ Shared03.fact869 Shared00.fact808 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact782 : ¬(CompactSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact783 : LocallyCompactSpace (sp63) :=
  propLogic55 _ _ _ Shared03.fact880 Shared00.fact814 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact784 : ¬(PrespectralSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact785 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic55 _ _ _ Shared03.fact865 Shared00.fact806 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact825 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact788 : ¬(Finite (sp63)) :=
  propLogic44 _ _ _ Shared00.fact811 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact789 : ¬(Countable (sp63)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : FirstCountableTopology (sp63) :=
  propLogic55 _ _ _ Shared03.fact879 Shared00.fact812 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : SecondCountableTopology (sp63) :=
  propLogic55 _ _ _ Shared03.fact885 Shared00.fact817 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : ¬(BaireSpace (sp63)) :=
  propLogic44 _ _ _ Shared00.fact803 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : T0Space (sp63) :=
  propLogic55 _ _ _ Shared03.fact890 Shared00.fact821 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : TopologyByExample.TDSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact1044 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : T1Space (sp81) :=
  propLogic55 _ _ _ Shared03.fact891 Shared03.fact205 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(T2Space (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : TopologyByExample.DSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact206 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact230 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact231 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1012 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1040 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1016 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1015 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : TopologyByExample.CoreCompactSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact194 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(CompactSpace (sp81)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : LocallyCompactSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact193 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(PrespectralSpace (sp81)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : TopologyByExample.CoherentSpace (sp81) :=
  propLogic55 _ _ _ Shared03.fact865 Shared02.fact422 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1052 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(Finite (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1032 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(Countable (sp81)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : FirstCountableTopology (sp81) :=
  propLogic55 _ _ _ Shared03.fact879 Shared03.fact214 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : SecondCountableTopology (sp81) :=
  propLogic55 _ _ _ Shared03.fact885 Shared03.fact213 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(BaireSpace (sp81)) :=
  propLogic44 _ _ _ Shared03.fact1021 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : T0Space (sp81) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact241 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic18 _ _ fact698 («conditional_rule.open-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition819 : Nonempty (sp75) := by
  have h1656 : Nonempty (ℝ × ℝ) := condition213
  let : Nonempty (ℝ × ℝ) := h1656
  have h1655 : Nonempty (sp75) := inferInstance
  exact h1655
private theorem fact820 : ¬(T1Space (sp51)) :=
  have _h1657 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp75)))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1660 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp75)))
private theorem fact822 : ¬(T2Space (sp51)) :=
  have _h1663 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp75)))
private theorem fact823 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic18 _ _ fact702 («conditional_rule.open-extension-d-space» (X := (sp75)))
private theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic18 _ _ fact703 («conditional_rule.open-extension-well-filtered» (X := (sp75)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic18 _ _ fact704 («conditional_rule.open-extension-sober» (X := (sp75)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic18 _ _ fact705 («conditional_rule.open-extension-alexandrov» (X := (sp75)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic18 _ _ fact706 («conditional_rule.open-extension-scott» (X := (sp75)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic18 _ _ fact707 («conditional_rule.open-extension-b-space» (X := (sp75)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic18 _ _ fact708 («conditional_rule.open-extension-c-space» (X := (sp75)))
private theorem fact830 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic16 _ _ fact709 («conditional_rule.open-extension-core-compact» (X := (sp75)))
private theorem fact831 : CompactSpace (sp51) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp75)))
private theorem fact832 : LocallyCompactSpace (sp51) :=
  propLogic16 _ _ fact711 («conditional_rule.open-extension-locally-compact» (X := (sp75)))
private theorem fact833 : ¬(PrespectralSpace (sp51)) :=
  propLogic18 _ _ fact712 («conditional_rule.open-extension-compact-open-basis» (X := (sp75)))
private theorem fact834 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic16 _ _ fact713 («conditional_rule.open-extension-coherent» (X := (sp75)))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic18 _ _ fact714 («conditional_rule.open-extension-noetherian» (X := (sp75)))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1692 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact837 : ¬(Finite (sp51)) :=
  propLogic18 _ _ fact716 («conditional_rule.open-extension-finite» (X := (sp75)))
private theorem fact838 : ¬(Countable (sp51)) :=
  propLogic18 _ _ fact717 («conditional_rule.open-extension-countable» (X := (sp75)))
private theorem fact839 : FirstCountableTopology (sp51) :=
  propLogic16 _ _ fact718 («conditional_rule.open-extension-first-countable» (X := (sp75)))
private theorem fact840 : SecondCountableTopology (sp51) :=
  propLogic16 _ _ fact719 («conditional_rule.open-extension-second-countable» (X := (sp75)))
private theorem fact841 : ¬(BaireSpace (sp51)) :=
  propLogic18 _ _ fact720 («conditional_rule.open-extension-baire» (X := (sp75)))
private theorem fact842 : T0Space (sp51) :=
  propLogic16 _ _ fact721 («conditional_rule.open-extension-t0» (X := (sp75)))
private theorem fact843 : TopologyByExample.TDSpace (sp64) :=
  propLogic16 _ _ fact794 («conditional_rule.open-extension-t-d» (X := (sp81)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition844 : Nonempty (sp81) := by
  have h1710 : Nonempty (ℝ × ℝ) := condition213
  let : Nonempty (ℝ × ℝ) := h1710
  have h1709 : Nonempty (sp81) := inferInstance
  exact h1709
private theorem fact845 : ¬(T1Space (sp64)) :=
  have _h1711 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (sp81)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1714 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (sp81)))
private theorem fact847 : ¬(T2Space (sp64)) :=
  have _h1717 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (sp81)))
private theorem fact848 : TopologyByExample.DSpace (sp64) :=
  propLogic16 _ _ fact798 («conditional_rule.open-extension-d-space» (X := (sp81)))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic18 _ _ fact799 («conditional_rule.open-extension-well-filtered» (X := (sp81)))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic18 _ _ fact800 («conditional_rule.open-extension-sober» (X := (sp81)))
private theorem fact851 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic18 _ _ fact801 («conditional_rule.open-extension-alexandrov» (X := (sp81)))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic18 _ _ fact802 («conditional_rule.open-extension-scott» (X := (sp81)))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic18 _ _ fact803 («conditional_rule.open-extension-b-space» (X := (sp81)))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic18 _ _ fact804 («conditional_rule.open-extension-c-space» (X := (sp81)))
private theorem fact855 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic16 _ _ fact805 («conditional_rule.open-extension-core-compact» (X := (sp81)))
private theorem fact856 : CompactSpace (sp64) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp81)))
private theorem fact857 : LocallyCompactSpace (sp64) :=
  propLogic16 _ _ fact807 («conditional_rule.open-extension-locally-compact» (X := (sp81)))
private theorem fact858 : ¬(PrespectralSpace (sp64)) :=
  propLogic18 _ _ fact808 («conditional_rule.open-extension-compact-open-basis» (X := (sp81)))
private theorem fact859 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic16 _ _ fact809 («conditional_rule.open-extension-coherent» (X := (sp81)))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic18 _ _ fact810 («conditional_rule.open-extension-noetherian» (X := (sp81)))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1746 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact862 : ¬(Finite (sp64)) :=
  propLogic18 _ _ fact812 («conditional_rule.open-extension-finite» (X := (sp81)))
private theorem fact863 : ¬(Countable (sp64)) :=
  propLogic18 _ _ fact813 («conditional_rule.open-extension-countable» (X := (sp81)))
private theorem fact864 : FirstCountableTopology (sp64) :=
  propLogic16 _ _ fact814 («conditional_rule.open-extension-first-countable» (X := (sp81)))
private theorem fact865 : SecondCountableTopology (sp64) :=
  propLogic16 _ _ fact815 («conditional_rule.open-extension-second-countable» (X := (sp81)))
private theorem fact866 : ¬(BaireSpace (sp64)) :=
  propLogic18 _ _ fact816 («conditional_rule.open-extension-baire» (X := (sp81)))
private theorem fact867 : T0Space (sp64) :=
  propLogic16 _ _ fact817 («conditional_rule.open-extension-t0» (X := (sp81)))
private theorem fact868 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1475 («conditional_rule.sum-t-d» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact869 : ¬(T1Space (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1477 («conditional_rule.sum-t1» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact870 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1470 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact871 : ¬(T2Space (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1478 («conditional_rule.sum-t2» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact872 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact858 («conditional_rule.sum-d-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact873 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact914 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact874 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact899 («conditional_rule.sum-sober» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact875 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1453 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact876 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic87 _ _ _ Shared03.fact584 Shared03.fact919 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact877 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic87 _ _ _ fact876 Shared02.fact889 («conditional_rule.sum-scott» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact820 («conditional_rule.sum-b-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact827 («conditional_rule.sum-c-space» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact880 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic87 _ _ _ Shared00.fact1465 Shared02.fact848 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact881 : ¬(CompactSpace (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1460 («conditional_rule.sum-compact» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact882 : LocallyCompactSpace (sp7) :=
  propLogic87 _ _ _ Shared00.fact1471 Shared02.fact877 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact883 : PrespectralSpace (sp7) :=
  propLogic87 _ _ _ Shared00.fact1462 Shared01.fact1599 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact884 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic87 _ _ _ Shared00.fact1459 Shared02.fact835 («conditional_rule.sum-coherent» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1472 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1479 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact887 : ¬(Finite (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1467 («conditional_rule.sum-finite» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact888 : ¬(Countable (sp7)) :=
  propLogic50 _ _ _ Shared00.fact1466 («conditional_rule.sum-countable» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact889 : FirstCountableTopology (sp7) :=
  propLogic87 _ _ _ Shared00.fact1469 Shared02.fact871 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact890 : SecondCountableTopology (sp7) :=
  propLogic87 _ _ _ Shared00.fact1473 Shared02.fact894 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact891 : ¬(BaireSpace (sp7)) :=
  propLogic53 _ _ _ Shared02.fact824 («conditional_rule.sum-baire» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact892 : T0Space (sp7) :=
  propLogic87 _ _ _ Shared00.fact1476 Shared02.fact908 («conditional_rule.sum-t0» (X := (sp53)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact894 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic44 _ _ _ fact893 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact895 : ¬(T1Space (sp26)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact897 : ¬(T2Space (sp26)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact898 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact899 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic44 _ _ _ fact898 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact900 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact901 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic44 _ _ _ fact900 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact902 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact903 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic44 _ _ _ fact902 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact904 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic41 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact905 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic44 _ _ _ fact904 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact906 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact919 Shared03.fact607 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact907 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact584 fact906 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact908 : TopologyByExample.BSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact898 Shared03.fact601 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact909 : TopologyByExample.BSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact559 fact908 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact910 : TopologyByExample.CSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact899 Shared03.fact602 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact911 : TopologyByExample.CSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact563 fact910 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact912 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact909 Shared03.fact51 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact913 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact571 fact912 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact914 : ¬(CompactSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact915 : LocallyCompactSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact908 Shared03.fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact916 : LocallyCompactSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact570 fact915 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact917 : PrespectralSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact906 Shared03.fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact918 : PrespectralSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact568 fact917 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact919 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact904 Shared03.fact603 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact920 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic55 _ _ _ Shared03.fact564 fact919 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact921 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact922 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact923 : ¬(Finite (sp26)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact924 : ¬(Countable (sp56)) :=
  propLogic41 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact925 : ¬(Countable (sp26)) :=
  propLogic44 _ _ _ fact924 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact926 : FirstCountableTopology (sp56) :=
  propLogic55 _ _ _ Shared03.fact911 Shared03.fact68 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact927 : FirstCountableTopology (sp26) :=
  propLogic55 _ _ _ Shared03.fact575 fact926 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact928 : SecondCountableTopology (sp56) :=
  propLogic55 _ _ _ Shared03.fact895 Shared03.fact81 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact929 : SecondCountableTopology (sp26) :=
  propLogic55 _ _ _ Shared03.fact585 fact928 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact930 : ¬(BaireSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact85 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact931 : ¬(BaireSpace (sp26)) :=
  propLogic44 _ _ _ fact930 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact932 : T0Space (sp56) :=
  propLogic55 _ _ _ Shared03.fact894 Shared03.fact89 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact933 : T0Space (sp26) :=
  propLogic55 _ _ _ Shared03.fact586 fact932 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact934 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact935 : ¬(T1Space (sp34)) :=
  propLogic49 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact936 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact937 : ¬(T2Space (sp34)) :=
  propLogic49 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact938 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1065 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact939 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1073 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact940 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1070 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact941 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic49 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact942 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1068 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact943 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1055 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact944 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1057 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact945 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact909 Shared00.fact1063 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact946 : CompactSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact905 Shared00.fact1060 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact947 : LocallyCompactSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact908 Shared00.fact1067 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact948 : PrespectralSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact906 Shared00.fact1062 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact949 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic52 _ _ _ Shared03.fact904 Shared00.fact1059 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact950 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact951 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic49 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact952 : ¬(Finite (sp34)) :=
  propLogic49 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact953 : ¬(Countable (sp34)) :=
  propLogic49 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact954 : FirstCountableTopology (sp34) :=
  propLogic52 _ _ _ Shared03.fact911 Shared00.fact1066 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact955 : SecondCountableTopology (sp34) :=
  propLogic52 _ _ _ Shared03.fact895 Shared00.fact1069 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact956 : ¬(BaireSpace (sp34)) :=
  propLogic51 _ _ _ Shared00.fact1056 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact957 : T0Space (sp34) :=
  propLogic52 _ _ _ Shared03.fact894 Shared00.fact1072 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact958 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic49 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact959 : ¬(T1Space (sp20)) :=
  propLogic49 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic49 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact961 : ¬(T2Space (sp20)) :=
  propLogic49 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact962 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact858 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact963 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact914 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact964 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact899 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact965 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic49 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact966 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact919 Shared02.fact889 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact967 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact820 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact968 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact827 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact969 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact909 Shared02.fact848 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact970 : CompactSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact905 Shared01.fact1598 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact971 : LocallyCompactSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact908 Shared02.fact877 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact972 : PrespectralSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact906 Shared01.fact1599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact973 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic52 _ _ _ Shared03.fact904 Shared02.fact835 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic49 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic49 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact976 : ¬(Finite (sp20)) :=
  propLogic49 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact977 : ¬(Countable (sp20)) :=
  propLogic49 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact978 : FirstCountableTopology (sp20) :=
  propLogic52 _ _ _ Shared03.fact911 Shared02.fact871 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact979 : SecondCountableTopology (sp20) :=
  propLogic52 _ _ _ Shared03.fact895 Shared02.fact894 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact980 : ¬(BaireSpace (sp20)) :=
  propLogic51 _ _ _ Shared02.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact981 : T0Space (sp20) :=
  propLogic52 _ _ _ Shared03.fact894 Shared02.fact908 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact982 : ¬(T1Space (sp56)) :=
  propLogic44 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact984 : ¬(T2Space (sp56)) :=
  propLogic44 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact985 : CompactSpace (sp56) :=
  propLogic55 _ _ _ Shared03.fact905 Shared03.fact267 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact986 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic41 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact987 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic44 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact988 : ¬(Finite (sp56)) :=
  propLogic44 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact989 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (sp57))) :=
  propLogic44 _ _ _ Shared03.fact1720 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact990 : ¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (sp57))) :=
  propLogic41 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact991 : TopologyByExample.TDSpace (sp60) :=
  propLogic55 _ _ _ Shared03.fact311 Shared03.fact90 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact992 : ¬(T1Space (sp60)) :=
  propLogic44 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact606 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact994 : ¬(T2Space (sp60)) :=
  propLogic44 _ _ _ Shared03.fact609 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact995 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact98 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact996 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact86 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact997 : AlexandrovDiscrete (sp60) :=
  propLogic55 _ _ _ Shared03.fact271 Shared03.fact49 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact998 : TopologyByExample.BSpace (sp60) :=
  propLogic55 _ _ _ Shared03.fact819 Shared03.fact601 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact999 : PrespectralSpace (sp60) :=
  propLogic55 _ _ _ Shared03.fact1149 Shared03.fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1000 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic41 _ _ _ Shared03.fact297 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1001 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic44 _ _ _ Shared03.fact611 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1002 : ¬(Finite (sp60)) :=
  propLogic44 _ _ _ Shared03.fact605 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1003 : ZeroDimensionalSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instZeroDimensionalSpace
private theorem fact1004 : CompletelyRegularSpace TopologyByExample.SequentialFan :=
  propLogic9 _ _ fact1003 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact1005 : RegularSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact1004 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SequentialFan)))
private theorem fact1006 : R0Space TopologyByExample.SequentialFan :=
  propLogic9 _ _ fact1005 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1007 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan := TopologyByExample.SequentialFan.instAlmostDiscreteSpace
private theorem fact1008 : TopologyByExample.ScatteredSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact1007 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.SequentialFan)))
private theorem fact1009 : T0Space TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact1008 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1010 : T1Space TopologyByExample.SequentialFan :=
  propLogic21 _ _ _ fact1006 fact1009 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact1011 : T1Space (sp79) :=
  propLogic2 _ _ fact1010 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.SequentialFan)))
private theorem fact1012 : TopologyByExample.TDSpace (sp79) :=
  propLogic9 _ _ fact1011 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp79)))
private theorem fact1013 : TopologyByExample.TDSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact888 fact1012 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1014 : T1Space (sp70) :=
  propLogic55 _ _ _ Shared03.fact891 fact1011 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1015 : TopologyByExample.KCSpace (sp79) := TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
private theorem fact1016 : TopologyByExample.KCSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact864 fact1015 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1017 : Countable TopologyByExample.SequentialFan := inferInstance
private theorem fact1018 : HereditarilyLindelofSpace TopologyByExample.SequentialFan :=
  propLogic6 _ _ fact1017 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.SequentialFan)))
private theorem fact1019 : PerfectlyNormalSpace TopologyByExample.SequentialFan :=
  propLogic47 _ _ _ fact1005 fact1018 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.SequentialFan)))
private theorem fact1020 : ¬(FirstCountableTopology TopologyByExample.SequentialFan) := TopologyByExample.SequentialFan.not_firstCountableTopology
private theorem fact1021 : ¬(WeaklyLocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic31 _ _ _ fact1019 fact1020 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1022 : ¬(T2Space (sp79)) :=
  propLogic81 _ _ _ fact1021 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact1023 : ¬(T2Space (sp70)) :=
  propLogic44 _ _ _ fact1022 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1024 : TopologyByExample.DSpace (sp79) :=
  propLogic9 _ _ fact1011 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp79)))
private theorem fact1025 : TopologyByExample.DSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact874 fact1024 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1026 : T25Space TopologyByExample.SequentialFan :=
  propLogic35 _ _ _ fact1009 fact1005 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SequentialFan)))
private theorem fact1027 : T2Space TopologyByExample.SequentialFan :=
  propLogic9 _ _ fact1026 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.SequentialFan)))
private theorem fact1028 : TopologyByExample.WellFilteredSpace (sp79) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ fact1027 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1029 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact892 fact1028 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1030 : TopologyByExample.SoberSpace (sp79) :=
  propLogic80 _ _ _ _ _ _ _ _ _ _ fact1027 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1031 : TopologyByExample.SoberSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact887 fact1030 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1032 : ¬(FirstCountableTopology (sp79)) :=
  propLogic12 _ _ fact1020 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1033 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic1 _ _ fact1032 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp79)))
private theorem fact1034 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic44 _ _ _ fact1033 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1035 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic20 _ _ _ fact1012 fact1033 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp79)))
private theorem fact1036 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic44 _ _ _ fact1035 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1037 : ¬(LocallyCompactSpace TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1038 : ¬(LocallyCompactSpace (sp79)) :=
  propLogic75 _ _ _ _ _ _ _ _ _ _ fact1037 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1039 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic1 _ _ fact1038 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp79)))
private theorem fact1040 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic1 _ _ fact1039 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp79)))
private theorem fact1041 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic44 _ _ _ fact1040 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1042 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic44 _ _ _ fact1039 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1043 : TopologyByExample.SoberSpace TopologyByExample.SequentialFan :=
  propLogic37 _ _ _ fact1008 fact1009 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.SequentialFan)))
private theorem fact1044 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.SequentialFan) :=
  propLogic30 _ _ _ fact1043 fact1037 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1045 : ¬(TopologyByExample.CoreCompactSpace (sp79)) :=
  propLogic79 _ _ _ _ fact1044 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1046 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic44 _ _ _ fact1045 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1047 : ¬(CompactSpace (sp70)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1048 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic44 _ _ _ fact1038 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1049 : ¬(PrespectralSpace (sp79)) :=
  propLogic1 _ _ fact1038 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp79)))
private theorem fact1050 : ¬(PrespectralSpace (sp70)) :=
  propLogic44 _ _ _ fact1049 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1051 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ fact1027 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.SequentialFan)))
private theorem fact1052 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact865 fact1051 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1053 : BaireSpace TopologyByExample.SequentialFan :=
  propLogic9 _ _ fact1008 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1054 : ¬(SecondCountableTopology TopologyByExample.SequentialFan) :=
  propLogic3 _ _ fact1020 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1055 : ¬(Finite TopologyByExample.SequentialFan) :=
  propLogic1 _ _ fact1054 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.SequentialFan) :=
  propLogic164 _ _ _ _ _ fact1017 fact1010 fact1053 fact1055 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic12 _ _ fact1056 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.SequentialFan)))
private theorem fact1058 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic44 _ _ _ fact1057 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1059 : ¬(CompletelyRegularSpace (sp79)) :=
  propLogic78 _ _ _ _ fact1010 fact1021 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.SequentialFan)))
private theorem fact1060 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic3 _ _ fact1059 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp79)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic44 _ _ _ fact1060 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1062 : ¬(Finite (sp79)) :=
  propLogic10 _ _ fact1055 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.SequentialFan)))
private theorem fact1063 : ¬(Finite (sp70)) :=
  propLogic44 _ _ _ fact1062 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1064 : ¬(Countable (sp70)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1065 : ¬(FirstCountableTopology (sp70)) :=
  propLogic44 _ _ _ fact1032 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1066 : ¬(SecondCountableTopology (sp79)) :=
  propLogic12 _ _ fact1054 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1067 : ¬(SecondCountableTopology (sp70)) :=
  propLogic44 _ _ _ fact1066 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1068 : BaireSpace (sp79) :=
  propLogic76 _ _ fact1053 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.SequentialFan)))
private theorem fact1069 : BaireSpace (sp70) :=
  propLogic55 _ _ _ Shared03.fact859 fact1068 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1070 : T0Space (sp79) :=
  propLogic2 _ _ fact1009 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.SequentialFan)))
private theorem fact1071 : T0Space (sp70) :=
  propLogic55 _ _ _ Shared03.fact890 fact1070 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (sp79)))
private theorem fact1072 : TopologyByExample.TDSpace (sp65) :=
  propLogic87 _ _ _ Shared03.fact1880 fact1012 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1073 : T1Space (sp65) :=
  propLogic87 _ _ _ Shared02.fact1956 fact1011 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1074 : TopologyByExample.KCSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1923 fact1015 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1075 : ¬(T2Space (sp65)) :=
  propLogic53 _ _ _ fact1022 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1076 : TopologyByExample.DSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1939 fact1024 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1077 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1958 fact1028 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1078 : TopologyByExample.SoberSpace (sp65) :=
  propLogic87 _ _ _ Shared01.fact1861 fact1030 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic53 _ _ _ fact1033 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic53 _ _ _ fact1035 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic53 _ _ _ fact1040 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic53 _ _ _ fact1039 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1083 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic53 _ _ _ fact1045 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1084 : CompactSpace (sp79) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.SequentialFan)))
private theorem fact1085 : CompactSpace (sp65) :=
  propLogic87 _ _ _ Shared03.fact1867 fact1084 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1086 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic53 _ _ _ fact1038 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1087 : ¬(PrespectralSpace (sp65)) :=
  propLogic53 _ _ _ fact1049 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1088 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic87 _ _ _ Shared02.fact1924 fact1051 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1089 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic53 _ _ _ fact1057 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1090 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic53 _ _ _ fact1060 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1091 : ¬(Finite (sp65)) :=
  propLogic53 _ _ _ fact1062 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1092 : ¬(Countable (sp65)) :=
  propLogic50 _ _ _ Shared02.fact1935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1093 : ¬(FirstCountableTopology (sp65)) :=
  propLogic53 _ _ _ fact1032 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1094 : ¬(SecondCountableTopology (sp65)) :=
  propLogic53 _ _ _ fact1066 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1095 : BaireSpace (sp65) :=
  propLogic87 _ _ _ Shared03.fact1865 fact1068 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1096 : T0Space (sp65) :=
  propLogic87 _ _ _ Shared03.fact1885 fact1070 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (sp79)))
private theorem fact1097 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1002 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1098 : ¬(T1Space (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1005 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact996 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1100 : ¬(T2Space (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1006 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1101 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact993 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1102 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1007 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1103 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic51 _ _ _ Shared03.fact1000 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1108 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact869 Shared03.fact991 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1109 : ¬(CompactSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1110 : LocallyCompactSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact880 Shared03.fact997 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1111 : ¬(PrespectralSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1112 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact865 Shared03.fact986 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1115 : ¬(Finite (sp36)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1116 : ¬(Countable (sp36)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1117 : ¬(FirstCountableTopology (sp36)) :=
  propLogic51 _ _ _ Shared03.fact995 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1118 : ¬(SecondCountableTopology (sp36)) :=
  propLogic51 _ _ _ Shared03.fact999 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1119 : BaireSpace (sp36) :=
  propLogic52 _ _ _ Shared03.fact859 Shared03.fact983 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1120 : T0Space (sp36) :=
  propLogic52 _ _ _ Shared03.fact890 Shared03.fact1004 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic44 _ _ _ Shared03.fact1001 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1122 : ¬(T1Space (sp77)) :=
  propLogic44 _ _ _ Shared03.fact1851 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic44 _ _ _ Shared01.fact1239 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1124 : ¬(T2Space (sp77)) :=
  propLogic44 _ _ _ Shared01.fact1246 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1125 : TopologyByExample.DSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact1152 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1126 : TopologyByExample.WellFilteredSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact892 Shared03.fact982 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1127 : TopologyByExample.SoberSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact887 Shared03.fact981 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic41 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1132 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact990 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1133 : ¬(CompactSpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1134 : LocallyCompactSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact980 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1135 : ¬(PrespectralSpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1136 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact865 Shared01.fact1330 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic41 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1139 : ¬(Finite (sp77)) :=
  propLogic41 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1140 : ¬(Countable (sp77)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1141 : ¬(FirstCountableTopology (sp77)) :=
  propLogic44 _ _ _ Shared03.fact971 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1142 : ¬(SecondCountableTopology (sp77)) :=
  propLogic44 _ _ _ Shared02.fact1224 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1143 : BaireSpace (sp77) :=
  propLogic55 _ _ _ Shared03.fact859 Shared01.fact1329 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1144 : T0Space (sp77) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact1003 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1145 : TopologyByExample.TDSpace (sp18) :=
  propLogic16 _ _ fact262 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1146 : Nonempty (OnePoint ℚ) := by
  have h2308 : Nonempty (OnePoint ℚ) := inferInstance
  exact h2308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1147 : Nonempty (sp43) := by
  have h2309 : Nonempty (OnePoint ℚ) := condition1146
  let : Nonempty (OnePoint ℚ) := h2309
  have h2307 : Nonempty (sp43) := inferInstance
  exact h2307
private theorem fact1148 : ¬(T1Space (sp18)) :=
  have _h2310 : Nonempty (sp43) := condition1147
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2313 : Nonempty (sp43) := condition1147
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1150 : ¬(T2Space (sp18)) :=
  have _h2316 : Nonempty (sp43) := condition1147
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1151 : TopologyByExample.DSpace (sp18) :=
  propLogic16 _ _ fact266 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1152 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ fact267 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1153 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ fact268 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ fact269 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic46 _ _ _ fact270 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ fact271 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ fact272 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1158 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic18 _ _ fact273 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1159 : CompactSpace (sp18) :=
  propLogic16 _ _ fact274 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1160 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic18 _ _ fact275 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1161 : ¬(PrespectralSpace (sp18)) :=
  propLogic18 _ _ fact276 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1162 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic18 _ _ fact277 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ fact278 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2345 : Nonempty (sp43) := condition1147
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1165 : ¬(Finite (sp18)) :=
  propLogic18 _ _ fact280 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1166 : Countable (sp18) :=
  propLogic16 _ _ fact281 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1167 : ¬(FirstCountableTopology (sp18)) :=
  propLogic18 _ _ fact282 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1168 : ¬(SecondCountableTopology (sp18)) :=
  propLogic18 _ _ fact283 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1169 : BaireSpace (sp18) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1170 : T0Space (sp18) :=
  propLogic16 _ _ fact285 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1171 : TopologyByExample.TDSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact1248 fact1012 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1172 : T1Space (sp54) :=
  propLogic55 _ _ _ Shared03.fact1236 fact1011 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1173 : TopologyByExample.KCSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact741 fact1015 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1174 : ¬(T2Space (sp54)) :=
  propLogic44 _ _ _ fact1022 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1175 : TopologyByExample.DSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact1237 fact1024 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1176 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact758 fact1028 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1177 : TopologyByExample.SoberSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact1230 fact1030 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1178 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic41 _ _ _ Shared01.fact733 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1179 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic41 _ _ _ Shared01.fact754 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1180 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic41 _ _ _ Shared01.fact736 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1181 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic41 _ _ _ Shared01.fact735 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1182 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1232 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1183 : ¬(CompactSpace (sp54)) :=
  propLogic41 _ _ _ Shared01.fact744 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1184 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic41 _ _ _ Shared03.fact1231 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1185 : ¬(PrespectralSpace (sp54)) :=
  propLogic41 _ _ _ Shared01.fact745 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1186 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic55 _ _ _ Shared01.fact742 fact1051 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1187 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic41 _ _ _ Shared01.fact753 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1188 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic44 _ _ _ fact1060 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1189 : ¬(Finite (sp54)) :=
  propLogic41 _ _ _ Shared01.fact751 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1190 : Countable (sp79) :=
  propLogic2 _ _ fact1017 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.SequentialFan)))
private theorem fact1191 : Countable (sp54) :=
  propLogic55 _ _ _ Shared01.fact748 fact1190 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1192 : ¬(FirstCountableTopology (sp54)) :=
  propLogic44 _ _ _ fact1032 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1193 : ¬(SecondCountableTopology (sp54)) :=
  propLogic44 _ _ _ fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1194 : BaireSpace (sp54) :=
  propLogic55 _ _ _ Shared03.fact1224 fact1068 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1195 : T0Space (sp54) :=
  propLogic55 _ _ _ Shared03.fact1251 fact1070 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp79)))
private theorem fact1196 : TopologyByExample.TDSpace (sp31) :=
  propLogic52 _ _ _ Shared03.fact888 Shared03.fact963 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1197 : ¬(T1Space (sp31)) :=
  propLogic51 _ _ _ Shared03.fact966 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic51 _ _ _ Shared03.fact954 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1199 : ¬(T2Space (sp31)) :=
  propLogic51 _ _ _ Shared03.fact968 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1200 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic51 _ _ _ Shared03.fact947 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic51 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1202 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic51 _ _ _ Shared03.fact961 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1203 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic49 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1204 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1205 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic52 _ _ _ Shared03.fact869 Shared03.fact944 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1208 : ¬(CompactSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1209 : LocallyCompactSpace (sp31) :=
  propLogic52 _ _ _ Shared03.fact880 Shared03.fact955 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1210 : ¬(PrespectralSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1211 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic51 _ _ _ Shared03.fact939 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic49 _ _ _ Shared03.fact893 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1214 : ¬(Finite (sp31)) :=
  propLogic49 _ _ _ Shared03.fact876 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1215 : ¬(Countable (sp31)) :=
  propLogic49 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1216 : FirstCountableTopology (sp31) :=
  propLogic52 _ _ _ Shared03.fact879 Shared03.fact952 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1217 : ¬(SecondCountableTopology (sp31)) :=
  propLogic51 _ _ _ Shared03.fact960 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1218 : BaireSpace (sp31) :=
  propLogic52 _ _ _ Shared03.fact859 Shared03.fact936 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1219 : T0Space (sp31) :=
  propLogic52 _ _ _ Shared03.fact890 Shared03.fact965 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1220 : TopologyByExample.TDSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact888 Shared03.fact424 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1221 : ¬(T1Space (sp66)) :=
  propLogic44 _ _ _ Shared03.fact425 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact421 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1223 : ¬(T2Space (sp66)) :=
  propLogic44 _ _ _ Shared03.fact426 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1224 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1225 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1226 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact423 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic41 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1231 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact411 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1232 : ¬(CompactSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1233 : LocallyCompactSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact410 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1234 : ¬(PrespectralSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1235 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact407 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic44 _ _ _ Shared03.fact429 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1238 : ¬(Finite (sp66)) :=
  propLogic44 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1239 : ¬(Countable (sp66)) :=
  propLogic44 _ _ _ Shared03.fact413 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1240 : FirstCountableTopology (sp66) :=
  propLogic55 _ _ _ Shared03.fact879 Shared03.fact417 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1241 : ¬(SecondCountableTopology (sp66)) :=
  propLogic44 _ _ _ Shared03.fact422 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1242 : BaireSpace (sp66) :=
  propLogic55 _ _ _ Shared03.fact859 Shared03.fact404 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1243 : T0Space (sp66) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact419 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1244 : TopologyByExample.ScatteredSpace (sp67) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1245 : T0Space (sp67) :=
  propLogic6 _ _ fact1244 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (sp67)))
private theorem fact1246 : AlexandrovDiscrete (sp67) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1247 : TopologyByExample.TDSpace (sp67) :=
  propLogic47 _ _ _ fact1245 fact1246 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (sp67)))
private theorem fact1248 : TopologyByExample.AnticompactSpace (sp67) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FamilyMainClosures.particularPoint_anticompactSpace))
private theorem fact1249 : LocallyCompactSpace (sp67) :=
  propLogic6 _ _ fact1246 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (sp67)))
private theorem fact1250 : WeaklyLocallyCompactSpace (sp67) :=
  propLogic6 _ _ fact1249 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp67)))
private theorem fact1251 : PreirreducibleSpace (sp67) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact1252 : ∀ S : Set (Set (sp67)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic9 _ _ fact1251 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (sp67)))
private theorem fact1253 : ¬(Countable (sp67)) :=
  have h2522 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2522
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2522
    exact (not_countable))
private theorem fact1254 : ¬(DiscreteTopology (sp67)) :=
  propLogic7 _ _ _ fact1252 fact1253 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (sp67)) (h1 := h1))
private theorem fact1255 : ¬(T1Space (sp67)) :=
  propLogic165 _ _ _ _ fact1248 fact1250 fact1254 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (sp67)))
private theorem fact1256 : FirstCountableTopology (sp67) :=
  propLogic6 _ _ fact1246 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp67)))
private theorem fact1257 : ¬(Finite (sp67)) :=
  have h2532 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2532
  have h2533 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2532
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2533
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2532
    let h_infinite := h2533
    exact (Infinite.not_finite))
private theorem fact1258 : ¬(Subsingleton (sp67)) :=
  propLogic3 _ _ fact1257 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (sp67)))
private theorem fact1259 : ¬(T2Space (sp67)) :=
  propLogic25 _ _ _ fact1251 fact1258 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (sp67)))
private theorem fact1260 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp67)) :=
  propLogic25 _ _ _ fact1256 fact1259 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp67)))
private theorem fact1261 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic1 _ _ fact1260 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp67)))
private theorem fact1262 : TopologyByExample.DSpace (sp67) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
private theorem fact1263 : TopologyByExample.SoberSpace (sp67) :=
  propLogic37 _ _ _ fact1244 fact1245 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (sp67)))
private theorem fact1264 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic6 _ _ fact1263 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp67)))
private theorem fact1265 : TopologyByExample.BSpace (sp67) :=
  propLogic6 _ _ fact1246 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (sp67)))
private theorem fact1266 : TopologyByExample.CSpace (sp67) :=
  propLogic6 _ _ fact1265 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp67)))
private theorem fact1267 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic21 _ _ _ fact1266 fact1262 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp67)))
private theorem fact1268 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic9 _ _ fact1249 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp67)))
private theorem fact1269 : ¬(CompactSpace (sp67)) :=
  propLogic14 _ _ _ fact1248 fact1257 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (sp67)))
private theorem fact1270 : PrespectralSpace (sp67) :=
  propLogic6 _ _ fact1265 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp67)))
private theorem fact1271 : TopologyByExample.CoherentSpace (sp67) := TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
private theorem fact1272 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic166 _ _ _ _ fact1246 fact1262 fact1257 (fun _ _ _ ↦ «conditional_rule.noetherian-alexandrov-d-space-implies-finite» (X := (sp67)))
private theorem fact1273 : LocallyConnectedSpace (sp67) :=
  propLogic6 _ _ fact1251 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (sp67)))
private theorem fact1274 : ¬(TopologyByExample.CountablyMetacompactSpace (sp67)) :=
  have h2562 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2562
  have h2563 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2562
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2563
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2562
    let h_infinite := h2563
    exact (TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite))
private theorem fact1275 : ¬(TopologyByExample.CountablyParacompactSpace (sp67)) :=
  propLogic3 _ _ fact1274 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (sp67)))
private theorem fact1276 : ¬(PerfectlyNormalSpace (sp67)) :=
  propLogic3 _ _ fact1275 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (sp67)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic25 _ _ _ fact1273 fact1276 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp67)))
private theorem fact1278 : ¬(LindelofSpace (sp67)) :=
  have h2569 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2569
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2569
    exact (TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology))
private theorem fact1279 : ¬(SecondCountableTopology (sp67)) :=
  propLogic3 _ _ fact1278 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (sp67)))
private theorem fact1280 : BaireSpace (sp67) :=
  propLogic9 _ _ fact1244 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (sp67)))
private theorem fact1281 : TopologyByExample.TDSpace (sp28) :=
  propLogic16 _ _ fact447 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty (sp52) := by
  have h2577 : Nonempty (ℝ × ℝ) := condition213
  let : Nonempty (ℝ × ℝ) := h2577
  have h2576 : Nonempty (sp52) := inferInstance
  exact h2576
private theorem fact1283 : ¬(T1Space (sp28)) :=
  have _h2578 : Nonempty (sp52) := condition1282
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2581 : Nonempty (sp52) := condition1282
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1285 : ¬(T2Space (sp28)) :=
  have _h2584 : Nonempty (sp52) := condition1282
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1286 : TopologyByExample.DSpace (sp28) :=
  propLogic16 _ _ fact451 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic18 _ _ fact452 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic18 _ _ fact453 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic15 _ _ fact454 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic46 _ _ _ fact455 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic18 _ _ fact456 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic18 _ _ fact457 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1293 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic16 _ _ fact458 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1294 : ¬(CompactSpace (sp28)) :=
  propLogic18 _ _ fact459 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1295 : LocallyCompactSpace (sp28) :=
  propLogic16 _ _ fact460 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1296 : ¬(PrespectralSpace (sp28)) :=
  propLogic18 _ _ fact461 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1297 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ fact462 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ fact463 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2613 : Nonempty (sp52) := condition1282
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1300 : ¬(Finite (sp28)) :=
  propLogic18 _ _ fact465 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1301 : ¬(Countable (sp28)) :=
  propLogic18 _ _ fact466 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1302 : FirstCountableTopology (sp28) :=
  propLogic16 _ _ fact467 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1303 : SecondCountableTopology (sp28) :=
  propLogic16 _ _ fact468 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1304 : BaireSpace (sp28) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1305 : T0Space (sp28) :=
  propLogic16 _ _ fact470 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1622 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1307 : ¬(T1Space (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1628 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1617 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1309 : ¬(T2Space (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1633 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1310 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1359 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1311 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic53 _ _ _ fact1310 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1312 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1385 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1313 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic53 _ _ _ fact1312 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1314 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1386 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1315 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic53 _ _ _ fact1314 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1600 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1317 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1379 fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1318 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact1620 fact1317 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1601 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1320 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1605 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1321 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1355 fact492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact1609 fact1321 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1323 : ¬(CompactSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1606 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1324 : LocallyCompactSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1354 fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1325 : LocallyCompactSpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact1618 fact1324 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1326 : PrespectralSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1545 fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1327 : PrespectralSpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact1608 fact1326 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1328 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic44 _ _ _ fact502 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1329 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic53 _ _ _ fact1328 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1619 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1634 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1332 : ¬(Finite (sp1)) :=
  propLogic50 _ _ _ Shared02.fact1610 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1333 : ¬(Countable (sp23)) :=
  propLogic44 _ _ _ fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1334 : ¬(Countable (sp1)) :=
  propLogic53 _ _ _ fact1333 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1335 : FirstCountableTopology (sp23) :=
  propLogic55 _ _ _ Shared03.fact1555 fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1336 : FirstCountableTopology (sp1) :=
  propLogic87 _ _ _ Shared02.fact1611 fact1335 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1337 : SecondCountableTopology (sp23) :=
  propLogic55 _ _ _ Shared03.fact1565 fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1338 : SecondCountableTopology (sp1) :=
  propLogic87 _ _ _ Shared02.fact1621 fact1337 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1339 : BaireSpace (sp55) :=
  have _h2696 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h2697 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic90 _ _ _ _ _ _ _ Shared03.fact1146 Shared03.fact908 fact652 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1340 : BaireSpace (sp23) :=
  propLogic55 _ _ _ Shared03.fact1342 fact1339 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1341 : BaireSpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact1604 fact1340 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1342 : T0Space (sp23) :=
  propLogic55 _ _ _ Shared03.fact1384 fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1343 : T0Space (sp1) :=
  propLogic87 _ _ _ Shared02.fact1623 fact1342 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1344 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic44 _ _ _ fact474 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1345 : ¬(T1Space (sp8)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1346 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1347 : ¬(T2Space (sp8)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1348 : TopologyByExample.DSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact821 Shared03.fact900 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1349 : TopologyByExample.DSpace (sp21) :=
  propLogic52 _ _ _ Shared02.fact2021 fact1348 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1350 : TopologyByExample.DSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact573 fact1349 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1351 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact1169 fact652 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1352 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic52 _ _ _ Shared02.fact1156 fact1351 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1353 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact593 fact1352 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1354 : TopologyByExample.SoberSpace (sp55) :=
  propLogic33 _ _ _ Shared03.fact1158 Shared03.fact901 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1355 : TopologyByExample.SoberSpace (sp21) :=
  propLogic52 _ _ _ Shared02.fact1155 fact1354 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1356 : TopologyByExample.SoberSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact587 fact1355 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1357 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic44 _ _ _ fact483 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1358 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact584 fact486 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1359 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic44 _ _ _ fact488 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1360 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic44 _ _ _ fact490 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1361 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact571 fact493 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1362 : ¬(CompactSpace (sp8)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1363 : LocallyCompactSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact570 fact497 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1364 : PrespectralSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact568 fact500 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1365 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic44 _ _ _ fact503 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1366 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1368 : ¬(Finite (sp8)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1369 : ¬(Countable (sp8)) :=
  propLogic44 _ _ _ fact509 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1370 : FirstCountableTopology (sp8) :=
  propLogic55 _ _ _ Shared03.fact575 fact512 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1371 : SecondCountableTopology (sp8) :=
  propLogic55 _ _ _ Shared03.fact585 fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1372 : BaireSpace (sp21) :=
  propLogic52 _ _ _ Shared03.fact1407 fact1339 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1373 : BaireSpace (sp8) :=
  propLogic55 _ _ _ Shared03.fact561 fact1372 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1374 : T0Space (sp8) :=
  propLogic55 _ _ _ Shared03.fact586 fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp21)))
private theorem fact1375 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic49 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1376 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic44 _ _ _ fact1375 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1377 : ¬(T1Space (sp3)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1378 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1379 : ¬(T2Space (sp3)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1380 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact1071 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1381 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic44 _ _ _ fact1380 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1382 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact1085 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1383 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic44 _ _ _ fact1382 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1384 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact1079 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1385 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic44 _ _ _ fact1384 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1386 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic49 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic44 _ _ _ fact1386 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1388 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact1076 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1389 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic44 _ _ _ fact1388 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1390 : TopologyByExample.BSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact898 Shared02.fact1051 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1391 : TopologyByExample.BSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact559 fact1390 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1392 : TopologyByExample.CSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact899 Shared02.fact1060 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1393 : TopologyByExample.CSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact563 fact1392 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1394 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact909 Shared02.fact1068 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1395 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact571 fact1394 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1396 : ¬(CompactSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1397 : LocallyCompactSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact908 Shared02.fact1075 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1398 : LocallyCompactSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact570 fact1397 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1399 : PrespectralSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact906 Shared02.fact1066 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1400 : PrespectralSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact568 fact1399 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1401 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact1062 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1402 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic44 _ _ _ fact1401 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1403 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1404 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1405 : ¬(Finite (sp3)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1406 : ¬(Countable (sp12)) :=
  propLogic49 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1407 : ¬(Countable (sp3)) :=
  propLogic44 _ _ _ fact1406 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1408 : FirstCountableTopology (sp12) :=
  propLogic52 _ _ _ Shared03.fact911 Shared02.fact1073 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1409 : FirstCountableTopology (sp3) :=
  propLogic55 _ _ _ Shared03.fact575 fact1408 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1410 : SecondCountableTopology (sp12) :=
  propLogic52 _ _ _ Shared03.fact895 Shared02.fact1078 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1411 : SecondCountableTopology (sp3) :=
  propLogic55 _ _ _ Shared03.fact585 fact1410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1412 : BaireSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact903 Shared02.fact1058 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1413 : BaireSpace (sp3) :=
  propLogic55 _ _ _ Shared03.fact561 fact1412 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1414 : T0Space (sp12) :=
  propLogic52 _ _ _ Shared03.fact894 Shared02.fact1082 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1415 : T0Space (sp3) :=
  propLogic55 _ _ _ Shared03.fact586 fact1414 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp12)))
private theorem fact1416 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic44 _ _ _ fact473 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1417 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic44 _ _ _ fact1416 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1418 : ¬(T1Space (sp10)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1419 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1420 : ¬(T2Space (sp10)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1421 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic44 _ _ _ fact1310 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1422 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic44 _ _ _ fact1312 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1423 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic44 _ _ _ fact1314 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1424 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic44 _ _ _ fact482 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic44 _ _ _ fact1424 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1426 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact584 fact1317 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1427 : TopologyByExample.BSpace (sp23) :=
  propLogic55 _ _ _ Shared02.fact726 fact560 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1428 : TopologyByExample.BSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact559 fact1427 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1429 : TopologyByExample.CSpace (sp23) :=
  propLogic55 _ _ _ Shared02.fact728 fact563 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1430 : TopologyByExample.CSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact563 fact1429 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1431 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact571 fact1321 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1432 : ¬(CompactSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1433 : LocallyCompactSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact570 fact1324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1434 : PrespectralSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact568 fact1326 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1435 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic44 _ _ _ fact1328 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1436 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1437 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1438 : ¬(Finite (sp10)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1439 : ¬(Countable (sp10)) :=
  propLogic44 _ _ _ fact1333 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1440 : FirstCountableTopology (sp10) :=
  propLogic55 _ _ _ Shared03.fact575 fact1335 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1441 : SecondCountableTopology (sp10) :=
  propLogic55 _ _ _ Shared03.fact585 fact1337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1442 : BaireSpace (sp10) :=
  propLogic55 _ _ _ Shared03.fact561 fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1443 : T0Space (sp10) :=
  propLogic55 _ _ _ Shared03.fact586 fact1342 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1444 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic44 _ _ _ fact473 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1445 : ¬(T1Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1447 : ¬(T2Space (sp25)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1448 : TopologyByExample.DSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact573 fact1348 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1449 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact593 fact1351 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1450 : TopologyByExample.SoberSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact587 fact1354 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic44 _ _ _ fact482 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1452 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact584 fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1453 : TopologyByExample.BSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact559 fact560 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1454 : TopologyByExample.CSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact563 fact563 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1455 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact571 fact492 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1456 : ¬(CompactSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1457 : LocallyCompactSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact570 fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1458 : PrespectralSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact568 fact499 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1459 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic44 _ _ _ fact502 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1460 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1461 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1462 : ¬(Finite (sp25)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1463 : ¬(Countable (sp25)) :=
  propLogic44 _ _ _ fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1464 : FirstCountableTopology (sp25) :=
  propLogic55 _ _ _ Shared03.fact575 fact511 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1465 : SecondCountableTopology (sp25) :=
  propLogic55 _ _ _ Shared03.fact585 fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1466 : BaireSpace (sp25) :=
  propLogic55 _ _ _ Shared03.fact561 fact1339 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1467 : T0Space (sp25) :=
  propLogic55 _ _ _ Shared03.fact586 fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1468 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic51 _ _ _ fact1416 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1469 : ¬(T1Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1390 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1470 : ¬(T1Space (sp6)) :=
  propLogic51 _ _ _ fact1469 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1471 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1364 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic51 _ _ _ fact1471 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1473 : ¬(T2Space (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1392 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1474 : ¬(T2Space (sp6)) :=
  propLogic51 _ _ _ fact1473 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1475 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic51 _ _ _ fact1310 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1476 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic51 _ _ _ fact1312 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1477 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic51 _ _ _ fact1314 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic51 _ _ _ fact1424 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1479 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact1427 fact1317 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic49 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic49 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1482 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact1414 fact1321 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1483 : CompactSpace (sp23) :=
  propLogic55 _ _ _ Shared02.fact731 fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1484 : CompactSpace (sp6) :=
  propLogic52 _ _ _ Shared02.fact1161 fact1483 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1485 : LocallyCompactSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact1413 fact1324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1486 : PrespectralSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact1412 fact1326 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1487 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic51 _ _ _ fact1328 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1488 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic44 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic51 _ _ _ fact1488 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic51 _ _ _ fact1490 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1492 : ¬(Finite (sp23)) :=
  propLogic41 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp55)))
private theorem fact1493 : ¬(Finite (sp6)) :=
  propLogic51 _ _ _ fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1494 : ¬(Countable (sp6)) :=
  propLogic51 _ _ _ fact1333 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1495 : FirstCountableTopology (sp6) :=
  propLogic52 _ _ _ Shared03.fact1420 fact1335 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1496 : SecondCountableTopology (sp6) :=
  propLogic52 _ _ _ Shared03.fact1419 fact1337 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1497 : BaireSpace (sp6) :=
  propLogic52 _ _ _ Shared03.fact1407 fact1340 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1498 : T0Space (sp6) :=
  propLogic52 _ _ _ Shared03.fact1400 fact1342 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1499 : ¬(T1Space (sp55)) :=
  have _h3017 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h3018 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic50 _ _ _ Shared03.fact1165 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1500 : ¬(T1Space (sp21)) :=
  propLogic51 _ _ _ fact1499 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3023 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h3024 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic89 _ _ _ Shared03.fact1155 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1502 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic51 _ _ _ fact1501 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1503 : ¬(T2Space (sp55)) :=
  have _h3029 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h3030 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic50 _ _ _ Shared03.fact1167 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1504 : ¬(T2Space (sp21)) :=
  propLogic51 _ _ _ fact1503 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1505 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3035 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h3036 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic50 _ _ _ Shared03.fact1173 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1506 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic51 _ _ _ fact1505 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1507 : ¬(Finite (sp55)) :=
  have _h3041 : Nonempty TopologyByExample.PosetTwoZeros := condition471
  have _h3042 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  propLogic50 _ _ _ Shared03.fact285 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1508 : ¬(Finite (sp21)) :=
  propLogic51 _ _ _ fact1507 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp55)))
private theorem fact1509 : ¬(T1Space (sp12)) :=
  propLogic49 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1510 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic49 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1511 : ¬(T2Space (sp12)) :=
  propLogic49 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1512 : CompactSpace (sp12) :=
  propLogic52 _ _ _ Shared03.fact905 Shared02.fact1064 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1513 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic49 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1514 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic49 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1515 : ¬(Finite (sp12)) :=
  propLogic49 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1516 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic18 _ _ fact698 («conditional_rule.closed-extension-t-d» (X := (sp75)))
private theorem fact1517 : ¬(T1Space (sp49)) :=
  have _h3062 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp75)))
private theorem fact1518 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3065 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp75)))
private theorem fact1519 : ¬(T2Space (sp49)) :=
  have _h3068 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp75)))
private theorem fact1520 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic18 _ _ fact702 («conditional_rule.closed-extension-d-space» (X := (sp75)))
private theorem fact1521 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic18 _ _ fact703 («conditional_rule.closed-extension-well-filtered» (X := (sp75)))
private theorem fact1522 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic18 _ _ fact704 («conditional_rule.closed-extension-sober» (X := (sp75)))
private theorem fact1523 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic15 _ _ fact705 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp75)))
private theorem fact1524 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic46 _ _ _ fact706 («conditional_rule.closed-extension-scott» (X := (sp75)))
private theorem fact1525 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic18 _ _ fact707 («conditional_rule.closed-extension-b-space» (X := (sp75)))
private theorem fact1526 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic18 _ _ fact708 («conditional_rule.closed-extension-c-space» (X := (sp75)))
private theorem fact1527 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic16 _ _ fact709 («conditional_rule.closed-extension-core-compact» (X := (sp75)))
private theorem fact1528 : ¬(CompactSpace (sp49)) :=
  propLogic18 _ _ fact710 («conditional_rule.closed-extension-compact» (X := (sp75)))
private theorem fact1529 : LocallyCompactSpace (sp49) :=
  propLogic16 _ _ fact711 («conditional_rule.closed-extension-locally-compact» (X := (sp75)))
private theorem fact1530 : ¬(PrespectralSpace (sp49)) :=
  propLogic18 _ _ fact712 («conditional_rule.closed-extension-compact-open-basis» (X := (sp75)))
private theorem fact1531 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic16 _ _ fact713 («conditional_rule.closed-extension-coherent» (X := (sp75)))
private theorem fact1532 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic18 _ _ fact714 («conditional_rule.closed-extension-noetherian» (X := (sp75)))
private theorem fact1533 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3097 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact1534 : ¬(Finite (sp49)) :=
  propLogic18 _ _ fact716 («conditional_rule.closed-extension-finite» (X := (sp75)))
private theorem fact1535 : ¬(Countable (sp49)) :=
  propLogic18 _ _ fact717 («conditional_rule.closed-extension-countable» (X := (sp75)))
private theorem fact1536 : FirstCountableTopology (sp49) :=
  propLogic16 _ _ fact718 («conditional_rule.closed-extension-first-countable» (X := (sp75)))
private theorem fact1537 : SecondCountableTopology (sp49) :=
  propLogic16 _ _ fact719 («conditional_rule.closed-extension-second-countable» (X := (sp75)))
private theorem fact1538 : BaireSpace (sp49) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp75)))
private theorem fact1539 : T0Space (sp49) :=
  propLogic16 _ _ fact721 («conditional_rule.closed-extension-t0» (X := (sp75)))
private theorem fact1540 : TopologyByExample.TDSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact888 Shared02.fact748 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1541 : ¬(T1Space (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1390 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1364 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1543 : ¬(T2Space (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1392 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1544 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1359 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1545 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1385 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1546 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1386 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1547 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic41 _ _ _ Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1548 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1549 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1550 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1551 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact1355 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1552 : ¬(CompactSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1553 : LocallyCompactSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact1354 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1554 : ¬(PrespectralSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1555 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact1798 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1556 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1557 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1398 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1558 : ¬(Finite (sp71)) :=
  propLogic44 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : ¬(Countable (sp71)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1560 : FirstCountableTopology (sp71) :=
  propLogic55 _ _ _ Shared03.fact879 Shared03.fact1555 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : SecondCountableTopology (sp71) :=
  propLogic55 _ _ _ Shared03.fact885 Shared03.fact1565 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1562 : BaireSpace (sp71) :=
  propLogic55 _ _ _ Shared03.fact859 Shared03.fact1342 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1563 : T0Space (sp71) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact1384 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1564 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic18 _ _ fact746 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1565 : Nonempty (sp58) := by
  have h3163 : Nonempty (ℝ × ℝ) := condition213
  let : Nonempty (ℝ × ℝ) := h3163
  have h3162 : Nonempty (sp58) := inferInstance
  exact h3162
private theorem fact1566 : ¬(T1Space (sp30)) :=
  have _h3164 : Nonempty (sp58) := condition1565
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1567 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3167 : Nonempty (sp58) := condition1565
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1568 : ¬(T2Space (sp30)) :=
  have _h3170 : Nonempty (sp58) := condition1565
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1569 : TopologyByExample.DSpace (sp30) :=
  propLogic16 _ _ fact750 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1570 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic18 _ _ fact751 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1571 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic18 _ _ fact752 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1572 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic15 _ _ fact753 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1573 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic46 _ _ _ fact754 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1574 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic18 _ _ fact755 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1575 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic18 _ _ fact756 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1576 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic16 _ _ fact757 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1577 : ¬(CompactSpace (sp30)) :=
  propLogic18 _ _ fact758 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1578 : LocallyCompactSpace (sp30) :=
  propLogic16 _ _ fact759 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1579 : ¬(PrespectralSpace (sp30)) :=
  propLogic18 _ _ fact760 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1580 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic16 _ _ fact761 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1581 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic18 _ _ fact762 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1582 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3199 : Nonempty (sp58) := condition1565
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1583 : ¬(Finite (sp30)) :=
  propLogic18 _ _ fact764 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1584 : ¬(Countable (sp30)) :=
  propLogic18 _ _ fact765 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1585 : FirstCountableTopology (sp30) :=
  propLogic16 _ _ fact766 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1586 : SecondCountableTopology (sp30) :=
  propLogic16 _ _ fact767 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1587 : BaireSpace (sp30) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1588 : T0Space (sp30) :=
  propLogic16 _ _ fact769 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1589 : TopologyByExample.TDSpace (sp62) :=
  propLogic16 _ _ fact794 («conditional_rule.closed-extension-t-d» (X := (sp81)))
private theorem fact1590 : ¬(T1Space (sp62)) :=
  have _h3216 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp81)))
private theorem fact1591 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3219 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp81)))
private theorem fact1592 : ¬(T2Space (sp62)) :=
  have _h3222 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp81)))
private theorem fact1593 : TopologyByExample.DSpace (sp62) :=
  propLogic16 _ _ fact798 («conditional_rule.closed-extension-d-space» (X := (sp81)))
private theorem fact1594 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic18 _ _ fact799 («conditional_rule.closed-extension-well-filtered» (X := (sp81)))
private theorem fact1595 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic18 _ _ fact800 («conditional_rule.closed-extension-sober» (X := (sp81)))
private theorem fact1596 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic15 _ _ fact801 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp81)))
private theorem fact1597 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic46 _ _ _ fact802 («conditional_rule.closed-extension-scott» (X := (sp81)))
private theorem fact1598 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic18 _ _ fact803 («conditional_rule.closed-extension-b-space» (X := (sp81)))
private theorem fact1599 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic18 _ _ fact804 («conditional_rule.closed-extension-c-space» (X := (sp81)))
private theorem fact1600 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic16 _ _ fact805 («conditional_rule.closed-extension-core-compact» (X := (sp81)))
private theorem fact1601 : ¬(CompactSpace (sp62)) :=
  propLogic18 _ _ fact806 («conditional_rule.closed-extension-compact» (X := (sp81)))
private theorem fact1602 : LocallyCompactSpace (sp62) :=
  propLogic16 _ _ fact807 («conditional_rule.closed-extension-locally-compact» (X := (sp81)))
private theorem fact1603 : ¬(PrespectralSpace (sp62)) :=
  propLogic18 _ _ fact808 («conditional_rule.closed-extension-compact-open-basis» (X := (sp81)))
private theorem fact1604 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic16 _ _ fact809 («conditional_rule.closed-extension-coherent» (X := (sp81)))
private theorem fact1605 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic18 _ _ fact810 («conditional_rule.closed-extension-noetherian» (X := (sp81)))
private theorem fact1606 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3251 : Nonempty (sp81) := condition844
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp81)))
private theorem fact1607 : ¬(Finite (sp62)) :=
  propLogic18 _ _ fact812 («conditional_rule.closed-extension-finite» (X := (sp81)))
private theorem fact1608 : ¬(Countable (sp62)) :=
  propLogic18 _ _ fact813 («conditional_rule.closed-extension-countable» (X := (sp81)))
private theorem fact1609 : FirstCountableTopology (sp62) :=
  propLogic16 _ _ fact814 («conditional_rule.closed-extension-first-countable» (X := (sp81)))
private theorem fact1610 : SecondCountableTopology (sp62) :=
  propLogic16 _ _ fact815 («conditional_rule.closed-extension-second-countable» (X := (sp81)))
private theorem fact1611 : BaireSpace (sp62) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp81)))
private theorem fact1612 : T0Space (sp62) :=
  propLogic16 _ _ fact817 («conditional_rule.closed-extension-t0» (X := (sp81)))
private theorem fact1613 : ¬(TopologyByExample.TDSpace (sp73)) :=
  propLogic44 _ _ _ Shared03.fact237 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1614 : ¬(T1Space (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1498 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1615 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic44 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1616 : ¬(T2Space (sp73)) :=
  propLogic44 _ _ _ Shared02.fact722 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1617 : TopologyByExample.DSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact874 Shared03.fact207 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1618 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact892 Shared03.fact797 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1619 : TopologyByExample.SoberSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact887 Shared03.fact796 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1620 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1501 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1621 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact884 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1622 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact853 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1623 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact862 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1624 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact869 Shared03.fact198 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1625 : ¬(CompactSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact866 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1626 : LocallyCompactSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact880 Shared03.fact197 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1627 : ¬(PrespectralSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact867 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1628 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact865 Shared03.fact766 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1629 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic41 _ _ _ Shared03.fact882 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1630 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic44 _ _ _ Shared02.fact724 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1631 : ¬(Finite (sp73)) :=
  propLogic44 _ _ _ Shared03.fact1519 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1632 : ¬(Countable (sp73)) :=
  propLogic41 _ _ _ Shared03.fact872 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1633 : FirstCountableTopology (sp73) :=
  propLogic55 _ _ _ Shared03.fact879 Shared03.fact217 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1634 : SecondCountableTopology (sp73) :=
  propLogic55 _ _ _ Shared03.fact885 Shared03.fact216 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1635 : BaireSpace (sp73) :=
  propLogic55 _ _ _ Shared03.fact859 Shared02.fact714 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1636 : T0Space (sp73) :=
  propLogic55 _ _ _ Shared03.fact890 Shared03.fact242 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1637 : TopologyByExample.TDSpace (sp78) :=
  propLogic2 _ _ Shared03.fact888 («conditional_rule.closed-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1638 : ¬(T1Space (sp78)) :=
  have _h3316 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1639 : ¬(TopologyByExample.KCSpace (sp78)) :=
  have _h3319 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1640 : ¬(T2Space (sp78)) :=
  have _h3322 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1641 : TopologyByExample.DSpace (sp78) :=
  propLogic2 _ _ Shared03.fact874 («conditional_rule.closed-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1642 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic2 _ _ Shared03.fact892 («conditional_rule.closed-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1643 : TopologyByExample.SoberSpace (sp78) :=
  propLogic2 _ _ Shared03.fact887 («conditional_rule.closed-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1644 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic12 _ _ Shared03.fact846 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℝ × ℝ)))
private theorem fact1645 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  propLogic130 _ _ _ Shared03.fact884 («conditional_rule.closed-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1646 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic10 _ _ Shared03.fact853 («conditional_rule.closed-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1647 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic10 _ _ Shared03.fact862 («conditional_rule.closed-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1648 : TopologyByExample.CoreCompactSpace (sp78) :=
  propLogic2 _ _ Shared03.fact869 («conditional_rule.closed-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1649 : ¬(CompactSpace (sp78)) :=
  propLogic10 _ _ Shared03.fact866 («conditional_rule.closed-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1650 : LocallyCompactSpace (sp78) :=
  propLogic2 _ _ Shared03.fact880 («conditional_rule.closed-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1651 : ¬(PrespectralSpace (sp78)) :=
  propLogic10 _ _ Shared03.fact867 («conditional_rule.closed-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1652 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic2 _ _ Shared03.fact865 («conditional_rule.closed-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1653 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic10 _ _ Shared03.fact882 («conditional_rule.closed-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1654 : ¬(ZeroDimensionalSpace (sp78)) :=
  have _h3351 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1655 : ¬(Finite (sp78)) :=
  propLogic10 _ _ Shared03.fact876 («conditional_rule.closed-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1656 : ¬(Countable (sp78)) :=
  propLogic10 _ _ Shared03.fact872 («conditional_rule.closed-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1657 : FirstCountableTopology (sp78) :=
  propLogic2 _ _ Shared03.fact879 («conditional_rule.closed-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1658 : SecondCountableTopology (sp78) :=
  propLogic2 _ _ Shared03.fact885 («conditional_rule.closed-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1659 : BaireSpace (sp78) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1660 : T0Space (sp78) :=
  propLogic2 _ _ Shared03.fact890 («conditional_rule.closed-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1661 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic10 _ _ fact818 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1662 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic10 _ _ fact823 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1663 : ¬(T1Space (sp24)) :=
  propLogic3 _ _ fact1662 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp24)))
private theorem fact1664 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic10 _ _ fact824 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1665 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic1 _ _ fact1664 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp24)))
private theorem fact1666 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp51)))
private theorem fact1667 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp51)) :=
  have _h3380 : Nonempty (sp75) := condition819
  propLogic39 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp75)))
private theorem fact1668 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic12 _ _ fact1667 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp51)))
private theorem fact1669 : ¬(T2Space (sp24)) :=
  propLogic31 _ _ _ fact1666 fact1668 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1670 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic10 _ _ fact825 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1671 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic12 _ _ fact826 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1672 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic130 _ _ _ fact827 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1673 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic10 _ _ fact828 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1674 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic10 _ _ fact829 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1675 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic2 _ _ fact830 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1676 : CompactSpace (sp24) :=
  propLogic2 _ _ fact831 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1677 : LocallyCompactSpace (sp24) :=
  propLogic2 _ _ fact832 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1678 : ¬(PrespectralSpace (sp24)) :=
  propLogic10 _ _ fact833 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1679 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic2 _ _ fact834 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic10 _ _ fact835 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1681 : ¬(TopologyByExample.CountableDimensionalSpace (sp75)) :=
  propLogic44 _ _ _ Shared02.fact1327 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1682 : ¬(TopologyByExample.CountableDimensionalSpace (sp51)) :=
  propLogic18 _ _ fact1681 («conditional_rule.open-extension-countable-dimensional» (X := (sp75)))
private theorem fact1683 : ¬(TopologyByExample.CountableDimensionalSpace (sp24)) :=
  propLogic10 _ _ fact1682 («conditional_rule.closed-extension-countable-dimensional» (X := (sp51)))
private theorem fact1684 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic3 _ _ fact1683 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp24)))
private theorem fact1685 : ¬(Finite (sp24)) :=
  propLogic10 _ _ fact837 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1686 : ¬(Countable (sp24)) :=
  propLogic10 _ _ fact838 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1687 : FirstCountableTopology (sp24) :=
  propLogic2 _ _ fact839 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1688 : SecondCountableTopology (sp24) :=
  propLogic2 _ _ fact840 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1689 : BaireSpace (sp24) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1690 : T0Space (sp24) :=
  propLogic2 _ _ fact842 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1691 : TopologyByExample.TDSpace (sp80) :=
  propLogic2 _ _ Shared03.fact888 («conditional_rule.open-extension-t-d» (X := (ℝ × ℝ)))
private theorem fact1692 : ¬(T1Space (sp80)) :=
  have _h3429 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (ℝ × ℝ)))
private theorem fact1693 : ¬(TopologyByExample.KCSpace (sp80)) :=
  have _h3432 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (ℝ × ℝ)))
private theorem fact1694 : ¬(T2Space (sp80)) :=
  have _h3435 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (ℝ × ℝ)))
private theorem fact1695 : TopologyByExample.DSpace (sp80) :=
  propLogic2 _ _ Shared03.fact874 («conditional_rule.open-extension-d-space» (X := (ℝ × ℝ)))
private theorem fact1696 : TopologyByExample.WellFilteredSpace (sp80) :=
  propLogic2 _ _ Shared03.fact892 («conditional_rule.open-extension-well-filtered» (X := (ℝ × ℝ)))
private theorem fact1697 : TopologyByExample.SoberSpace (sp80) :=
  propLogic2 _ _ Shared03.fact887 («conditional_rule.open-extension-sober» (X := (ℝ × ℝ)))
private theorem fact1698 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic10 _ _ Shared03.fact846 («conditional_rule.open-extension-alexandrov» (X := (ℝ × ℝ)))
private theorem fact1699 : ¬(TopologyByExample.ScottTopologySpace (sp80)) :=
  propLogic10 _ _ Shared03.fact884 («conditional_rule.open-extension-scott» (X := (ℝ × ℝ)))
private theorem fact1700 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic10 _ _ Shared03.fact853 («conditional_rule.open-extension-b-space» (X := (ℝ × ℝ)))
private theorem fact1701 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic10 _ _ Shared03.fact862 («conditional_rule.open-extension-c-space» (X := (ℝ × ℝ)))
private theorem fact1702 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic2 _ _ Shared03.fact869 («conditional_rule.open-extension-core-compact» (X := (ℝ × ℝ)))
private theorem fact1703 : CompactSpace (sp80) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (ℝ × ℝ)))
private theorem fact1704 : LocallyCompactSpace (sp80) :=
  propLogic2 _ _ Shared03.fact880 («conditional_rule.open-extension-locally-compact» (X := (ℝ × ℝ)))
private theorem fact1705 : ¬(PrespectralSpace (sp80)) :=
  propLogic10 _ _ Shared03.fact867 («conditional_rule.open-extension-compact-open-basis» (X := (ℝ × ℝ)))
private theorem fact1706 : TopologyByExample.CoherentSpace (sp80) :=
  propLogic2 _ _ Shared03.fact865 («conditional_rule.open-extension-coherent» (X := (ℝ × ℝ)))
private theorem fact1707 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic10 _ _ Shared03.fact882 («conditional_rule.open-extension-noetherian» (X := (ℝ × ℝ)))
private theorem fact1708 : ¬(ZeroDimensionalSpace (sp80)) :=
  have _h3464 : Nonempty (ℝ × ℝ) := condition213
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × ℝ)))
private theorem fact1709 : ¬(Finite (sp80)) :=
  propLogic10 _ _ Shared03.fact876 («conditional_rule.open-extension-finite» (X := (ℝ × ℝ)))
private theorem fact1710 : ¬(Countable (sp80)) :=
  propLogic10 _ _ Shared03.fact872 («conditional_rule.open-extension-countable» (X := (ℝ × ℝ)))
private theorem fact1711 : FirstCountableTopology (sp80) :=
  propLogic2 _ _ Shared03.fact879 («conditional_rule.open-extension-first-countable» (X := (ℝ × ℝ)))
private theorem fact1712 : SecondCountableTopology (sp80) :=
  propLogic2 _ _ Shared03.fact885 («conditional_rule.open-extension-second-countable» (X := (ℝ × ℝ)))
private theorem fact1713 : BaireSpace (sp80) :=
  propLogic2 _ _ Shared03.fact859 («conditional_rule.open-extension-baire» (X := (ℝ × ℝ)))
private theorem fact1714 : T0Space (sp80) :=
  propLogic2 _ _ Shared03.fact890 («conditional_rule.open-extension-t0» (X := (ℝ × ℝ)))
private theorem fact1715 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1475 («conditional_rule.sum-t-d» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1716 : ¬(T1Space (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1477 («conditional_rule.sum-t1» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1717 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1470 («conditional_rule.sum-kc-space» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1718 : ¬(T2Space (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1478 («conditional_rule.sum-t2» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1719 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact1801 («conditional_rule.sum-d-space» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1720 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact1820 («conditional_rule.sum-well-filtered» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1721 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic53 _ _ _ Shared03.fact1814 («conditional_rule.sum-sober» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1722 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1453 («conditional_rule.sum-alexandrov» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1723 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic87 _ _ _ fact876 Shared03.fact1810 («conditional_rule.sum-scott» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1724 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact1962 («conditional_rule.sum-b-space» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1725 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic53 _ _ _ Shared02.fact1964 («conditional_rule.sum-c-space» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1726 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic87 _ _ _ Shared00.fact1465 Shared02.fact1968 («conditional_rule.sum-core-compact» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1727 : ¬(CompactSpace (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1460 («conditional_rule.sum-compact» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1728 : LocallyCompactSpace (sp5) :=
  propLogic87 _ _ _ Shared00.fact1471 Shared02.fact1974 («conditional_rule.sum-locally-compact» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1729 : PrespectralSpace (sp5) :=
  propLogic87 _ _ _ Shared00.fact1462 Shared02.fact1967 («conditional_rule.sum-compact-open-basis» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1730 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic87 _ _ _ Shared00.fact1459 Shared03.fact1799 («conditional_rule.sum-coherent» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1731 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1472 («conditional_rule.sum-noetherian» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1732 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1479 («conditional_rule.sum-zero-dimensional» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1733 : ¬(Finite (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1467 («conditional_rule.sum-finite» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1734 : ¬(Countable (sp5)) :=
  propLogic50 _ _ _ Shared00.fact1466 («conditional_rule.sum-countable» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1735 : FirstCountableTopology (sp5) :=
  propLogic87 _ _ _ Shared00.fact1469 Shared03.fact1806 («conditional_rule.sum-first-countable» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1736 : SecondCountableTopology (sp5) :=
  propLogic87 _ _ _ Shared00.fact1473 Shared02.fact1976 («conditional_rule.sum-second-countable» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1737 : BaireSpace (sp53) :=
  propLogic87 _ _ _ Shared03.fact561 Shared03.fact903 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1738 : BaireSpace (sp5) :=
  propLogic87 _ _ _ fact1737 Shared03.fact1792 («conditional_rule.sum-baire» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1739 : T0Space (sp5) :=
  propLogic87 _ _ _ Shared00.fact1476 Shared03.fact1818 («conditional_rule.sum-t0» (X := (sp53)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1740 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1741 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic44 _ _ _ fact1740 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1742 : ¬(T1Space (sp19)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1743 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1744 : ¬(T2Space (sp19)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1745 : TopologyByExample.DSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact900 Shared02.fact2021 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1746 : TopologyByExample.DSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact573 fact1745 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1747 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic87 _ _ _ fact652 Shared02.fact1156 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1748 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact593 fact1747 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1749 : TopologyByExample.SoberSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact901 Shared02.fact1155 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1750 : TopologyByExample.SoberSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact587 fact1749 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1751 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic50 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1752 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic44 _ _ _ fact1751 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1753 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact919 Shared03.fact1427 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1754 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact584 fact1753 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1755 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic53 _ _ _ Shared03.fact1405 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1756 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic44 _ _ _ fact1755 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1757 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic53 _ _ _ Shared03.fact1404 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1758 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic44 _ _ _ fact1757 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1759 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact909 Shared03.fact1414 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1760 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact571 fact1759 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1761 : ¬(CompactSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1762 : LocallyCompactSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact908 Shared03.fact1413 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1763 : LocallyCompactSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact570 fact1762 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1764 : PrespectralSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact906 Shared03.fact1412 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1765 : PrespectralSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact568 fact1764 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1766 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact904 Shared03.fact1455 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1767 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact564 fact1766 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1768 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1769 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1770 : ¬(Finite (sp19)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1771 : ¬(Countable (sp44)) :=
  propLogic50 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1772 : ¬(Countable (sp19)) :=
  propLogic44 _ _ _ fact1771 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1773 : FirstCountableTopology (sp44) :=
  propLogic87 _ _ _ Shared03.fact911 Shared03.fact1420 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1774 : FirstCountableTopology (sp19) :=
  propLogic55 _ _ _ Shared03.fact575 fact1773 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1775 : SecondCountableTopology (sp44) :=
  propLogic87 _ _ _ Shared03.fact895 Shared03.fact1419 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1776 : SecondCountableTopology (sp19) :=
  propLogic55 _ _ _ Shared03.fact585 fact1775 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1777 : BaireSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact903 Shared03.fact1407 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1778 : BaireSpace (sp19) :=
  propLogic55 _ _ _ Shared03.fact561 fact1777 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1779 : T0Space (sp44) :=
  propLogic87 _ _ _ Shared03.fact894 Shared03.fact1400 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1780 : T0Space (sp19) :=
  propLogic55 _ _ _ Shared03.fact586 fact1779 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp44)))
private theorem fact1781 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1782 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic44 _ _ _ fact1781 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1783 : ¬(T1Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1784 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact579 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1785 : ¬(T2Space (sp22)) :=
  propLogic41 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1786 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1359 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1787 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic44 _ _ _ fact1786 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1788 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1385 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1789 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic44 _ _ _ fact1788 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1790 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1386 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1791 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic44 _ _ _ fact1790 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1792 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic41 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1793 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic44 _ _ _ fact1792 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1794 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact919 Shared03.fact1379 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1795 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact584 fact1794 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1796 : TopologyByExample.BSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact898 Shared02.fact726 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1797 : TopologyByExample.BSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact559 fact1796 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1798 : TopologyByExample.CSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact899 Shared02.fact728 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1799 : TopologyByExample.CSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact563 fact1798 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1800 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact909 Shared03.fact1355 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1801 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact571 fact1800 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1802 : ¬(CompactSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1803 : LocallyCompactSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact908 Shared03.fact1354 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1804 : LocallyCompactSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact570 fact1803 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1805 : PrespectralSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact906 Shared03.fact1545 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1806 : PrespectralSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact568 fact1805 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1807 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact904 Shared03.fact1798 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1808 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact564 fact1807 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1809 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact580 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1810 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic41 _ _ _ Shared03.fact578 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1811 : ¬(Finite (sp22)) :=
  propLogic41 _ _ _ Shared03.fact574 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1812 : ¬(Countable (sp48)) :=
  propLogic41 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1813 : ¬(Countable (sp22)) :=
  propLogic44 _ _ _ fact1812 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1814 : FirstCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared03.fact911 Shared03.fact1555 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1815 : FirstCountableTopology (sp22) :=
  propLogic55 _ _ _ Shared03.fact575 fact1814 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1816 : SecondCountableTopology (sp48) :=
  propLogic55 _ _ _ Shared03.fact895 Shared03.fact1565 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1817 : SecondCountableTopology (sp22) :=
  propLogic55 _ _ _ Shared03.fact585 fact1816 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1818 : BaireSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact903 Shared03.fact1342 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1819 : BaireSpace (sp22) :=
  propLogic55 _ _ _ Shared03.fact561 fact1818 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1820 : T0Space (sp48) :=
  propLogic55 _ _ _ Shared03.fact894 Shared03.fact1384 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1821 : T0Space (sp22) :=
  propLogic55 _ _ _ Shared03.fact586 fact1820 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1822 : TopologyByExample.DSpace (sp53) :=
  propLogic87 _ _ _ Shared03.fact573 Shared03.fact900 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1823 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic87 _ _ _ Shared03.fact593 fact652 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1824 : TopologyByExample.SoberSpace (sp53) :=
  propLogic87 _ _ _ Shared03.fact587 Shared03.fact901 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1825 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic18 _ _ fact934 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1826 : Nonempty (sp34) := by
  have h3702 : Nonempty TopologyByExample.PowerNatScottSpace := condition472
  let : Nonempty TopologyByExample.PowerNatScottSpace := h3702
  have h3701 : Nonempty (sp34) := inferInstance
  exact h3701
private theorem fact1827 : ¬(T1Space (sp13)) :=
  have _h3703 : Nonempty (sp34) := condition1826
  propLogic39 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1828 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3706 : Nonempty (sp34) := condition1826
  propLogic39 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1829 : ¬(T2Space (sp13)) :=
  have _h3709 : Nonempty (sp34) := condition1826
  propLogic39 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1830 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic18 _ _ fact938 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1831 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ fact939 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1832 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ fact940 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1833 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic15 _ _ fact941 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1834 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic46 _ _ _ fact942 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1835 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ fact943 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1836 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ fact944 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1837 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic16 _ _ fact945 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1838 : CompactSpace (sp13) :=
  propLogic16 _ _ fact946 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1839 : LocallyCompactSpace (sp13) :=
  propLogic16 _ _ fact947 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1840 : PrespectralSpace (sp13) :=
  propLogic16 _ _ fact948 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1841 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic16 _ _ fact949 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1842 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ fact950 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1843 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3738 : Nonempty (sp34) := condition1826
  propLogic39 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1844 : ¬(Finite (sp13)) :=
  propLogic18 _ _ fact952 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1845 : ¬(Countable (sp13)) :=
  propLogic18 _ _ fact953 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1846 : FirstCountableTopology (sp13) :=
  propLogic16 _ _ fact954 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1847 : SecondCountableTopology (sp13) :=
  propLogic16 _ _ fact955 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1848 : BaireSpace (sp13) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1849 : T0Space (sp13) :=
  propLogic16 _ _ fact957 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1850 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1851 : ¬(T1Space (sp16)) :=
  propLogic41 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1852 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1853 : ¬(T2Space (sp16)) :=
  propLogic41 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1854 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic44 _ _ _ Shared03.fact1801 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1855 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic44 _ _ _ Shared03.fact1820 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1856 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic44 _ _ _ Shared03.fact1814 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1857 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic41 _ _ _ Shared03.fact897 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1858 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact919 Shared03.fact1810 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1859 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic44 _ _ _ Shared02.fact1962 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1860 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic44 _ _ _ Shared02.fact1964 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1861 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact909 Shared02.fact1968 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1862 : CompactSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact905 Shared02.fact1966 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1863 : LocallyCompactSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact908 Shared02.fact1974 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1864 : PrespectralSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact906 Shared02.fact1967 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1865 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact904 Shared03.fact1799 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1866 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1867 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic41 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1868 : ¬(Finite (sp16)) :=
  propLogic41 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1869 : ¬(Countable (sp16)) :=
  propLogic41 _ _ _ Shared03.fact896 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1870 : FirstCountableTopology (sp16) :=
  propLogic55 _ _ _ Shared03.fact911 Shared03.fact1806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1871 : SecondCountableTopology (sp16) :=
  propLogic55 _ _ _ Shared03.fact895 Shared02.fact1976 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1872 : BaireSpace (sp16) :=
  propLogic55 _ _ _ Shared03.fact903 Shared03.fact1792 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1873 : T0Space (sp16) :=
  propLogic55 _ _ _ Shared03.fact894 Shared03.fact1818 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1874 : ¬(T1Space (sp44)) :=
  propLogic50 _ _ _ Shared03.fact913 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1875 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact915 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1876 : ¬(T2Space (sp44)) :=
  propLogic50 _ _ _ Shared03.fact920 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1877 : CompactSpace (sp44) :=
  propLogic87 _ _ _ Shared03.fact905 Shared02.fact1161 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1878 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1879 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic50 _ _ _ Shared03.fact921 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1880 : ¬(Finite (sp44)) :=
  propLogic50 _ _ _ Shared03.fact910 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1881 : ¬(T1Space (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1390 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1882 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1364 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1883 : ¬(T2Space (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1392 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1884 : CompactSpace (sp48) :=
  propLogic55 _ _ _ Shared03.fact905 Shared02.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1885 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic41 _ _ _ Shared03.fact917 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1886 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1887 : ¬(Finite (sp48)) :=
  propLogic44 _ _ _ Shared03.fact1363 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1888 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact21 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.BranchingChains.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1889 : Nonempty TopologyByExample.BranchingChains.Point := by
  have h3831 : Nonempty TopologyByExample.BranchingChains.Point := inferInstance
  exact h3831
private theorem fact1890 : ¬(T1Space (sp59)) :=
  have _h3832 : Nonempty TopologyByExample.BranchingChains.Point := condition1889
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1891 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3835 : Nonempty TopologyByExample.BranchingChains.Point := condition1889
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1892 : ¬(T2Space (sp59)) :=
  have _h3838 : Nonempty TopologyByExample.BranchingChains.Point := condition1889
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1893 : TopologyByExample.DSpace (sp59) :=
  propLogic16 _ _ Shared03.fact16 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1894 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic16 _ _ Shared03.fact15 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1895 : TopologyByExample.SoberSpace (sp59) :=
  propLogic16 _ _ Shared03.fact13 («conditional_rule.open-extension-sober» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1896 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic18 _ _ Shared03.fact2 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1897 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic16 _ _ Shared03.fact19 («conditional_rule.open-extension-scott» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1898 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact6 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1899 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact5 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1900 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact11 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1901 : CompactSpace (sp59) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1902 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact4 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1903 : ¬(PrespectralSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact10 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1904 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic16 _ _ Shared03.fact8 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1905 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact18 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1906 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3867 : Nonempty TopologyByExample.BranchingChains.Point := condition1889
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1907 : ¬(Finite (sp59)) :=
  propLogic18 _ _ Shared03.fact17 («conditional_rule.open-extension-finite» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1908 : Countable (sp59) :=
  propLogic16 _ _ Shared03.fact12 («conditional_rule.open-extension-countable» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1909 : ¬(FirstCountableTopology (sp59)) :=
  propLogic18 _ _ Shared03.fact1 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1910 : ¬(SecondCountableTopology (sp59)) :=
  propLogic18 _ _ Shared03.fact20 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1911 : ¬(BaireSpace (sp59)) :=
  propLogic18 _ _ Shared03.fact7 («conditional_rule.open-extension-baire» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1912 : T0Space (sp59) :=
  propLogic16 _ _ Shared03.fact14 («conditional_rule.open-extension-t0» (X := (TopologyByExample.BranchingChains.Point)))
private theorem fact1913 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact731 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1914 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := by
  have h3884 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := inferInstance
  exact h3884
private theorem fact1915 : ¬(T1Space (sp37)) :=
  have _h3885 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := condition1914
  propLogic39 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1916 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3888 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := condition1914
  propLogic39 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1917 : ¬(T2Space (sp37)) :=
  have _h3891 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := condition1914
  propLogic39 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1918 : TopologyByExample.DSpace (sp37) :=
  propLogic2 _ _ Shared01.fact725 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1919 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic2 _ _ Shared01.fact724 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1920 : TopologyByExample.SoberSpace (sp37) :=
  propLogic2 _ _ Shared01.fact722 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1921 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic10 _ _ Shared01.fact713 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1922 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic2 _ _ Shared01.fact727 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1923 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact715 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1924 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact714 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1925 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact720 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1926 : CompactSpace (sp37) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1927 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact712 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1928 : ¬(PrespectralSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact719 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1929 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic2 _ _ Shared01.fact717 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1930 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic10 _ _ Shared01.fact729 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1931 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3920 : Nonempty TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := condition1914
  propLogic39 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1932 : ¬(Finite (sp37)) :=
  propLogic10 _ _ Shared01.fact726 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1933 : Countable (sp37) :=
  propLogic2 _ _ Shared01.fact721 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1934 : ¬(FirstCountableTopology (sp37)) :=
  propLogic10 _ _ Shared01.fact728 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1935 : ¬(SecondCountableTopology (sp37)) :=
  propLogic10 _ _ Shared01.fact730 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1936 : BaireSpace (sp37) :=
  propLogic2 _ _ Shared01.fact716 («conditional_rule.open-extension-baire» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1937 : T0Space (sp37) :=
  propLogic2 _ _ Shared01.fact723 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
private theorem fact1938 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact533 («conditional_rule.sum-t-d» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1939 : ¬(T1Space (sp17)) :=
  propLogic50 _ _ _ Shared01.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1940 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact528 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1941 : ¬(T2Space (sp17)) :=
  propLogic50 _ _ _ Shared01.fact534 («conditional_rule.sum-t2» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1942 : TopologyByExample.DSpace (sp17) :=
  propLogic87 _ _ _ Shared01.fact520 fact1893 («conditional_rule.sum-d-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1943 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic87 _ _ _ Shared01.fact506 fact1894 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1944 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact507 («conditional_rule.sum-sober» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1945 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic50 _ _ _ Shared01.fact509 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1946 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic87 _ _ _ Shared01.fact531 fact1897 («conditional_rule.sum-scott» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1947 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1948 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1949 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact518 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1950 : CompactSpace (sp17) :=
  propLogic87 _ _ _ Shared01.fact515 fact1901 («conditional_rule.sum-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1951 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact510 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1952 : ¬(PrespectralSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact516 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1953 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic87 _ _ _ Shared01.fact514 fact1904 («conditional_rule.sum-coherent» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1954 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact530 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1955 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic50 _ _ _ Shared01.fact535 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1956 : ¬(Finite (sp17)) :=
  propLogic50 _ _ _ Shared01.fact521 («conditional_rule.sum-finite» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1957 : Countable (sp17) :=
  propLogic87 _ _ _ Shared01.fact519 fact1908 («conditional_rule.sum-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1958 : ¬(FirstCountableTopology (sp17)) :=
  propLogic50 _ _ _ Shared01.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1959 : ¬(SecondCountableTopology (sp17)) :=
  propLogic50 _ _ _ Shared01.fact532 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1960 : ¬(BaireSpace (sp17)) :=
  propLogic53 _ _ _ fact1911 («conditional_rule.sum-baire» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1961 : T0Space (sp17) :=
  propLogic87 _ _ _ Shared01.fact505 fact1912 («conditional_rule.sum-t0» (X := (TopologyByExample.CountableScottLattice.Space)) (Y := (sp59)))
private theorem fact1962 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic50 _ _ _ fact1888 («conditional_rule.sum-t-d» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1963 : ¬(T1Space (sp29)) :=
  propLogic50 _ _ _ fact1890 («conditional_rule.sum-t1» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1964 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic50 _ _ _ fact1891 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1965 : ¬(T2Space (sp29)) :=
  propLogic50 _ _ _ fact1892 («conditional_rule.sum-t2» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1966 : TopologyByExample.DSpace (sp29) :=
  propLogic87 _ _ _ fact1893 Shared03.fact821 («conditional_rule.sum-d-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1967 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic87 _ _ _ fact1894 Shared03.fact1169 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1968 : TopologyByExample.SoberSpace (sp29) :=
  propLogic87 _ _ _ fact1895 Shared03.fact1158 («conditional_rule.sum-sober» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1969 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic50 _ _ _ fact1896 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1970 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic87 _ _ _ fact1897 Shared03.fact822 («conditional_rule.sum-scott» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1971 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic50 _ _ _ fact1898 («conditional_rule.sum-b-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1972 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic50 _ _ _ fact1899 («conditional_rule.sum-c-space» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1973 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic50 _ _ _ fact1900 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1974 : CompactSpace (sp29) :=
  propLogic87 _ _ _ fact1901 Shared03.fact265 («conditional_rule.sum-compact» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1975 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic50 _ _ _ fact1902 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1976 : ¬(PrespectralSpace (sp29)) :=
  propLogic50 _ _ _ fact1903 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1977 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic53 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1978 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic50 _ _ _ fact1905 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1979 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic50 _ _ _ fact1906 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1980 : ¬(Finite (sp29)) :=
  propLogic50 _ _ _ fact1907 («conditional_rule.sum-finite» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1981 : Countable (sp29) :=
  propLogic87 _ _ _ fact1908 Shared03.fact277 («conditional_rule.sum-countable» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1982 : ¬(FirstCountableTopology (sp29)) :=
  propLogic50 _ _ _ fact1909 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1983 : ¬(SecondCountableTopology (sp29)) :=
  propLogic50 _ _ _ fact1910 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1984 : ¬(BaireSpace (sp29)) :=
  propLogic50 _ _ _ fact1911 («conditional_rule.sum-baire» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1985 : T0Space (sp29) :=
  propLogic87 _ _ _ fact1912 Shared03.fact310 («conditional_rule.sum-t0» (X := (sp59)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1986 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic50 _ _ _ fact1913 («conditional_rule.sum-t-d» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1987 : ¬(T1Space (sp14)) :=
  propLogic50 _ _ _ fact1915 («conditional_rule.sum-t1» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1988 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic50 _ _ _ fact1916 («conditional_rule.sum-kc-space» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1989 : ¬(T2Space (sp14)) :=
  propLogic50 _ _ _ fact1917 («conditional_rule.sum-t2» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1990 : TopologyByExample.DSpace (sp14) :=
  propLogic87 _ _ _ fact1918 Shared03.fact821 («conditional_rule.sum-d-space» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1991 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic87 _ _ _ fact1919 Shared03.fact1169 («conditional_rule.sum-well-filtered» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1992 : TopologyByExample.SoberSpace (sp14) :=
  propLogic87 _ _ _ fact1920 Shared03.fact1158 («conditional_rule.sum-sober» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1993 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic50 _ _ _ fact1921 («conditional_rule.sum-alexandrov» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1994 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic87 _ _ _ fact1922 Shared03.fact822 («conditional_rule.sum-scott» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1995 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic50 _ _ _ fact1923 («conditional_rule.sum-b-space» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1996 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic50 _ _ _ fact1924 («conditional_rule.sum-c-space» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1997 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic50 _ _ _ fact1925 («conditional_rule.sum-core-compact» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1998 : CompactSpace (sp14) :=
  propLogic87 _ _ _ fact1926 Shared03.fact265 («conditional_rule.sum-compact» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1999 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic50 _ _ _ fact1927 («conditional_rule.sum-locally-compact» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2000 : ¬(PrespectralSpace (sp14)) :=
  propLogic50 _ _ _ fact1928 («conditional_rule.sum-compact-open-basis» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2001 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic53 _ _ _ Shared03.fact262 («conditional_rule.sum-coherent» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2002 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic50 _ _ _ fact1930 («conditional_rule.sum-noetherian» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2003 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic50 _ _ _ fact1931 («conditional_rule.sum-zero-dimensional» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2004 : ¬(Finite (sp14)) :=
  propLogic50 _ _ _ fact1932 («conditional_rule.sum-finite» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2005 : Countable (sp14) :=
  propLogic87 _ _ _ fact1933 Shared03.fact277 («conditional_rule.sum-countable» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2006 : ¬(FirstCountableTopology (sp14)) :=
  propLogic50 _ _ _ fact1934 («conditional_rule.sum-first-countable» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2007 : ¬(SecondCountableTopology (sp14)) :=
  propLogic50 _ _ _ fact1935 («conditional_rule.sum-second-countable» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2008 : BaireSpace (sp14) :=
  propLogic87 _ _ _ fact1936 Shared03.fact1146 («conditional_rule.sum-baire» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact2009 : T0Space (sp14) :=
  propLogic87 _ _ _ fact1937 Shared03.fact310 («conditional_rule.sum-t0» (X := (sp37)) (Y := (TopologyByExample.PosetTwoZeros)))
-- 10000000000010000000000: sum(opc-rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness15 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises15 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (4097 : Nat).testBit i.val) :=
  Core.mk_realises 4097 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow15 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4097 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact23, realises15⟩
-- 00001110000010000000000: sum(spec-reals, product(opc-rationals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208 : Nat).testBit i.val) :=
  Core.mk_realises 4208 (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_true fact29) (dec_true fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_true fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact47, realises21⟩
-- 10001000000101000000000: sum(plane, product(poset-two-zeros, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness30 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared01.fact1701, Shared01.fact1711, fact48, fact49, Shared01.fact1696, fact50, fact51, fact52, fact53, fact54, fact55, Shared01.fact1689, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises30 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10257 : Nat).testBit i.val) :=
  Core.mk_realises 10257 (dec_true Shared01.fact1701) (dec_false Shared01.fact1711) (dec_false fact48) (dec_false fact49) (dec_true Shared01.fact1696) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_true Shared01.fact1689) (dec_false fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow30 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10257 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared01.fact1705, realises30⟩
-- 11101110000000010000000: sum(plane, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness71 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (OnePoint ℚ)))) := ⟨fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises71 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint ℚ)) = (fun i ↦ (32887 : Nat).testBit i.val) :=
  Core.mk_realises 32887 (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow71 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32887 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint ℚ)), inferInstance, fact90, realises71⟩
-- 00001110000010010000000: sum(spec-reals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness83 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)))) := ⟨fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises83 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)) = (fun i ↦ (36976 : Nat).testBit i.val) :=
  Core.mk_realises 36976 (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_false fact105) (dec_true fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow83 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (OnePoint ℚ)), inferInstance, fact114, realises83⟩
-- 00000000000101010000000: sum(plane, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43008 : Nat).testBit i.val) :=
  Core.mk_realises 43008 (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_true fact126) (dec_false fact127) (dec_true fact128) (dec_false fact129) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43008 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact138, realises90⟩
-- 00001000000101010000000: sum(plane, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (43024 : Nat).testBit i.val) :=
  Core.mk_realises 43024 (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_true fact150) (dec_false fact151) (dec_true fact152) (dec_false fact153) (dec_true fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43024 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact162, realises92⟩
-- 10001000000101010000000: sum(plane, open-extension(almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness93 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises93 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (43025 : Nat).testBit i.val) :=
  Core.mk_realises 43025 (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_true fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow93 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43025 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact186, realises93⟩
-- 11001000000101010000000: sum(plane, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (43027 : Nat).testBit i.val) :=
  Core.mk_realises 43027 (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_true fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43027 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact210, realises94⟩
-- 10001000000111010000000: open-extension(sum(plane, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness101 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact211, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises101 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (47121 : Nat).testBit i.val) :=
  Core.mk_realises 47121 (dec_true fact211) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow101 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact237, realises101⟩
-- 10000000000010000001000: sum(opc-rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness145 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises145 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (528385 : Nat).testBit i.val) :=
  Core.mk_realises 528385 (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow145 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528385 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact261, realises145⟩
-- 10001000000010000001000: sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness147 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises147 : Core.studyRow ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528401 : Nat).testBit i.val) :=
  Core.mk_realises 528401 (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow147 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528401 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact285, realises147⟩
-- 11001000000010000001000: sum(opc-rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness148 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises148 : Core.studyRow ((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (528403 : Nat).testBit i.val) :=
  Core.mk_realises 528403 (dec_true fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528403 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact309, realises148⟩
-- 00001110000010000001000: sum(nat-top-scott, product(opc-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness151 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises151 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (528496 : Nat).testBit i.val) :=
  Core.mk_realises 528496 (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact333, realises151⟩
-- 11001110000010000001000: sum(opc-rationals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness153 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared01.fact1669, Shared01.fact1672, Shared01.fact1660, Shared01.fact1674, Shared01.fact1655, Shared01.fact1678, fact334, Shared01.fact1635, Shared01.fact1666, Shared01.fact1639, Shared01.fact1642, Shared01.fact1649, Shared01.fact1645, Shared01.fact1661, Shared01.fact1647, Shared01.fact1643, Shared01.fact1663, Shared01.fact1681, Shared01.fact1657, Shared01.fact1651, Shared01.fact1658, Shared01.fact1668, Shared01.fact1641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises153 : Core.studyRow ((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (528499 : Nat).testBit i.val) :=
  Core.mk_realises 528499 (dec_true Shared01.fact1669) (dec_true Shared01.fact1672) (dec_false Shared01.fact1660) (dec_false Shared01.fact1674) (dec_true Shared01.fact1655) (dec_true Shared01.fact1678) (dec_true fact334) (dec_false Shared01.fact1635) (dec_false Shared01.fact1666) (dec_false Shared01.fact1639) (dec_false Shared01.fact1642) (dec_false Shared01.fact1649) (dec_true Shared01.fact1645) (dec_false Shared01.fact1661) (dec_false Shared01.fact1647) (dec_false Shared01.fact1643) (dec_false Shared01.fact1663) (dec_false Shared01.fact1681) (dec_false Shared01.fact1657) (dec_true Shared01.fact1651) (dec_false Shared01.fact1658) (dec_false Shared01.fact1668) (dec_false Shared01.fact1641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528499 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared01.fact1671, realises153⟩
-- 11101110000000010001000: sum(rationals, opc-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (TopologyByExample.TDSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (T1Space ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.KCSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(T2Space ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(Finite ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (Countable ((ℚ) ⊕ (OnePoint ℚ))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (OnePoint ℚ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (OnePoint ℚ)))) := ⟨fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((ℚ) ⊕ (OnePoint ℚ)) = (fun i ↦ (557175 : Nat).testBit i.val) :=
  Core.mk_realises 557175 (dec_true fact335) (dec_true fact336) (dec_true fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557175 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (OnePoint ℚ)), inferInstance, fact358, realises178⟩
-- 11001110000010010001000: sum(opc-rationals, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness191 : (TopologyByExample.TDSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(BaireSpace ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)))) := ⟨fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises191 : Core.studyRow ((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (561267 : Nat).testBit i.val) :=
  Core.mk_realises 561267 (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow191 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561267 : Nat).testBit i.val) :=
  ⟨((OnePoint ℚ) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact382, realises191⟩
-- 10000000000101010000100: sum(plane, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness280 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises280 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  Core.mk_realises 1091585 (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow280 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091585 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact406, realises280⟩
-- 00000000011111110000100: sum(power-nat-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness311 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises311 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  Core.mk_realises 1113600 (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_true fact420) (dec_true fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow311 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1113600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact430, realises311⟩
-- 10001000000101000000110: sum(plane, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness342 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨Shared00.fact1781, Shared00.fact1787, fact431, fact432, Shared00.fact1769, fact433, fact434, fact435, fact436, fact437, fact438, Shared00.fact1755, fact439, fact440, fact441, fact442, fact443, fact444, fact445, Shared00.fact1762, Shared00.fact1774, Shared00.fact1777, fact446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises342 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  Core.mk_realises 3155985 (dec_true Shared00.fact1781) (dec_false Shared00.fact1787) (dec_false fact431) (dec_false fact432) (dec_true Shared00.fact1769) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true Shared00.fact1755) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false Shared00.fact1762) (dec_true Shared00.fact1774) (dec_true Shared00.fact1777) (dec_false fact446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow342 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155985 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared00.fact1785, realises342⟩
-- 11001000000101000000110: sum(plane, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness343 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises343 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  Core.mk_realises 3155987 (dec_true fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_true fact468) (dec_false fact469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow343 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155987 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact470, realises343⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact484, fact487, fact489, fact491, fact494, fact495, fact498, fact501, fact504, fact505, fact506, fact507, fact510, fact513, fact516, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact484) (dec_true fact487) (dec_false fact489) (dec_false fact491) (dec_true fact494) (dec_false fact495) (dec_true fact498) (dec_true fact501) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact510) (dec_true fact513) (dec_true fact516) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact520, realises360⟩
-- 00000000011101100000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness361 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises361 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  Core.mk_realises 3173888 (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact531) (dec_true fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_true fact541) (dec_true fact542) (dec_false fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow361 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3173888 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact544, realises361⟩
-- 00000000111101100000110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness362 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact546, fact547, fact548, fact549, fact551, fact553, fact555, fact557, fact559, fact562, fact565, fact567, fact568, fact570, fact572, fact574, fact575, fact576, fact577, fact579, fact581, fact583, fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises362 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  Core.mk_realises 3174144 (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_false fact555) (dec_false fact557) (dec_true fact559) (dec_true fact562) (dec_true fact565) (dec_true fact567) (dec_false fact568) (dec_true fact570) (dec_true fact572) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact579) (dec_true fact581) (dec_true fact583) (dec_false fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow362 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact587, realises362⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact602, fact603, fact604, fact605, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_true fact599) (dec_true fact602) (dec_true fact603) (dec_true fact604) (dec_false fact605) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_true fact613) (dec_false fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact615, realises368⟩
-- 00000000011111100000110: sum(power-nat-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness369 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises369 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  Core.mk_realises 3177984 (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_true fact625) (dec_true fact626) (dec_true fact627) (dec_true fact628) (dec_true fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_true fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow369 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3177984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact639, realises369⟩
-- 00000000111111100000110: sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness370 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact545, fact640, fact641, fact642, fact550, fact552, fact554, fact556, fact558, fact561, fact564, fact566, fact643, fact569, fact571, fact573, fact644, fact645, fact646, fact578, fact580, fact582, fact584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises370 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  Core.mk_realises 3178240 (dec_false fact545) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact550) (dec_false fact552) (dec_false fact554) (dec_false fact556) (dec_true fact558) (dec_true fact561) (dec_true fact564) (dec_true fact566) (dec_true fact643) (dec_true fact569) (dec_true fact571) (dec_false fact573) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact578) (dec_true fact580) (dec_true fact582) (dec_false fact584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact586, realises370⟩
-- 00001110000000010000110: sum(rationals, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness376 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) := ⟨fact647, fact648, fact649, fact650, fact651, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises376 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  Core.mk_realises 3178608 (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_true fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow376 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, fact671, realises376⟩
-- 00001110000010010000110: open-extension(sum(rationals, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness384 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) := ⟨fact672, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises384 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  Core.mk_realises 3182704 (dec_false fact672) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow384 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))), inferInstance, fact697, realises384⟩
-- 00000000000101010000110: sum(plane, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness387 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises387 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  Core.mk_realises 3188736 (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_false fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow387 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188736 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact721, realises387⟩
-- 10000000000101010000110: sum(plane, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness388 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises388 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  Core.mk_realises 3188737 (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_true fact742) (dec_true fact743) (dec_false fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow388 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188737 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact745, realises388⟩
-- 00001000000101010000110: sum(plane, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness389 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises389 : Core.studyRow ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  Core.mk_realises 3188752 (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_true fact767) (dec_false fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow389 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188752 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact769, realises389⟩
-- 10001000000101010000110: sum(plane, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness390 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises390 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  Core.mk_realises 3188753 (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_true fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_true fact791) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow390 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188753 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact793, realises390⟩
-- 11001000000101010000110: sum(plane, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness391 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises391 : Core.studyRow ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  Core.mk_realises 3188755 (dec_true fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow391 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188755 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact817, realises391⟩
-- 00000000000111010000110: open-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness395 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact818, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises395 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  Core.mk_realises 3192832 (dec_false fact818) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow395 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192832 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact842, realises395⟩
-- 10001000000111010000110: open-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness398 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) := ⟨fact843, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises398 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  Core.mk_realises 3192849 (dec_true fact843) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_true fact865) (dec_false fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow398 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192849 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact867, realises398⟩
-- 00000000100101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness408 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises408 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  Core.mk_realises 3205376 (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_false fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact892, realises408⟩
-- 00000000111101110000110: sum(khalimsky-line, sum(power-nat-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness410 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact894, fact895, fact896, fact897, fact899, fact901, fact903, fact905, fact907, fact909, fact911, fact913, fact914, fact916, fact918, fact920, fact921, fact922, fact923, fact925, fact927, fact929, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises410 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  Core.mk_realises 3206912 (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact899) (dec_false fact901) (dec_false fact903) (dec_false fact905) (dec_true fact907) (dec_true fact909) (dec_true fact911) (dec_true fact913) (dec_false fact914) (dec_true fact916) (dec_true fact918) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact925) (dec_true fact927) (dec_true fact929) (dec_false fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow410 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact933, realises410⟩
-- 00000000000111110000110: sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness411 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises411 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  Core.mk_realises 3209216 (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_true fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_true fact955) (dec_false fact956)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow411 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact957, realises411⟩
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_true fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_true fact979) (dec_false fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact981, realises416⟩
-- 00000000111111110000110: sum(power-nat-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness418 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact893, fact982, fact983, fact984, fact898, fact900, fact902, fact904, fact906, fact908, fact910, fact912, fact985, fact915, fact917, fact919, fact986, fact987, fact988, fact924, fact926, fact928, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises418 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  Core.mk_realises 3211008 (dec_false fact893) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact898) (dec_false fact900) (dec_false fact902) (dec_false fact904) (dec_true fact906) (dec_true fact908) (dec_true fact910) (dec_true fact912) (dec_true fact985) (dec_true fact915) (dec_true fact917) (dec_true fact919) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact924) (dec_true fact926) (dec_true fact928) (dec_false fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow418 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact932, realises418⟩
-- 00000000111111100001110: sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness452 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact1634, Shared03.fact1637, Shared03.fact1623, Shared03.fact1638, Shared03.fact1619, Shared03.fact1639, Shared03.fact1632, Shared03.fact1601, Shared03.fact1628, Shared03.fact1603, Shared03.fact1606, Shared03.fact1616, Shared03.fact1611, Shared03.fact1625, Shared03.fact1614, Shared03.fact1608, fact989, Shared03.fact1640, fact990, Shared03.fact1618, Shared03.fact1622, Shared03.fact1631, Shared03.fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises452 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  Core.mk_realises 3702528 (dec_false Shared03.fact1634) (dec_false Shared03.fact1637) (dec_false Shared03.fact1623) (dec_false Shared03.fact1638) (dec_false Shared03.fact1619) (dec_false Shared03.fact1639) (dec_false Shared03.fact1632) (dec_false Shared03.fact1601) (dec_true Shared03.fact1628) (dec_true Shared03.fact1603) (dec_true Shared03.fact1606) (dec_true Shared03.fact1616) (dec_true Shared03.fact1611) (dec_true Shared03.fact1625) (dec_true Shared03.fact1614) (dec_false Shared03.fact1608) (dec_false fact989) (dec_false Shared03.fact1640) (dec_false fact990) (dec_true Shared03.fact1618) (dec_true Shared03.fact1622) (dec_true Shared03.fact1631) (dec_false Shared03.fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow452 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702528 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact1636, realises452⟩
-- 10000001111111100001110: sum(poset-two-zeros, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness453 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact991, fact992, fact993, fact994, Shared03.fact1687, fact995, fact996, fact997, Shared03.fact1690, fact998, Shared03.fact1682, Shared03.fact1685, Shared03.fact1684, Shared03.fact1689, fact999, Shared03.fact1683, fact1000, fact1001, fact1002, Shared03.fact1686, Shared03.fact1688, Shared03.fact1691, Shared03.fact1681⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises453 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  Core.mk_realises 3702657 (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false Shared03.fact1687) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_true Shared03.fact1690) (dec_true fact998) (dec_true Shared03.fact1682) (dec_true Shared03.fact1685) (dec_true Shared03.fact1684) (dec_true Shared03.fact1689) (dec_true fact999) (dec_false Shared03.fact1683) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true Shared03.fact1686) (dec_true Shared03.fact1688) (dec_true Shared03.fact1691) (dec_false Shared03.fact1681)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow453 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1692, realises453⟩
-- 11101110000000010000001: sum(plane, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness590 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1013, fact1014, fact1016, fact1023, fact1025, fact1029, fact1031, fact1034, fact1036, fact1041, fact1042, fact1046, fact1047, fact1048, fact1050, fact1052, fact1058, fact1061, fact1063, fact1064, fact1065, fact1067, fact1069⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises590 : Core.studyRow ((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  Core.mk_realises 4227191 (dec_true fact1013) (dec_true fact1014) (dec_true fact1016) (dec_false fact1023) (dec_true fact1025) (dec_true fact1029) (dec_true fact1031) (dec_false fact1034) (dec_false fact1036) (dec_false fact1041) (dec_false fact1042) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1050) (dec_true fact1052) (dec_false fact1058) (dec_false fact1061) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1067) (dec_true fact1069)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow590 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227191 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1071, realises590⟩
-- 11101110000010010000001: sum(torus, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness605 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises605 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  Core.mk_realises 4231287 (dec_true fact1072) (dec_true fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow605 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231287 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1096, realises605⟩
-- 00000000000101010000001: sum(plane, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness609 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises609 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  Core.mk_realises 4237312 (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow609 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237312 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1120, realises609⟩
-- 00001110000101010000001: sum(plane, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness614 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises614 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  Core.mk_realises 4237424 (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow614 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237424 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1144, realises614⟩
-- 10001000000010000001001: closed-extension(sum(opc-rationals, product(cofinite-naturals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness687 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1145, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises687 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  Core.mk_realises 4722705 (dec_true fact1145) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow687 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722705 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1170, realises687⟩
-- 11101110000000010001001: sum(metric-fan, opc-sequential-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness712 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan))) := ⟨fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises712 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)) = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  Core.mk_realises 4751479 (dec_true fact1171) (dec_true fact1172) (dec_true fact1173) (dec_false fact1174) (dec_true fact1175) (dec_true fact1176) (dec_true fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow712 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751479 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.SequentialFan)), inferInstance, fact1195, realises712⟩
-- 11101110000010010001001: opc-sequential-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness725 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (T1Space (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(T2Space (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (CompactSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(LocallyCompactSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(Finite (OnePoint TopologyByExample.SequentialFan))) ∧ (Countable (OnePoint TopologyByExample.SequentialFan)) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.SequentialFan))) ∧ (BaireSpace (OnePoint TopologyByExample.SequentialFan)) := ⟨fact1012, fact1011, fact1015, fact1022, fact1024, fact1028, fact1030, fact1033, fact1035, fact1040, fact1039, fact1045, fact1084, fact1038, fact1049, fact1051, fact1057, fact1060, fact1062, fact1190, fact1032, fact1066, fact1068⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises725 : Core.studyRow (OnePoint TopologyByExample.SequentialFan) = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  Core.mk_realises 4755575 (dec_true fact1012) (dec_true fact1011) (dec_true fact1015) (dec_false fact1022) (dec_true fact1024) (dec_true fact1028) (dec_true fact1030) (dec_false fact1033) (dec_false fact1035) (dec_false fact1040) (dec_false fact1039) (dec_false fact1045) (dec_true fact1084) (dec_false fact1038) (dec_false fact1049) (dec_true fact1051) (dec_false fact1057) (dec_false fact1060) (dec_false fact1062) (dec_true fact1190) (dec_false fact1032) (dec_false fact1066) (dec_true fact1068)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow725 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755575 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.SequentialFan), inferInstance, fact1070, realises725⟩
-- 10000000000101000000101: sum(plane, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness757 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises757 : Core.studyRow ((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  Core.mk_realises 5253121 (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow757 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253121 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1219, realises757⟩
-- 10000000000101010000101: sum(plane, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness826 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises826 : Core.studyRow ((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  Core.mk_realises 5285889 (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_true fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow826 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285889 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1243, realises826⟩
-- 10001111111101110000101: particular-point-uncountable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness862 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ))) := ⟨fact1247, fact1255, fact1261, fact1259, fact1262, fact1264, fact1263, fact1246, fact1267, fact1265, fact1266, fact1268, fact1269, fact1249, fact1270, fact1271, fact1272, fact1277, fact1257, fact1253, fact1256, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises862 : Core.studyRow (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  Core.mk_realises 5304305 (dec_true fact1247) (dec_false fact1255) (dec_false fact1261) (dec_false fact1259) (dec_true fact1262) (dec_true fact1264) (dec_true fact1263) (dec_true fact1246) (dec_true fact1267) (dec_true fact1265) (dec_true fact1266) (dec_true fact1268) (dec_false fact1269) (dec_true fact1249) (dec_true fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1277) (dec_false fact1257) (dec_false fact1253) (dec_true fact1256) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow862 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5304305 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), inferInstance, fact1245, realises862⟩
-- 10001000000101000000111: closed-extension(sum(plane, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness906 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1281, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises906 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  Core.mk_realises 7350289 (dec_true fact1281) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow906 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1305, realises906⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1311, fact1313, fact1315, fact1316, fact1318, fact1319, fact1320, fact1322, fact1323, fact1325, fact1327, fact1329, fact1330, fact1331, fact1332, fact1334, fact1336, fact1338, fact1341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1311) (dec_false fact1313) (dec_false fact1315) (dec_false fact1316) (dec_true fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1322) (dec_false fact1323) (dec_true fact1325) (dec_true fact1327) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1334) (dec_true fact1336) (dec_true fact1338) (dec_true fact1341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1343, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1344, fact1345, fact1346, fact1347, fact1350, fact1353, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1373⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1350) (dec_true fact1353) (dec_true fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_true fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1373)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1374, realises935⟩
-- 00000000011101100000111: sum(khalimsky-line, sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness936 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1376, fact1377, fact1378, fact1379, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1393, fact1395, fact1396, fact1398, fact1400, fact1402, fact1403, fact1404, fact1405, fact1407, fact1409, fact1411, fact1413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises936 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  Core.mk_realises 7368192 (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false fact1387) (dec_false fact1389) (dec_true fact1391) (dec_true fact1393) (dec_true fact1395) (dec_false fact1396) (dec_true fact1398) (dec_true fact1400) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1407) (dec_true fact1409) (dec_true fact1411) (dec_true fact1413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow936 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368192 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1415, realises936⟩
-- 00000000111101100000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness937 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1425, fact1426, fact1428, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises937 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  Core.mk_realises 7368448 (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1425) (dec_true fact1426) (dec_true fact1428) (dec_true fact1430) (dec_true fact1431) (dec_false fact1432) (dec_true fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow937 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1443, realises937⟩
-- 00001110111101100000111: sum(khalimsky-line, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness938 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises938 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  Core.mk_realises 7368560 (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_true fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow938 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1467, realises938⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1468, fact1470, fact1472, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1484, fact1485, fact1486, fact1487, fact1489, fact1491, fact1493, fact1494, fact1495, fact1496, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1468) (dec_false fact1470) (dec_false fact1472) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1489) (dec_false fact1491) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1498, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact474, fact1500, fact1502, fact1504, fact1349, fact1352, fact1355, fact483, fact486, fact488, fact490, fact493, fact601, fact497, fact500, fact503, fact607, fact1506, fact1508, fact509, fact512, fact515, fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false fact474) (dec_false fact1500) (dec_false fact1502) (dec_false fact1504) (dec_true fact1349) (dec_true fact1352) (dec_true fact1355) (dec_false fact483) (dec_true fact486) (dec_false fact488) (dec_false fact490) (dec_true fact493) (dec_true fact601) (dec_true fact497) (dec_true fact500) (dec_false fact503) (dec_false fact607) (dec_false fact1506) (dec_false fact1508) (dec_false fact509) (dec_true fact512) (dec_true fact515) (dec_true fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact519, realises947⟩
-- 00000000011111100000111: sum(power-nat-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness948 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1375, fact1509, fact1510, fact1511, fact1380, fact1382, fact1384, fact1386, fact1388, fact1390, fact1392, fact1394, fact1512, fact1397, fact1399, fact1401, fact1513, fact1514, fact1515, fact1406, fact1408, fact1410, fact1412⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises948 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  Core.mk_realises 7372288 (dec_false fact1375) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1380) (dec_false fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1388) (dec_true fact1390) (dec_true fact1392) (dec_true fact1394) (dec_true fact1512) (dec_true fact1397) (dec_true fact1399) (dec_false fact1401) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1406) (dec_true fact1408) (dec_true fact1410) (dec_true fact1412)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow948 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1414, realises948⟩
-- 00000000111111100000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness949 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1416, fact1469, fact1471, fact1473, fact1310, fact1312, fact1314, fact1424, fact1317, fact1427, fact1429, fact1321, fact1483, fact1324, fact1326, fact1328, fact1488, fact1490, fact1492, fact1333, fact1335, fact1337, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises949 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  Core.mk_realises 7372544 (dec_false fact1416) (dec_false fact1469) (dec_false fact1471) (dec_false fact1473) (dec_false fact1310) (dec_false fact1312) (dec_false fact1314) (dec_false fact1424) (dec_true fact1317) (dec_true fact1427) (dec_true fact1429) (dec_true fact1321) (dec_true fact1483) (dec_true fact1324) (dec_true fact1326) (dec_false fact1328) (dec_false fact1488) (dec_false fact1490) (dec_false fact1492) (dec_false fact1333) (dec_true fact1335) (dec_true fact1337) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow949 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1342, realises949⟩
-- 00001110111111100000111: product(poset-two-zeros, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness950 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) := ⟨fact473, fact1499, fact1501, fact1503, fact1348, fact1351, fact1354, fact482, fact485, fact560, fact563, fact492, fact600, fact496, fact499, fact502, fact606, fact1505, fact1507, fact508, fact511, fact514, fact1339⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises950 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  Core.mk_realises 7372656 (dec_false fact473) (dec_false fact1499) (dec_false fact1501) (dec_false fact1503) (dec_true fact1348) (dec_true fact1351) (dec_true fact1354) (dec_false fact482) (dec_true fact485) (dec_true fact560) (dec_true fact563) (dec_true fact492) (dec_true fact600) (dec_true fact496) (dec_true fact499) (dec_false fact502) (dec_false fact606) (dec_false fact1505) (dec_false fact1507) (dec_false fact508) (dec_true fact511) (dec_true fact514) (dec_true fact1339)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow950 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)), inferInstance, fact518, realises950⟩
-- 00000000000101010000111: closed-extension(sum(plane, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness966 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises966 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  Core.mk_realises 7383040 (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_true fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow966 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1539, realises966⟩
-- 10000000000101010000111: sum(plane, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness967 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises967 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  Core.mk_realises 7383041 (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow967 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383041 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1563, realises967⟩
-- 00001000000101010000111: closed-extension(sum(plane, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness968 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1564, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises968 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  Core.mk_realises 7383056 (dec_false fact1564) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow968 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383056 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1588, realises968⟩
-- 10001000000101010000111: closed-extension(sum(plane, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness969 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises969 : Core.studyRow (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  Core.mk_realises 7383057 (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_true fact1600) (dec_false fact1601) (dec_true fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow969 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1612, realises969⟩
-- 00001110000101010000111: sum(plane, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness970 : (¬(TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises970 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  Core.mk_realises 7383152 (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_true fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow970 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383152 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1636, realises970⟩
-- 10001110000101010000111: closed-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness971 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℝ × ℝ))) := ⟨fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises971 : Core.studyRow (TopologyByExample.ClosedExtension (ℝ × ℝ)) = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  Core.mk_realises 7383153 (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_true fact1650) (dec_false fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow971 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℝ × ℝ)), inferInstance, fact1660, realises971⟩
-- 11111110000101010000111: plane
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness972 : (TopologyByExample.TDSpace (ℝ × ℝ)) ∧ (T1Space (ℝ × ℝ)) ∧ (TopologyByExample.KCSpace (ℝ × ℝ)) ∧ (T2Space (ℝ × ℝ)) ∧ (TopologyByExample.DSpace (ℝ × ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℝ × ℝ)) ∧ (TopologyByExample.SoberSpace (ℝ × ℝ)) ∧ (¬(AlexandrovDiscrete (ℝ × ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.BSpace (ℝ × ℝ))) ∧ (¬(TopologyByExample.CSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoreCompactSpace (ℝ × ℝ)) ∧ (¬(CompactSpace (ℝ × ℝ))) ∧ (LocallyCompactSpace (ℝ × ℝ)) ∧ (¬(PrespectralSpace (ℝ × ℝ))) ∧ (TopologyByExample.CoherentSpace (ℝ × ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ))) ∧ (¬(ZeroDimensionalSpace (ℝ × ℝ))) ∧ (¬(Finite (ℝ × ℝ))) ∧ (¬(Countable (ℝ × ℝ))) ∧ (FirstCountableTopology (ℝ × ℝ)) ∧ (SecondCountableTopology (ℝ × ℝ)) ∧ (BaireSpace (ℝ × ℝ)) := ⟨Shared03.fact888, Shared03.fact891, Shared03.fact864, Shared03.fact863, Shared03.fact874, Shared03.fact892, Shared03.fact887, Shared03.fact846, Shared03.fact884, Shared03.fact853, Shared03.fact862, Shared03.fact869, Shared03.fact866, Shared03.fact880, Shared03.fact867, Shared03.fact865, Shared03.fact882, Shared03.fact893, Shared03.fact876, Shared03.fact872, Shared03.fact879, Shared03.fact885, Shared03.fact859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises972 : Core.studyRow (ℝ × ℝ) = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  Core.mk_realises 7383167 (dec_true Shared03.fact888) (dec_true Shared03.fact891) (dec_true Shared03.fact864) (dec_true Shared03.fact863) (dec_true Shared03.fact874) (dec_true Shared03.fact892) (dec_true Shared03.fact887) (dec_false Shared03.fact846) (dec_false Shared03.fact884) (dec_false Shared03.fact853) (dec_false Shared03.fact862) (dec_true Shared03.fact869) (dec_false Shared03.fact866) (dec_true Shared03.fact880) (dec_false Shared03.fact867) (dec_true Shared03.fact865) (dec_false Shared03.fact882) (dec_false Shared03.fact893) (dec_false Shared03.fact876) (dec_false Shared03.fact872) (dec_true Shared03.fact879) (dec_true Shared03.fact885) (dec_true Shared03.fact859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow972 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383167 : Nat).testBit i.val) :=
  ⟨(ℝ × ℝ), inferInstance, Shared03.fact890, realises972⟩
-- 00000000000111010000111: closed-extension(open-extension(sum(plane, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness978 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1661, fact1663, fact1665, fact1669, fact1662, fact1664, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises978 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  Core.mk_realises 7387136 (dec_false fact1661) (dec_false fact1663) (dec_false fact1665) (dec_false fact1669) (dec_false fact1662) (dec_false fact1664) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_false fact1678) (dec_true fact1679) (dec_false fact1680) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_true fact1687) (dec_true fact1688) (dec_true fact1689)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow978 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387136 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1690, realises978⟩
-- 10001110000111010000111: open-extension(plane)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness983 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (CompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (ℝ × ℝ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (ℝ × ℝ))) ∧ (BaireSpace (TopologyByExample.OpenExtension (ℝ × ℝ))) := ⟨fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises983 : Core.studyRow (TopologyByExample.OpenExtension (ℝ × ℝ)) = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  Core.mk_realises 7387249 (dec_true fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_true fact1695) (dec_true fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_false fact1705) (dec_true fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_true fact1711) (dec_true fact1712) (dec_true fact1713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow983 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387249 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (ℝ × ℝ)), inferInstance, fact1714, realises983⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_true fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_false fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_true fact1735) (dec_true fact1736) (dec_true fact1738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1739, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1741, fact1742, fact1743, fact1744, fact1746, fact1748, fact1750, fact1752, fact1754, fact1756, fact1758, fact1760, fact1761, fact1763, fact1765, fact1767, fact1768, fact1769, fact1770, fact1772, fact1774, fact1776, fact1778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_true fact1746) (dec_true fact1748) (dec_true fact1750) (dec_false fact1752) (dec_true fact1754) (dec_false fact1756) (dec_false fact1758) (dec_true fact1760) (dec_false fact1761) (dec_true fact1763) (dec_true fact1765) (dec_true fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1772) (dec_true fact1774) (dec_true fact1776) (dec_true fact1778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1780, realises997⟩
-- 00000000111101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness999 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1782, fact1783, fact1784, fact1785, fact1787, fact1789, fact1791, fact1793, fact1795, fact1797, fact1799, fact1801, fact1802, fact1804, fact1806, fact1808, fact1809, fact1810, fact1811, fact1813, fact1815, fact1817, fact1819⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises999 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  Core.mk_realises 7401216 (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1787) (dec_false fact1789) (dec_false fact1791) (dec_false fact1793) (dec_true fact1795) (dec_true fact1797) (dec_true fact1799) (dec_true fact1801) (dec_false fact1802) (dec_true fact1804) (dec_true fact1806) (dec_true fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1813) (dec_true fact1815) (dec_true fact1817) (dec_true fact1819)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow999 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1821, realises999⟩
-- 00001110111101110000111: sum(khalimsky-line, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1000 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) := ⟨Shared00.fact1475, Shared00.fact1477, Shared00.fact1470, Shared00.fact1478, fact1822, fact1823, fact1824, Shared00.fact1453, fact876, Shared00.fact1455, Shared00.fact1457, Shared00.fact1465, Shared00.fact1460, Shared00.fact1471, Shared00.fact1462, Shared00.fact1459, Shared00.fact1472, Shared00.fact1479, Shared00.fact1467, Shared00.fact1466, Shared00.fact1469, Shared00.fact1473, fact1737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1000 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  Core.mk_realises 7401328 (dec_false Shared00.fact1475) (dec_false Shared00.fact1477) (dec_false Shared00.fact1470) (dec_false Shared00.fact1478) (dec_true fact1822) (dec_true fact1823) (dec_true fact1824) (dec_false Shared00.fact1453) (dec_true fact876) (dec_true Shared00.fact1455) (dec_true Shared00.fact1457) (dec_true Shared00.fact1465) (dec_false Shared00.fact1460) (dec_true Shared00.fact1471) (dec_true Shared00.fact1462) (dec_true Shared00.fact1459) (dec_false Shared00.fact1472) (dec_false Shared00.fact1479) (dec_false Shared00.fact1467) (dec_false Shared00.fact1466) (dec_true Shared00.fact1469) (dec_true Shared00.fact1473) (dec_true fact1737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1000 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared00.fact1476, realises1000⟩
-- 00000000000111110000111: closed-extension(sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1001 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1825, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1001 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  Core.mk_realises 7403520 (dec_false fact1825) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_false fact1833) (dec_false fact1834) (dec_false fact1835) (dec_false fact1836) (dec_true fact1837) (dec_true fact1838) (dec_true fact1839) (dec_true fact1840) (dec_true fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_true fact1846) (dec_true fact1847) (dec_true fact1848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1001 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1849, realises1001⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_false fact1857) (dec_true fact1858) (dec_false fact1859) (dec_false fact1860) (dec_true fact1861) (dec_true fact1862) (dec_true fact1863) (dec_true fact1864) (dec_true fact1865) (dec_false fact1866) (dec_false fact1867) (dec_false fact1868) (dec_false fact1869) (dec_true fact1870) (dec_true fact1871) (dec_true fact1872)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1873, realises1007⟩
-- 00001110100111110000111: sum(power-nat-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1008 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1740, fact1874, fact1875, fact1876, fact1745, fact1747, fact1749, fact1751, fact1753, fact1755, fact1757, fact1759, fact1877, fact1762, fact1764, fact1766, fact1878, fact1879, fact1880, fact1771, fact1773, fact1775, fact1777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1008 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  Core.mk_realises 7403888 (dec_false fact1740) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_true fact1745) (dec_true fact1747) (dec_true fact1749) (dec_false fact1751) (dec_true fact1753) (dec_false fact1755) (dec_false fact1757) (dec_true fact1759) (dec_true fact1877) (dec_true fact1762) (dec_true fact1764) (dec_true fact1766) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_false fact1771) (dec_true fact1773) (dec_true fact1775) (dec_true fact1777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1008 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1779, realises1008⟩
-- 00000000111111110000111: sum(power-nat-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1010 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1781, fact1881, fact1882, fact1883, fact1786, fact1788, fact1790, fact1792, fact1794, fact1796, fact1798, fact1800, fact1884, fact1803, fact1805, fact1807, fact1885, fact1886, fact1887, fact1812, fact1814, fact1816, fact1818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1010 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  Core.mk_realises 7405312 (dec_false fact1781) (dec_false fact1881) (dec_false fact1882) (dec_false fact1883) (dec_false fact1786) (dec_false fact1788) (dec_false fact1790) (dec_false fact1792) (dec_true fact1794) (dec_true fact1796) (dec_true fact1798) (dec_true fact1800) (dec_true fact1884) (dec_true fact1803) (dec_true fact1805) (dec_true fact1807) (dec_false fact1885) (dec_false fact1886) (dec_false fact1887) (dec_false fact1812) (dec_true fact1814) (dec_true fact1816) (dec_true fact1818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1010 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1820, realises1010⟩
-- 00001110111111110000111: power-nat-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1011 : (¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T1Space TopologyByExample.PowerNatScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(T2Space TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (CompactSpace TopologyByExample.PowerNatScottSpace) ∧ (LocallyCompactSpace TopologyByExample.PowerNatScottSpace) ∧ (PrespectralSpace TopologyByExample.PowerNatScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace)) ∧ (¬(Finite TopologyByExample.PowerNatScottSpace)) ∧ (¬(Countable TopologyByExample.PowerNatScottSpace)) ∧ (FirstCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (SecondCountableTopology TopologyByExample.PowerNatScottSpace) ∧ (BaireSpace TopologyByExample.PowerNatScottSpace) := ⟨Shared03.fact912, Shared03.fact913, Shared03.fact915, Shared03.fact920, Shared03.fact900, fact652, Shared03.fact901, Shared03.fact897, Shared03.fact919, Shared03.fact898, Shared03.fact899, Shared03.fact909, Shared03.fact905, Shared03.fact908, Shared03.fact906, Shared03.fact904, Shared03.fact917, Shared03.fact921, Shared03.fact910, Shared03.fact896, Shared03.fact911, Shared03.fact895, Shared03.fact903⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1011 : Core.studyRow (TopologyByExample.PowerNatScottSpace) = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  Core.mk_realises 7405424 (dec_false Shared03.fact912) (dec_false Shared03.fact913) (dec_false Shared03.fact915) (dec_false Shared03.fact920) (dec_true Shared03.fact900) (dec_true fact652) (dec_true Shared03.fact901) (dec_false Shared03.fact897) (dec_true Shared03.fact919) (dec_true Shared03.fact898) (dec_true Shared03.fact899) (dec_true Shared03.fact909) (dec_true Shared03.fact905) (dec_true Shared03.fact908) (dec_true Shared03.fact906) (dec_true Shared03.fact904) (dec_false Shared03.fact917) (dec_false Shared03.fact921) (dec_false Shared03.fact910) (dec_false Shared03.fact896) (dec_true Shared03.fact911) (dec_true Shared03.fact895) (dec_true Shared03.fact903)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1011 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PowerNatScottSpace), inferInstance, Shared03.fact894, realises1011⟩
-- 00001110111111100001111: product(poset-two-zeros, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1055 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact1633, Shared01.fact1160, Shared01.fact1149, Shared01.fact1162, Shared01.fact1145, Shared01.fact1164, Shared01.fact1157, Shared03.fact1600, Shared03.fact1627, Shared03.fact1602, Shared03.fact1605, Shared03.fact1615, Shared03.fact1610, Shared03.fact1624, Shared03.fact1613, Shared03.fact1607, Shared03.fact1720, Shared01.fact1168, Shared01.fact1146, Shared03.fact1617, Shared03.fact1621, Shared03.fact1630, Shared01.fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1055 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  Core.mk_realises 7896944 (dec_false Shared03.fact1633) (dec_false Shared01.fact1160) (dec_false Shared01.fact1149) (dec_false Shared01.fact1162) (dec_true Shared01.fact1145) (dec_true Shared01.fact1164) (dec_true Shared01.fact1157) (dec_false Shared03.fact1600) (dec_true Shared03.fact1627) (dec_true Shared03.fact1602) (dec_true Shared03.fact1605) (dec_true Shared03.fact1615) (dec_true Shared03.fact1610) (dec_true Shared03.fact1624) (dec_true Shared03.fact1613) (dec_false Shared03.fact1607) (dec_false Shared03.fact1720) (dec_false Shared01.fact1168) (dec_false Shared01.fact1146) (dec_true Shared03.fact1617) (dec_true Shared03.fact1621) (dec_true Shared03.fact1630) (dec_true Shared01.fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1055 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact1635, realises1055⟩
-- 10001111111111100001111: poset-two-zeros
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1057 : (TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros) ∧ (¬(T1Space TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(T2Space TopologyByExample.PosetTwoZeros)) ∧ (TopologyByExample.DSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros) ∧ (AlexandrovDiscrete TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.BSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CSpace TopologyByExample.PosetTwoZeros) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros) ∧ (CompactSpace TopologyByExample.PosetTwoZeros) ∧ (LocallyCompactSpace TopologyByExample.PosetTwoZeros) ∧ (PrespectralSpace TopologyByExample.PosetTwoZeros) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros)) ∧ (¬(Finite TopologyByExample.PosetTwoZeros)) ∧ (Countable TopologyByExample.PosetTwoZeros) ∧ (FirstCountableTopology TopologyByExample.PosetTwoZeros) ∧ (SecondCountableTopology TopologyByExample.PosetTwoZeros) ∧ (BaireSpace TopologyByExample.PosetTwoZeros) := ⟨Shared03.fact311, Shared03.fact1165, Shared03.fact1155, Shared03.fact1167, Shared03.fact821, Shared03.fact1169, Shared03.fact1158, Shared03.fact271, Shared03.fact822, Shared03.fact819, Shared03.fact820, Shared03.fact273, Shared03.fact265, Shared03.fact272, Shared03.fact1149, Shared03.fact262, Shared03.fact297, Shared03.fact1173, Shared03.fact285, Shared03.fact277, Shared03.fact1620, Shared03.fact1629, Shared03.fact1146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1057 : Core.studyRow (TopologyByExample.PosetTwoZeros) = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  Core.mk_realises 7897073 (dec_true Shared03.fact311) (dec_false Shared03.fact1165) (dec_false Shared03.fact1155) (dec_false Shared03.fact1167) (dec_true Shared03.fact821) (dec_true Shared03.fact1169) (dec_true Shared03.fact1158) (dec_true Shared03.fact271) (dec_true Shared03.fact822) (dec_true Shared03.fact819) (dec_true Shared03.fact820) (dec_true Shared03.fact273) (dec_true Shared03.fact265) (dec_true Shared03.fact272) (dec_true Shared03.fact1149) (dec_false Shared03.fact262) (dec_false Shared03.fact297) (dec_false Shared03.fact1173) (dec_false Shared03.fact285) (dec_true Shared03.fact277) (dec_true Shared03.fact1620) (dec_true Shared03.fact1629) (dec_true Shared03.fact1146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1057 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897073 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.PosetTwoZeros), inferInstance, Shared03.fact310, realises1057⟩
-- 00001110100010010001000: open-extension-branching-chains-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1324 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(T1Space (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(T2Space (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (CompactSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(Finite (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (Countable (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) := ⟨fact1888, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907, fact1908, fact1909, fact1910, fact1911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1324 : Core.studyRow (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) = (fun i ↦ (561520 : Nat).testBit i.val) :=
  Core.mk_realises 561520 (dec_false fact1888) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_true fact1893) (dec_true fact1894) (dec_true fact1895) (dec_false fact1896) (dec_true fact1897) (dec_false fact1898) (dec_false fact1899) (dec_false fact1900) (dec_true fact1901) (dec_false fact1902) (dec_false fact1903) (dec_true fact1904) (dec_false fact1905) (dec_false fact1906) (dec_false fact1907) (dec_true fact1908) (dec_false fact1909) (dec_false fact1910) (dec_false fact1911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point), inferInstance, fact1912, realises1324⟩
-- 00001110100010010001001: open-extension-many-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1325 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(T1Space (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(T2Space (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (CompactSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(Finite (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (Countable (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop))) ∧ (BaireSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)) := ⟨fact1913, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931, fact1932, fact1933, fact1934, fact1935, fact1936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1325 : Core.studyRow (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) = (fun i ↦ (4755824 : Nat).testBit i.val) :=
  Core.mk_realises 4755824 (dec_false fact1913) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_true fact1918) (dec_true fact1919) (dec_true fact1920) (dec_false fact1921) (dec_true fact1922) (dec_false fact1923) (dec_false fact1924) (dec_false fact1925) (dec_true fact1926) (dec_false fact1927) (dec_false fact1928) (dec_true fact1929) (dec_false fact1930) (dec_false fact1931) (dec_false fact1932) (dec_true fact1933) (dec_false fact1934) (dec_false fact1935) (dec_true fact1936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop), inferInstance, fact1937, realises1325⟩
-- 00001100100010010001000: sum(countable-scott-lattice, open-extension-branching-chains-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1406 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(T1Space ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(T2Space ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (CompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(Finite ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (Countable ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) ∧ (¬(BaireSpace ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)))) := ⟨fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955, fact1956, fact1957, fact1958, fact1959, fact1960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1406 : Core.studyRow ((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)) = (fun i ↦ (561456 : Nat).testBit i.val) :=
  Core.mk_realises 561456 (dec_false fact1938) (dec_false fact1939) (dec_false fact1940) (dec_false fact1941) (dec_true fact1942) (dec_true fact1943) (dec_false fact1944) (dec_false fact1945) (dec_true fact1946) (dec_false fact1947) (dec_false fact1948) (dec_false fact1949) (dec_true fact1950) (dec_false fact1951) (dec_false fact1952) (dec_true fact1953) (dec_false fact1954) (dec_false fact1955) (dec_false fact1956) (dec_true fact1957) (dec_false fact1958) (dec_false fact1959) (dec_false fact1960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1406 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CountableScottLattice.Space) ⊕ (TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point)), inferInstance, fact1961, realises1406⟩
-- 00001110100010000001000: sum(open-extension-branching-chains-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1409 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1962, fact1963, fact1964, fact1965, fact1966, fact1967, fact1968, fact1969, fact1970, fact1971, fact1972, fact1973, fact1974, fact1975, fact1976, fact1977, fact1978, fact1979, fact1980, fact1981, fact1982, fact1983, fact1984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1409 : Core.studyRow ((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (528752 : Nat).testBit i.val) :=
  Core.mk_realises 528752 (dec_false fact1962) (dec_false fact1963) (dec_false fact1964) (dec_false fact1965) (dec_true fact1966) (dec_true fact1967) (dec_true fact1968) (dec_false fact1969) (dec_true fact1970) (dec_false fact1971) (dec_false fact1972) (dec_false fact1973) (dec_true fact1974) (dec_false fact1975) (dec_false fact1976) (dec_false fact1977) (dec_false fact1978) (dec_false fact1979) (dec_false fact1980) (dec_true fact1981) (dec_false fact1982) (dec_false fact1983) (dec_false fact1984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1409 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1985, realises1409⟩
-- 00001110100010000001001: sum(open-extension-many-chains-top-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1410 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1986, fact1987, fact1988, fact1989, fact1990, fact1991, fact1992, fact1993, fact1994, fact1995, fact1996, fact1997, fact1998, fact1999, fact2000, fact2001, fact2002, fact2003, fact2004, fact2005, fact2006, fact2007, fact2008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1410 : Core.studyRow ((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (4723056 : Nat).testBit i.val) :=
  Core.mk_realises 4723056 (dec_false fact1986) (dec_false fact1987) (dec_false fact1988) (dec_false fact1989) (dec_true fact1990) (dec_true fact1991) (dec_true fact1992) (dec_false fact1993) (dec_true fact1994) (dec_false fact1995) (dec_false fact1996) (dec_false fact1997) (dec_true fact1998) (dec_false fact1999) (dec_false fact2000) (dec_false fact2001) (dec_false fact2002) (dec_false fact2003) (dec_false fact2004) (dec_true fact2005) (dec_false fact2006) (dec_false fact2007) (dec_true fact2008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1410 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4723056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact2009, realises1410⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
