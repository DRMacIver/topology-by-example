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
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofinitePointExamples
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDimensionObstructions
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CoverGames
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupProperties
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
/-!
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp1 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp3 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp8 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp10 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp12 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp17 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp19 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp22 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp23 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)
private noncomputable abbrev sp24 := (TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)
private noncomputable abbrev sp28 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp33 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp34 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp40 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp44 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp45 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))
private noncomputable abbrev sp48 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp49 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp50 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)
private noncomputable abbrev sp53 := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)
private noncomputable abbrev sp54 := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)
private noncomputable abbrev sp55 := (TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp56 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp57 := (OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp58 := (TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp59 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp61 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp63 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp66 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp69 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp70 := (CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp71 := (ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp72 := (ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp73 := Topology.WithUpperSet TopologyByExample.OmegaOne
private noncomputable abbrev sp74 := (ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp75 := Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)
private noncomputable abbrev sp76 := TopologyByExample.CocountableTopology ℝ
private theorem fact0 : ¬(T1Space (sp20)) :=
  propLogic22 _ _ _ Shared03.fact488 («conditional_rule.sum-t1» (X := (sp75)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic22 _ _ _ Shared03.fact484 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact2 : ¬(T2Space (sp20)) :=
  propLogic22 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (sp75)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3 : PrespectralSpace (sp20) :=
  propLogic87 _ _ _ Shared03.fact467 Shared01.fact953 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact4 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic22 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5 : ¬(BaireSpace (sp20)) :=
  propLogic17 _ _ _ Shared01.fact946 («conditional_rule.sum-baire» (X := (sp75)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact6 : TopologyByExample.TDSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact487 Shared03.fact782 («conditional_rule.sum-t-d» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact7 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared03.fact488 («conditional_rule.sum-t1» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact1279 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : ¬(T2Space (sp49)) :=
  propLogic32 _ _ _ Shared03.fact32 («conditional_rule.sum-t2» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact18 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic32 _ _ _ Shared03.fact373 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact434 («conditional_rule.sum-scott» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact379 («conditional_rule.sum-b-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact378 («conditional_rule.sum-c-space» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact17 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact475 Shared03.fact12 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact18 : CompactSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact466 Shared03.fact29 («conditional_rule.sum-compact» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : LocallyCompactSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact474 Shared03.fact11 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact20 : PrespectralSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact467 Shared03.fact9 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic83 _ _ _ Shared03.fact465 Shared02.fact6 («conditional_rule.sum-coherent» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact22 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact470 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact24 : ¬(Finite (sp49)) :=
  propLogic32 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : Countable (sp49) :=
  propLogic83 _ _ _ Shared03.fact478 Shared03.fact3 («conditional_rule.sum-countable» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : ¬(FirstCountableTopology (sp49)) :=
  propLogic32 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact27 : ¬(SecondCountableTopology (sp49)) :=
  propLogic32 _ _ _ Shared03.fact438 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact28 : ¬(BaireSpace (sp49)) :=
  propLogic32 _ _ _ Shared03.fact30 («conditional_rule.sum-baire» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : T0Space (sp49) :=
  propLogic83 _ _ _ Shared03.fact476 Shared03.fact26 («conditional_rule.sum-t0» (X := (sp75)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact30 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic27 _ _ _ Shared01.fact1250 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact31 : ¬(T1Space (sp18)) :=
  propLogic29 _ _ _ Shared03.fact927 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact918 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact33 : ¬(T2Space (sp18)) :=
  propLogic29 _ _ _ Shared03.fact928 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact34 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact914 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact35 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact929 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact36 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact37 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic27 _ _ _ Shared00.fact1177 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact922 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact39 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic27 _ _ _ Shared00.fact1179 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact40 : TopologyByExample.CSpace (sp18) :=
  propLogic31 _ _ _ Shared01.fact1241 Shared03.fact906 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact41 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic31 _ _ _ Shared01.fact1243 Shared03.fact912 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact42 : ¬(CompactSpace (sp18)) :=
  propLogic27 _ _ _ Shared00.fact1183 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact43 : LocallyCompactSpace (sp18) :=
  propLogic31 _ _ _ Shared01.fact1242 Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact44 : ¬(PrespectralSpace (sp18)) :=
  propLogic27 _ _ _ Shared00.fact1178 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact45 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact908 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact46 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact921 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact47 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic29 _ _ _ Shared03.fact930 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact48 : ¬(Finite (sp18)) :=
  propLogic29 _ _ _ Shared03.fact915 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact49 : ¬(Countable (sp18)) :=
  propLogic29 _ _ _ Shared03.fact913 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact50 : FirstCountableTopology (sp18) :=
  propLogic31 _ _ _ Shared02.fact833 Shared03.fact917 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact51 : ¬(SecondCountableTopology (sp18)) :=
  propLogic29 _ _ _ Shared03.fact923 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact52 : ¬(BaireSpace (sp18)) :=
  propLogic27 _ _ _ Shared01.fact1237 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact53 : T0Space (sp18) :=
  propLogic31 _ _ _ Shared02.fact855 Shared03.fact926 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp45)))
private theorem fact54 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic19 _ _ fact30 («conditional_rule.open-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition55 : Nonempty TopologyByExample.RealScottSpace := by
  have h113 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition56 : Nonempty (sp18) := by
  have h114 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h114
  have h112 : Nonempty (sp18) := inferInstance
  exact h112
private theorem fact57 : ¬(T1Space (sp3)) :=
  have _h115 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp18)))
private theorem fact58 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h118 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp18)))
private theorem fact59 : ¬(T2Space (sp3)) :=
  have _h121 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp18)))
private theorem fact60 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic19 _ _ fact34 («conditional_rule.open-extension-d-space» (X := (sp18)))
private theorem fact61 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic19 _ _ fact35 («conditional_rule.open-extension-well-filtered» (X := (sp18)))
private theorem fact62 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic19 _ _ fact36 («conditional_rule.open-extension-sober» (X := (sp18)))
private theorem fact63 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic19 _ _ fact37 («conditional_rule.open-extension-alexandrov» (X := (sp18)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic19 _ _ fact38 («conditional_rule.open-extension-scott» (X := (sp18)))
private theorem fact65 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic19 _ _ fact39 («conditional_rule.open-extension-b-space» (X := (sp18)))
private theorem fact66 : TopologyByExample.CSpace (sp3) :=
  propLogic6 _ _ fact40 («conditional_rule.open-extension-c-space» (X := (sp18)))
private theorem fact67 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic6 _ _ fact41 («conditional_rule.open-extension-core-compact» (X := (sp18)))
private theorem fact68 : CompactSpace (sp3) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp18)))
private theorem fact69 : LocallyCompactSpace (sp3) :=
  propLogic6 _ _ fact43 («conditional_rule.open-extension-locally-compact» (X := (sp18)))
private theorem fact70 : ¬(PrespectralSpace (sp3)) :=
  propLogic19 _ _ fact44 («conditional_rule.open-extension-compact-open-basis» (X := (sp18)))
private theorem fact71 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic19 _ _ fact45 («conditional_rule.open-extension-coherent» (X := (sp18)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic19 _ _ fact46 («conditional_rule.open-extension-noetherian» (X := (sp18)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h150 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact74 : ¬(Finite (sp3)) :=
  propLogic19 _ _ fact48 («conditional_rule.open-extension-finite» (X := (sp18)))
private theorem fact75 : ¬(Countable (sp3)) :=
  propLogic19 _ _ fact49 («conditional_rule.open-extension-countable» (X := (sp18)))
private theorem fact76 : FirstCountableTopology (sp3) :=
  propLogic6 _ _ fact50 («conditional_rule.open-extension-first-countable» (X := (sp18)))
private theorem fact77 : ¬(SecondCountableTopology (sp3)) :=
  propLogic19 _ _ fact51 («conditional_rule.open-extension-second-countable» (X := (sp18)))
private theorem fact78 : ¬(BaireSpace (sp3)) :=
  propLogic19 _ _ fact52 («conditional_rule.open-extension-baire» (X := (sp18)))
private theorem fact79 : T0Space (sp3) :=
  propLogic6 _ _ fact53 («conditional_rule.open-extension-t0» (X := (sp18)))
private theorem fact80 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact81 : ¬(T1Space (sp1)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact82 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact83 : ¬(T2Space (sp1)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact84 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact946 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact85 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic29 _ _ _ fact84 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact86 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact969 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic29 _ _ _ fact86 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact961 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic29 _ _ _ fact88 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact90 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact91 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact957 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic29 _ _ _ fact91 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact93 : TopologyByExample.BSpace (sp12) :=
  propLogic87 _ _ _ Shared03.fact1122 Shared00.fact927 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact94 : TopologyByExample.BSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact321 fact93 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact95 : TopologyByExample.CSpace (sp12) :=
  propLogic87 _ _ _ Shared03.fact1135 Shared00.fact931 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact96 : TopologyByExample.CSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact322 fact95 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic87 _ _ _ Shared03.fact1144 Shared00.fact941 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact98 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact324 fact97 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact99 : ¬(CompactSpace (sp12)) :=
  propLogic22 _ _ _ Shared03.fact1139 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact100 : ¬(CompactSpace (sp1)) :=
  propLogic29 _ _ _ fact99 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact101 : LocallyCompactSpace (sp12) :=
  propLogic87 _ _ _ Shared03.fact1157 Shared00.fact956 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact102 : LocallyCompactSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact323 fact101 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact103 : PrespectralSpace (sp12) :=
  propLogic87 _ _ _ Shared03.fact1142 Shared00.fact938 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact104 : PrespectralSpace (sp1) :=
  propLogic31 _ _ _ Shared03.fact861 fact103 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact105 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic22 _ _ _ Shared03.fact1136 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact106 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic29 _ _ _ fact105 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact107 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic22 _ _ _ Shared03.fact1159 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact108 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic29 _ _ _ fact107 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact109 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact110 : ¬(Finite (sp1)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact111 : ¬(Countable (sp12)) :=
  propLogic17 _ _ _ Shared00.fact944 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact112 : ¬(Countable (sp1)) :=
  propLogic29 _ _ _ fact111 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact113 : FirstCountableTopology (sp12) :=
  propLogic87 _ _ _ Shared03.fact1154 Shared00.fact951 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact114 : FirstCountableTopology (sp1) :=
  propLogic31 _ _ _ Shared03.fact340 fact113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact115 : ¬(SecondCountableTopology (sp12)) :=
  propLogic17 _ _ _ Shared00.fact959 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact116 : ¬(SecondCountableTopology (sp1)) :=
  propLogic29 _ _ _ fact115 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact117 : ¬(BaireSpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact929 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact118 : ¬(BaireSpace (sp1)) :=
  propLogic29 _ _ _ fact117 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact119 : T0Space (sp12) :=
  propLogic87 _ _ _ Shared03.fact1171 Shared00.fact964 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact120 : T0Space (sp1) :=
  propLogic31 _ _ _ Shared03.fact363 fact119 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp12)))
private theorem fact121 : TopologyByExample.TDSpace (sp12) :=
  propLogic87 _ _ _ Shared03.fact1170 Shared00.fact963 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact122 : ¬(T1Space (sp12)) :=
  propLogic17 _ _ _ Shared00.fact966 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact123 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact955 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact124 : ¬(T2Space (sp12)) :=
  propLogic17 _ _ _ Shared00.fact968 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact125 : AlexandrovDiscrete (sp12) :=
  propLogic87 _ _ _ Shared03.fact1119 Shared00.fact925 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact126 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic17 _ _ _ Shared00.fact973 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact127 : ¬(Finite (sp12)) :=
  propLogic17 _ _ _ Shared00.fact949 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp56)))
private theorem fact128 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic22 _ _ _ Shared03.fact446 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact129 : ¬(T1Space (sp8)) :=
  propLogic17 _ _ _ Shared00.fact966 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact130 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact955 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact131 : ¬(T2Space (sp8)) :=
  propLogic17 _ _ _ Shared00.fact968 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact132 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact946 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact133 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact969 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact134 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact961 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic22 _ _ _ Shared00.fact1128 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact957 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact137 : TopologyByExample.BSpace (sp8) :=
  propLogic87 _ _ _ Shared00.fact1129 Shared00.fact927 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact138 : TopologyByExample.CSpace (sp8) :=
  propLogic87 _ _ _ Shared00.fact1134 Shared00.fact931 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact139 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact404 Shared00.fact941 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact140 : CompactSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact395 Shared00.fact936 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact141 : LocallyCompactSpace (sp8) :=
  propLogic87 _ _ _ Shared03.fact426 Shared00.fact956 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact142 : PrespectralSpace (sp8) :=
  propLogic87 _ _ _ Shared00.fact1139 Shared00.fact938 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact143 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic22 _ _ _ Shared03.fact389 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact144 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic22 _ _ _ Shared03.fact431 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact145 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact973 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact146 : ¬(Finite (sp8)) :=
  propLogic17 _ _ _ Shared00.fact949 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact147 : ¬(Countable (sp8)) :=
  propLogic17 _ _ _ Shared00.fact944 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact148 : FirstCountableTopology (sp8) :=
  propLogic87 _ _ _ Shared00.fact1146 Shared00.fact951 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact149 : ¬(SecondCountableTopology (sp8)) :=
  propLogic17 _ _ _ Shared00.fact959 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact150 : ¬(BaireSpace (sp8)) :=
  propLogic17 _ _ _ Shared00.fact929 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact151 : T0Space (sp8) :=
  propLogic87 _ _ _ Shared03.fact451 Shared00.fact964 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp56)))
private theorem fact152 : TopologyByExample.TDSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact1167 Shared00.fact963 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact153 : ¬(T1Space (sp30)) :=
  propLogic27 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic27 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact155 : ¬(T2Space (sp30)) :=
  propLogic27 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact156 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic29 _ _ _ Shared00.fact946 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic29 _ _ _ Shared00.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic29 _ _ _ Shared00.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact159 : AlexandrovDiscrete (sp30) :=
  propLogic31 _ _ _ Shared03.fact401 Shared00.fact925 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact160 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic29 _ _ _ Shared00.fact957 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact161 : TopologyByExample.BSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact1120 Shared00.fact927 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact162 : TopologyByExample.CSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact1133 Shared00.fact931 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact163 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact403 Shared00.fact941 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact164 : CompactSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact392 Shared00.fact936 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact165 : LocallyCompactSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact402 Shared00.fact956 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact166 : PrespectralSpace (sp30) :=
  propLogic31 _ _ _ Shared03.fact1140 Shared00.fact938 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact167 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic27 _ _ _ Shared03.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact168 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic27 _ _ _ Shared03.fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact169 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic27 _ _ _ Shared03.fact1184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact170 : ¬(Finite (sp30)) :=
  propLogic27 _ _ _ Shared03.fact1173 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact171 : ¬(Countable (sp30)) :=
  propLogic29 _ _ _ Shared00.fact944 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact172 : FirstCountableTopology (sp30) :=
  propLogic31 _ _ _ Shared03.fact1152 Shared00.fact951 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact173 : ¬(SecondCountableTopology (sp30)) :=
  propLogic29 _ _ _ Shared00.fact959 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact174 : ¬(BaireSpace (sp30)) :=
  propLogic29 _ _ _ Shared00.fact929 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact175 : T0Space (sp30) :=
  propLogic31 _ _ _ Shared03.fact450 Shared00.fact964 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact176 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic22 _ _ _ Shared01.fact1250 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact177 : ¬(T1Space (sp55)) :=
  propLogic17 _ _ _ Shared03.fact888 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic17 _ _ _ Shared03.fact878 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact179 : ¬(T2Space (sp55)) :=
  propLogic17 _ _ _ Shared03.fact890 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact180 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic17 _ _ _ Shared03.fact869 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact181 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic17 _ _ _ Shared03.fact877 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact182 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic17 _ _ _ Shared03.fact884 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact183 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic22 _ _ _ Shared00.fact1177 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact184 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic17 _ _ _ Shared03.fact871 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact185 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic22 _ _ _ Shared00.fact1179 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact186 : TopologyByExample.CSpace (sp55) :=
  propLogic87 _ _ _ Shared01.fact1241 Shared03.fact853 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact187 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic87 _ _ _ Shared01.fact1243 Shared03.fact864 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact188 : ¬(CompactSpace (sp55)) :=
  propLogic22 _ _ _ Shared00.fact1183 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact189 : LocallyCompactSpace (sp55) :=
  propLogic87 _ _ _ Shared01.fact1242 Shared03.fact863 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact190 : ¬(PrespectralSpace (sp55)) :=
  propLogic22 _ _ _ Shared00.fact1178 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact191 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic87 _ _ _ Shared02.fact868 Shared01.fact472 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact192 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic22 _ _ _ Shared00.fact1191 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact193 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic17 _ _ _ Shared03.fact895 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact194 : ¬(Finite (sp55)) :=
  propLogic17 _ _ _ Shared03.fact872 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact195 : ¬(Countable (sp55)) :=
  propLogic17 _ _ _ Shared03.fact867 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact196 : FirstCountableTopology (sp55) :=
  propLogic87 _ _ _ Shared02.fact833 Shared03.fact874 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact197 : ¬(SecondCountableTopology (sp55)) :=
  propLogic17 _ _ _ Shared03.fact882 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact198 : ¬(BaireSpace (sp55)) :=
  propLogic22 _ _ _ Shared01.fact1237 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact199 : T0Space (sp55) :=
  propLogic87 _ _ _ Shared02.fact855 Shared03.fact876 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp73)))
private theorem fact200 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic19 _ _ fact176 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition201 : Nonempty (sp55) := by
  have h408 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h408
  have h407 : Nonempty (sp55) := inferInstance
  exact h407
private theorem fact202 : ¬(T1Space (sp32)) :=
  have _h409 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h412 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact204 : ¬(T2Space (sp32)) :=
  have _h415 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact205 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic19 _ _ fact180 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact206 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic19 _ _ fact181 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic19 _ _ fact182 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact208 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic19 _ _ fact183 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic19 _ _ fact184 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic19 _ _ fact185 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact211 : TopologyByExample.CSpace (sp32) :=
  propLogic6 _ _ fact186 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact212 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic6 _ _ fact187 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact213 : CompactSpace (sp32) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact214 : LocallyCompactSpace (sp32) :=
  propLogic6 _ _ fact189 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact215 : ¬(PrespectralSpace (sp32)) :=
  propLogic19 _ _ fact190 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact216 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic6 _ _ fact191 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic19 _ _ fact192 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h444 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact219 : ¬(Finite (sp32)) :=
  propLogic19 _ _ fact194 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact220 : ¬(Countable (sp32)) :=
  propLogic19 _ _ fact195 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact221 : FirstCountableTopology (sp32) :=
  propLogic6 _ _ fact196 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact222 : ¬(SecondCountableTopology (sp32)) :=
  propLogic19 _ _ fact197 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact223 : ¬(BaireSpace (sp32)) :=
  propLogic19 _ _ fact198 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact224 : T0Space (sp32) :=
  propLogic6 _ _ fact199 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact226 : ¬(T1Space (sp11)) :=
  propLogic22 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic22 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact228 : ¬(T2Space (sp11)) :=
  propLogic22 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact229 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact946 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact230 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic17 _ _ _ fact229 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact231 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact969 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact232 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic17 _ _ _ fact231 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact233 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact961 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact234 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic17 _ _ _ fact233 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact235 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic22 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact236 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact957 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact237 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic17 _ _ _ fact236 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact238 : TopologyByExample.BSpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact1121 Shared00.fact927 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact239 : TopologyByExample.BSpace (sp11) :=
  propLogic87 _ _ _ Shared03.fact321 fact238 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact240 : TopologyByExample.CSpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact1134 Shared00.fact931 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact241 : TopologyByExample.CSpace (sp11) :=
  propLogic87 _ _ _ Shared03.fact322 fact240 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact242 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact1143 Shared00.fact941 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact243 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic87 _ _ _ Shared03.fact324 fact242 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact244 : ¬(CompactSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1138 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact245 : ¬(CompactSpace (sp11)) :=
  propLogic17 _ _ _ fact244 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact246 : LocallyCompactSpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact1127 Shared00.fact956 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact247 : LocallyCompactSpace (sp11) :=
  propLogic87 _ _ _ Shared03.fact323 fact246 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact248 : PrespectralSpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact1141 Shared00.fact938 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact249 : PrespectralSpace (sp11) :=
  propLogic87 _ _ _ Shared03.fact861 fact248 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact250 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic31 _ _ _ Shared02.fact1339 Shared00.fact934 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact251 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic87 _ _ _ Shared03.fact1396 fact250 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact252 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1158 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact253 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic17 _ _ _ fact252 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact254 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic22 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact255 : ¬(Finite (sp11)) :=
  propLogic22 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact256 : ¬(Countable (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1145 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact257 : ¬(Countable (sp11)) :=
  propLogic17 _ _ _ fact256 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact258 : FirstCountableTopology (sp36) :=
  propLogic31 _ _ _ Shared03.fact1153 Shared00.fact951 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact259 : FirstCountableTopology (sp11) :=
  propLogic87 _ _ _ Shared03.fact340 fact258 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact260 : ¬(SecondCountableTopology (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1162 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact261 : ¬(SecondCountableTopology (sp11)) :=
  propLogic17 _ _ _ fact260 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact262 : ¬(BaireSpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact929 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact263 : ¬(BaireSpace (sp11)) :=
  propLogic17 _ _ _ fact262 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact264 : T0Space (sp36) :=
  propLogic31 _ _ _ Shared03.fact1168 Shared00.fact964 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact265 : T0Space (sp11) :=
  propLogic87 _ _ _ Shared03.fact363 fact264 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact266 : TopologyByExample.TDSpace (sp36) :=
  propLogic31 _ _ _ Shared03.fact1169 Shared00.fact963 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact267 : ¬(T1Space (sp36)) :=
  propLogic29 _ _ _ Shared00.fact966 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact268 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact955 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact269 : ¬(T2Space (sp36)) :=
  propLogic29 _ _ _ Shared00.fact968 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact270 : AlexandrovDiscrete (sp36) :=
  propLogic31 _ _ _ Shared03.fact1118 Shared00.fact925 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic29 _ _ _ Shared00.fact973 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact272 : ¬(Finite (sp36)) :=
  propLogic27 _ _ _ Shared03.fact1137 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact273 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact274 : ¬(T1Space (sp29)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact275 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact276 : ¬(T2Space (sp29)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact277 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact946 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact278 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact279 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact961 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact280 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact281 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact957 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact282 : TopologyByExample.BSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact321 Shared00.fact927 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact283 : TopologyByExample.CSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact322 Shared00.fact931 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact284 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact324 Shared00.fact941 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact285 : CompactSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact394 Shared00.fact936 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact286 : LocallyCompactSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact323 Shared00.fact956 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact287 : PrespectralSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact861 Shared00.fact938 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact288 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact1396 Shared00.fact934 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact289 : TopologicalSpace.NoetherianSpace (sp29) :=
  propLogic31 _ _ _ Shared03.fact393 Shared00.fact933 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact291 : ¬(Finite (sp29)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact292 : ¬(Countable (sp29)) :=
  propLogic29 _ _ _ Shared00.fact944 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact293 : FirstCountableTopology (sp29) :=
  propLogic31 _ _ _ Shared03.fact340 Shared00.fact951 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact294 : ¬(SecondCountableTopology (sp29)) :=
  propLogic29 _ _ _ Shared00.fact959 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact295 : ¬(BaireSpace (sp29)) :=
  propLogic29 _ _ _ Shared00.fact929 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact296 : T0Space (sp29) :=
  propLogic31 _ _ _ Shared03.fact363 Shared00.fact964 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact297 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic27 _ _ _ Shared01.fact1250 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact298 : ¬(T1Space (sp22)) :=
  propLogic29 _ _ _ Shared00.fact912 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact299 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact300 : ¬(T2Space (sp22)) :=
  propLogic29 _ _ _ Shared00.fact914 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact301 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact892 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact302 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact915 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact303 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact905 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact304 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic27 _ _ _ Shared00.fact1177 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact305 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic29 _ _ _ Shared01.fact1606 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact306 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic27 _ _ _ Shared00.fact1179 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact307 : TopologyByExample.CSpace (sp22) :=
  propLogic31 _ _ _ Shared01.fact1241 Shared01.fact1588 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact308 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic31 _ _ _ Shared01.fact1243 Shared01.fact1598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact309 : ¬(CompactSpace (sp22)) :=
  propLogic27 _ _ _ Shared00.fact1183 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact310 : LocallyCompactSpace (sp22) :=
  propLogic31 _ _ _ Shared01.fact1242 Shared01.fact1604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact311 : ¬(PrespectralSpace (sp22)) :=
  propLogic27 _ _ _ Shared00.fact1178 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact312 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic29 _ _ _ Shared01.fact1591 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition313 : Nonempty (sp75) := by
  have h637 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h638 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h637
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h638
  have h636 : Nonempty (sp75) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h637
    let h_nonempty := h638
    exact (inferInstance))
  exact h636
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition314 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h640 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h640
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h639 : Nonempty (sp75) := condition313
  have _h641 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition314
  propLogic28 _ _ _ Shared03.fact470 («conditional_rule.product-noetherian» (X := (sp75)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact316 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic29 _ _ _ fact315 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic29 _ _ _ Shared00.fact923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact318 : ¬(Finite (sp50)) :=
  have _h648 : Nonempty (sp75) := condition313
  have _h649 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition314
  propLogic28 _ _ _ Shared03.fact481 («conditional_rule.product-finite» (X := (sp75)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact319 : ¬(Finite (sp22)) :=
  propLogic29 _ _ _ fact318 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact320 : ¬(Countable (sp22)) :=
  propLogic27 _ _ _ Shared00.fact1176 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact321 : FirstCountableTopology (sp22) :=
  propLogic31 _ _ _ Shared02.fact833 Shared01.fact1602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact322 : SecondCountableTopology (sp22) :=
  propLogic31 _ _ _ Shared02.fact832 Shared01.fact1609 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact323 : ¬(BaireSpace (sp22)) :=
  propLogic27 _ _ _ Shared01.fact1237 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact324 : T0Space (sp22) :=
  propLogic31 _ _ _ Shared02.fact855 Shared01.fact1612 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp50)))
private theorem fact325 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic19 _ _ fact297 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition326 : Nonempty (sp22) := by
  have h666 : Nonempty TopologyByExample.RealScottSpace := condition55
  let : Nonempty TopologyByExample.RealScottSpace := h666
  have h665 : Nonempty (sp22) := inferInstance
  exact h665
private theorem fact327 : ¬(T1Space (sp9)) :=
  have _h667 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact328 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h670 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact329 : ¬(T2Space (sp9)) :=
  have _h673 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact330 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic19 _ _ fact301 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact331 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic19 _ _ fact302 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact332 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic19 _ _ fact303 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact333 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic19 _ _ fact304 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact334 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic19 _ _ fact305 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact335 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic19 _ _ fact306 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact336 : TopologyByExample.CSpace (sp9) :=
  propLogic6 _ _ fact307 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact337 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic6 _ _ fact308 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact338 : CompactSpace (sp9) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact339 : LocallyCompactSpace (sp9) :=
  propLogic6 _ _ fact310 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact340 : ¬(PrespectralSpace (sp9)) :=
  propLogic19 _ _ fact311 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact341 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic19 _ _ fact312 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact342 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic19 _ _ fact316 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h702 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact344 : ¬(Finite (sp9)) :=
  propLogic19 _ _ fact319 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact345 : ¬(Countable (sp9)) :=
  propLogic19 _ _ fact320 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact346 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ fact321 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact347 : SecondCountableTopology (sp9) :=
  propLogic6 _ _ fact322 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact348 : ¬(BaireSpace (sp9)) :=
  propLogic19 _ _ fact323 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact349 : T0Space (sp9) :=
  propLogic6 _ _ fact324 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact350 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact351 : ¬(T1Space (sp34)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact352 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact353 : ¬(T2Space (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact354 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact991 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact355 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact1005 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact356 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact999 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact357 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact358 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact997 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact359 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact981 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact360 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact984 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact361 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic31 _ _ _ Shared03.fact324 Shared01.fact989 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact362 : CompactSpace (sp34) :=
  propLogic31 _ _ _ Shared03.fact394 Shared01.fact986 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact363 : LocallyCompactSpace (sp34) :=
  propLogic31 _ _ _ Shared03.fact323 Shared01.fact995 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact364 : PrespectralSpace (sp34) :=
  propLogic31 _ _ _ Shared03.fact861 Shared01.fact988 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact365 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact985 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact366 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact996 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact367 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact368 : ¬(Finite (sp34)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact369 : ¬(Countable (sp34)) :=
  propLogic29 _ _ _ Shared01.fact990 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact370 : FirstCountableTopology (sp34) :=
  propLogic31 _ _ _ Shared03.fact340 Shared01.fact993 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact371 : SecondCountableTopology (sp34) :=
  propLogic31 _ _ _ Shared03.fact339 Shared01.fact998 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact372 : ¬(BaireSpace (sp34)) :=
  propLogic29 _ _ _ Shared01.fact983 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact373 : T0Space (sp34) :=
  propLogic31 _ _ _ Shared03.fact363 Shared01.fact1001 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact374 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact375 : ¬(T1Space (sp42)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact376 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact377 : ¬(T2Space (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact378 : TopologyByExample.DSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact332 Shared02.fact972 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact379 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact985 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact380 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact980 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact381 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact382 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact978 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact383 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact964 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact384 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact966 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact385 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact324 Shared02.fact970 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact386 : CompactSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact394 Shared02.fact968 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact387 : LocallyCompactSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact323 Shared02.fact976 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact388 : PrespectralSpace (sp42) :=
  propLogic31 _ _ _ Shared03.fact861 Shared02.fact969 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact389 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact967 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact390 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact977 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact392 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact393 : ¬(Countable (sp42)) :=
  propLogic29 _ _ _ Shared02.fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact394 : FirstCountableTopology (sp42) :=
  propLogic31 _ _ _ Shared03.fact340 Shared02.fact974 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact395 : SecondCountableTopology (sp42) :=
  propLogic31 _ _ _ Shared03.fact339 Shared02.fact979 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact396 : ¬(BaireSpace (sp42)) :=
  propLogic29 _ _ _ Shared02.fact965 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact397 : T0Space (sp42) :=
  propLogic31 _ _ _ Shared03.fact363 Shared02.fact982 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp70)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic6 _ _ Shared02.fact970 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact399 : CompactSpace (sp46) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact400 : LocallyCompactSpace (sp46) :=
  propLogic6 _ _ Shared02.fact976 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact401 : PrespectralSpace (sp46) :=
  propLogic6 _ _ Shared02.fact969 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact403 : ¬(T1Space (sp47)) :=
  propLogic22 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic22 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact405 : ¬(T2Space (sp47)) :=
  propLogic22 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact406 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1480 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact407 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1488 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact408 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1486 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact409 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic22 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact410 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1484 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact411 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1471 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact412 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1473 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact413 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic87 _ _ _ Shared03.fact324 Shared02.fact1478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact414 : ¬(CompactSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1476 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact415 : LocallyCompactSpace (sp47) :=
  propLogic87 _ _ _ Shared03.fact323 Shared02.fact1482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact416 : PrespectralSpace (sp47) :=
  propLogic87 _ _ _ Shared03.fact861 Shared02.fact1477 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact417 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic87 _ _ _ Shared03.fact1396 Shared02.fact1475 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1483 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic22 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact420 : ¬(Finite (sp47)) :=
  propLogic22 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact421 : ¬(Countable (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1479 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact422 : FirstCountableTopology (sp47) :=
  propLogic87 _ _ _ Shared03.fact340 Shared02.fact1481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact423 : SecondCountableTopology (sp47) :=
  propLogic87 _ _ _ Shared03.fact339 Shared02.fact1485 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact424 : ¬(BaireSpace (sp47)) :=
  propLogic17 _ _ _ Shared02.fact1472 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact425 : T0Space (sp47) :=
  propLogic87 _ _ _ Shared03.fact363 Shared02.fact1487 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))
private theorem fact426 : TopologyByExample.TDSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1053 Shared03.fact252 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact427 : ¬(T1Space (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact428 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact429 : ¬(T2Space (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact430 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact431 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact432 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact433 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic22 _ _ _ Shared02.fact1055 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact434 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact1081 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact435 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact1057 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact436 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact1056 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact437 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1069 Shared03.fact215 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact438 : CompactSpace (sp74) :=
  propLogic87 _ _ _ Shared00.fact22 Shared03.fact397 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact439 : LocallyCompactSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1075 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : PrespectralSpace (sp74) :=
  propLogic87 _ _ _ Shared02.fact1067 Shared03.fact982 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic87 _ _ _ Shared00.fact20 Shared03.fact1421 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact442 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact1079 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : ¬(Finite (sp74)) :=
  propLogic22 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact445 : ¬(Countable (sp74)) :=
  propLogic22 _ _ _ Shared02.fact1071 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact446 : FirstCountableTopology (sp74) :=
  propLogic87 _ _ _ Shared02.fact1073 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact447 : SecondCountableTopology (sp74) :=
  propLogic87 _ _ _ Shared02.fact1078 Shared03.fact244 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact448 : ¬(BaireSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact449 : T0Space (sp74) :=
  propLogic87 _ _ _ Shared02.fact1077 Shared03.fact247 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact450 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1466 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact451 : ¬(T1Space (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1468 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact452 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1462 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact453 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1469 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact454 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic32 _ _ _ Shared01.fact1600 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact455 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic32 _ _ _ Shared01.fact1614 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact456 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic32 _ _ _ Shared01.fact1611 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact457 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1452 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact458 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic32 _ _ _ Shared01.fact1607 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact459 : TopologyByExample.BSpace (sp0) :=
  propLogic83 _ _ _ Shared02.fact1453 Shared01.fact1584 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact460 : TopologyByExample.CSpace (sp0) :=
  propLogic83 _ _ _ Shared02.fact1454 Shared01.fact1589 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact461 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic83 _ _ _ Shared02.fact1458 Shared01.fact1599 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact462 : ¬(CompactSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1456 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact463 : LocallyCompactSpace (sp0) :=
  propLogic83 _ _ _ Shared02.fact1463 Shared01.fact1605 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact464 : PrespectralSpace (sp0) :=
  propLogic83 _ _ _ Shared02.fact1457 Shared01.fact1597 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact465 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic32 _ _ _ Shared01.fact1592 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact466 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1464 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact467 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1470 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact468 : ¬(Finite (sp0)) :=
  propLogic28 _ _ _ Shared02.fact1460 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact469 : Countable (sp25) :=
  propLogic31 _ _ _ Shared03.fact243 Shared00.fact890 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact470 : Countable (sp0) :=
  propLogic83 _ _ _ Shared02.fact1459 fact469 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact471 : FirstCountableTopology (sp0) :=
  propLogic83 _ _ _ Shared02.fact1461 Shared01.fact1603 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact472 : SecondCountableTopology (sp0) :=
  propLogic83 _ _ _ Shared02.fact1465 Shared01.fact1610 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact473 : ¬(BaireSpace (sp0)) :=
  propLogic32 _ _ _ Shared01.fact1585 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact474 : T0Space (sp0) :=
  propLogic83 _ _ _ Shared02.fact1467 Shared01.fact1613 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp25)))
private theorem fact475 : TopologyByExample.TDSpace (sp25) :=
  propLogic31 _ _ _ Shared03.fact252 Shared00.fact909 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact476 : TopologyByExample.TDSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1059 fact475 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact477 : ¬(T1Space (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact478 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact479 : ¬(T2Space (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact480 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic17 _ _ _ Shared01.fact1600 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic17 _ _ _ Shared01.fact1614 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact482 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic17 _ _ _ Shared01.fact1611 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact483 : AlexandrovDiscrete (sp50) :=
  propLogic30 _ _ _ Shared03.fact461 Shared03.fact897 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp75)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact484 : AlexandrovDiscrete (sp25) :=
  propLogic31 _ _ _ Shared03.fact213 fact483 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact485 : AlexandrovDiscrete (sp6) :=
  propLogic87 _ _ _ Shared03.fact1019 fact484 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact486 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic17 _ _ _ Shared01.fact1607 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact487 : TopologyByExample.BSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1020 Shared01.fact1584 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact488 : TopologyByExample.CSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1021 Shared01.fact1589 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact489 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1032 Shared01.fact1599 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact490 : ¬(CompactSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact491 : LocallyCompactSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1031 Shared01.fact1605 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact492 : PrespectralSpace (sp6) :=
  propLogic87 _ _ _ Shared03.fact1028 Shared01.fact1597 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact493 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic17 _ _ _ Shared01.fact1592 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact496 : ¬(Finite (sp6)) :=
  propLogic22 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact497 : Countable (sp6) :=
  propLogic87 _ _ _ Shared03.fact1034 fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact498 : FirstCountableTopology (sp6) :=
  propLogic87 _ _ _ Shared03.fact1041 Shared01.fact1603 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact499 : SecondCountableTopology (sp6) :=
  propLogic87 _ _ _ Shared03.fact1053 Shared01.fact1610 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact500 : ¬(BaireSpace (sp6)) :=
  propLogic17 _ _ _ Shared01.fact1585 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact501 : T0Space (sp6) :=
  propLogic87 _ _ _ Shared03.fact1056 Shared01.fact1613 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp25)))
private theorem fact502 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact503 : ¬(T1Space (sp5)) :=
  propLogic22 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact504 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact505 : ¬(T2Space (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact506 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1600 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact507 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1614 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact508 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1611 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact509 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic22 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact510 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1607 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact511 : TopologyByExample.BSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact321 Shared01.fact1584 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact512 : TopologyByExample.CSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact322 Shared01.fact1589 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact513 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact324 Shared01.fact1599 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact514 : CompactSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact394 Shared01.fact1594 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact515 : LocallyCompactSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact323 Shared01.fact1605 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact516 : PrespectralSpace (sp5) :=
  propLogic87 _ _ _ Shared03.fact861 Shared01.fact1597 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact517 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1592 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic29 _ _ _ fact315 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ _ fact518 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact521 : ¬(Finite (sp5)) :=
  propLogic22 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact522 : Countable (sp5) :=
  propLogic87 _ _ _ Shared03.fact338 fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact523 : FirstCountableTopology (sp5) :=
  propLogic87 _ _ _ Shared03.fact340 Shared01.fact1603 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact524 : SecondCountableTopology (sp5) :=
  propLogic87 _ _ _ Shared03.fact339 Shared01.fact1610 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact525 : ¬(BaireSpace (sp5)) :=
  propLogic17 _ _ _ Shared01.fact1585 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact526 : T0Space (sp5) :=
  propLogic87 _ _ _ Shared03.fact363 Shared01.fact1613 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact527 : ¬(T1Space (sp25)) :=
  propLogic27 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact528 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic27 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact529 : ¬(T2Space (sp25)) :=
  propLogic27 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact530 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic27 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact531 : ¬(Finite (sp25)) :=
  propLogic27 _ _ _ Shared02.fact1108 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp50)))
private theorem fact532 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(T1Space (sp40)) :=
  propLogic27 _ _ _ Shared03.fact488 («conditional_rule.sum-t1» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact484 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : ¬(T2Space (sp40)) :=
  propLogic27 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact483 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact486 («conditional_rule.sum-sober» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic29 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact475 Shared03.fact325 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : CompactSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact466 Shared03.fact945 («conditional_rule.sum-compact» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : LocallyCompactSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact474 Shared03.fact954 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : PrespectralSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact467 Shared03.fact946 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic31 _ _ _ Shared03.fact465 Shared03.fact944 («conditional_rule.sum-coherent» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact470 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : ¬(Finite (sp40)) :=
  propLogic27 _ _ _ Shared03.fact481 («conditional_rule.sum-finite» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : Countable (sp40) :=
  propLogic31 _ _ _ Shared03.fact478 Shared03.fact947 («conditional_rule.sum-countable» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : FirstCountableTopology (sp40) :=
  propLogic31 _ _ _ Shared03.fact482 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : SecondCountableTopology (sp40) :=
  propLogic31 _ _ _ Shared03.fact477 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact554 : ¬(BaireSpace (sp40)) :=
  propLogic29 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact555 : T0Space (sp40) :=
  propLogic31 _ _ _ Shared03.fact476 Shared03.fact364 («conditional_rule.sum-t0» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : TopologyByExample.TDSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact1639 Shared03.fact487 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact557 : ¬(T1Space (sp69)) :=
  propLogic32 _ _ _ Shared03.fact488 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact558 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact484 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact559 : ¬(T2Space (sp69)) :=
  propLogic32 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact560 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact483 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact486 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact563 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact567 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact60 Shared03.fact475 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact568 : CompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact54 Shared03.fact466 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact569 : LocallyCompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact59 Shared03.fact474 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact570 : PrespectralSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact57 Shared03.fact467 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact571 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic83 _ _ _ Shared02.fact771 Shared03.fact465 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact470 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact574 : ¬(Finite (sp69)) :=
  propLogic32 _ _ _ Shared03.fact481 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact575 : Countable (sp69) :=
  propLogic83 _ _ _ Shared03.fact62 Shared03.fact478 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact576 : FirstCountableTopology (sp69) :=
  propLogic83 _ _ _ Shared03.fact51 Shared03.fact482 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact577 : SecondCountableTopology (sp69) :=
  propLogic83 _ _ _ Shared03.fact50 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact578 : ¬(BaireSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact579 : T0Space (sp69) :=
  propLogic83 _ _ _ Shared03.fact72 Shared03.fact476 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp75)))
private theorem fact580 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact581 : ¬(T1Space (sp33)) :=
  propLogic22 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic22 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact583 : ¬(T2Space (sp33)) :=
  propLogic22 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact584 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact585 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic17 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic17 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact486 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic17 _ _ _ fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic22 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact591 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact592 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic17 _ _ _ fact591 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact593 : TopologyByExample.BSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1416 Shared03.fact462 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact594 : TopologyByExample.BSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact321 fact593 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact595 : TopologyByExample.CSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1419 Shared03.fact464 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact596 : TopologyByExample.CSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact322 fact595 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact597 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact215 Shared03.fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact598 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact324 fact597 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact599 : CompactSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact397 Shared03.fact466 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact600 : CompactSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact394 fact599 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact601 : LocallyCompactSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact214 Shared03.fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact602 : LocallyCompactSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact323 fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact603 : PrespectralSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact982 Shared03.fact467 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact604 : PrespectralSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact861 fact603 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact605 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact1421 Shared03.fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact606 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic87 _ _ _ Shared03.fact1396 fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact470 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic17 _ _ _ fact607 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic22 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact610 : ¬(Finite (sp33)) :=
  propLogic22 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact611 : Countable (sp60) :=
  propLogic87 _ _ _ Shared03.fact243 Shared03.fact478 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact612 : Countable (sp33) :=
  propLogic87 _ _ _ Shared03.fact338 fact611 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact613 : FirstCountableTopology (sp60) :=
  propLogic87 _ _ _ Shared03.fact232 Shared03.fact482 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact614 : FirstCountableTopology (sp33) :=
  propLogic87 _ _ _ Shared03.fact340 fact613 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact615 : SecondCountableTopology (sp60) :=
  propLogic87 _ _ _ Shared03.fact244 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact616 : SecondCountableTopology (sp33) :=
  propLogic87 _ _ _ Shared03.fact339 fact615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact617 : ¬(BaireSpace (sp60)) :=
  propLogic22 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact618 : ¬(BaireSpace (sp33)) :=
  propLogic17 _ _ _ fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact619 : T0Space (sp60) :=
  propLogic87 _ _ _ Shared03.fact247 Shared03.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact620 : T0Space (sp33) :=
  propLogic87 _ _ _ Shared03.fact363 fact619 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact621 : TopologyByExample.TDSpace (sp60) :=
  propLogic87 _ _ _ Shared03.fact252 Shared03.fact487 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact622 : ¬(T1Space (sp60)) :=
  propLogic17 _ _ _ Shared03.fact488 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact623 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact484 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact624 : ¬(T2Space (sp60)) :=
  propLogic17 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact625 : AlexandrovDiscrete (sp60) :=
  propLogic87 _ _ _ Shared03.fact213 Shared03.fact461 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic17 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact627 : ¬(Finite (sp60)) :=
  propLogic17 _ _ _ Shared03.fact481 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp75)))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic17 _ _ _ Shared02.fact1278 («conditional_rule.sum-t-d» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact629 : ¬(T1Space (sp37)) :=
  propLogic17 _ _ _ Shared02.fact1281 («conditional_rule.sum-t1» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic17 _ _ _ Shared02.fact1275 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact631 : ¬(TopologyByExample.ClosedRetracts (sp76)) :=
  have h1281 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1281
  (by
    let X := ℝ
    let h_uncountable := h1281
    exact (TopologyByExample.CocountableTopology.not_closedRetracts))
private theorem fact632 : ¬(T2Space (sp76)) :=
  propLogic1 _ _ fact631 (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (sp76)))
private theorem fact633 : ¬(T2Space (sp37)) :=
  propLogic22 _ _ _ fact632 («conditional_rule.sum-t2» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact634 : T1Space (sp76) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
private theorem fact635 : TopologyByExample.DSpace (sp76) :=
  propLogic7 _ _ fact634 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp76)))
private theorem fact636 : TopologyByExample.DSpace (sp37) :=
  propLogic87 _ _ _ fact635 Shared02.fact1272 («conditional_rule.sum-d-space» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact637 : TopologyByExample.AnticompactSpace (sp76) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
private theorem fact638 : TopologyByExample.KCSpace (sp76) :=
  propLogic51 _ _ _ fact637 fact634 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (sp76)))
private theorem fact639 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic5 _ _ fact638 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp76)))
private theorem fact640 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic87 _ _ _ fact639 Shared02.fact1285 («conditional_rule.sum-well-filtered» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact641 : ¬(TopologyByExample.SoberSpace (sp76)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic22 _ _ _ fact641 («conditional_rule.sum-sober» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact643 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp76)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
private theorem fact644 : ¬(DiscreteTopology (sp76)) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (sp76)))
private theorem fact645 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic46 _ _ _ fact634 fact644 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (sp76)))
private theorem fact646 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic22 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact647 : TopologyByExample.TDSpace (sp76) :=
  propLogic7 _ _ fact634 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp76)))
private theorem fact648 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic8 _ _ _ fact647 fact645 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp76)))
private theorem fact649 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic22 _ _ _ fact648 («conditional_rule.sum-scott» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact650 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic70 _ _ _ fact635 fact641 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (sp76)))
private theorem fact651 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic3 _ _ fact650 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp76)))
private theorem fact652 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic22 _ _ _ fact651 («conditional_rule.sum-b-space» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact653 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic22 _ _ _ fact650 («conditional_rule.sum-c-space» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact654 : T0Space (sp76) :=
  propLogic7 _ _ fact634 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (sp76)))
private theorem fact655 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic124 _ _ _ _ fact654 fact639 fact641 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (sp76)))
private theorem fact656 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic22 _ _ _ fact655 («conditional_rule.sum-core-compact» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact657 : ¬(TopologyByExample.CoverGames.SigmaRelative (sp76)) :=
  have h1328 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1328
  (by
    let X := ℝ
    let h_uncountable := h1328
    exact (TopologyByExample.CoverGames.not_sigma_cocountable))
private theorem fact658 : ¬(SigmaCompactSpace (sp76)) :=
  propLogic3 _ _ fact657 (fun _ ↦ «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X := (sp76)))
private theorem fact659 : ¬(CompactSpace (sp76)) :=
  propLogic3 _ _ fact658 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (sp76)))
private theorem fact660 : ¬(CompactSpace (sp37)) :=
  propLogic22 _ _ _ fact659 («conditional_rule.sum-compact» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact661 : LindelofSpace (sp76) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.lindelofSpace))
private theorem fact662 : ¬(WeaklyLocallyCompactSpace (sp76)) :=
  propLogic47 _ _ _ fact661 fact658 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (sp76)))
private theorem fact663 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic3 _ _ fact662 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (sp76)))
private theorem fact664 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic22 _ _ _ fact663 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact665 : ¬(TopologyByExample.CountableDimensionalSpace (sp76)) :=
  have h1343 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1343
  (by
    let X := ℝ
    let h_uncountable := h1343
    exact (TopologyByExample.CocountableTopology.not_countableDimensional))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic1 _ _ fact665 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (sp76)))
private theorem fact667 : ¬(PrespectralSpace (sp76)) :=
  propLogic0 _ _ _ fact638 fact666 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp76)))
private theorem fact668 : ¬(PrespectralSpace (sp37)) :=
  propLogic22 _ _ _ fact667 («conditional_rule.sum-compact-open-basis» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact669 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic17 _ _ _ Shared02.fact1269 («conditional_rule.sum-coherent» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact670 : ¬(Finite (sp76)) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (sp76)))
private theorem fact671 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic43 _ _ _ fact638 fact670 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (sp76)))
private theorem fact672 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic22 _ _ _ fact671 («conditional_rule.sum-noetherian» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact673 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic22 _ _ _ fact666 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact674 : ¬(Finite (sp37)) :=
  propLogic22 _ _ _ fact670 («conditional_rule.sum-finite» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact675 : ¬(TopologicalSpace.SeparableSpace (sp76)) :=
  have h1362 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1362
  (by
    let X := ℝ
    let h_uncountable := h1362
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
private theorem fact676 : ¬(Countable (sp76)) :=
  propLogic3 _ _ fact675 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (sp76)))
private theorem fact677 : ¬(Countable (sp37)) :=
  propLogic22 _ _ _ fact676 («conditional_rule.sum-countable» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact678 : TopologyByExample.SequentiallyDiscreteSpace (sp76) :=
  propLogic51 _ _ _ fact637 fact634 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (sp76)))
private theorem fact679 : ¬(FrechetUrysohnSpace (sp76)) :=
  propLogic8 _ _ _ fact678 fact644 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (sp76)))
private theorem fact680 : ¬(FirstCountableTopology (sp76)) :=
  propLogic3 _ _ fact679 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (sp76)))
private theorem fact681 : ¬(FirstCountableTopology (sp37)) :=
  propLogic22 _ _ _ fact680 («conditional_rule.sum-first-countable» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact682 : ¬(SecondCountableTopology (sp76)) :=
  propLogic3 _ _ fact675 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (sp76)))
private theorem fact683 : ¬(SecondCountableTopology (sp37)) :=
  propLogic22 _ _ _ fact682 («conditional_rule.sum-second-countable» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact684 : BaireSpace (sp76) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
private theorem fact685 : BaireSpace (sp37) :=
  propLogic87 _ _ _ fact684 Shared02.fact1268 («conditional_rule.sum-baire» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact686 : T0Space (sp37) :=
  propLogic87 _ _ _ fact654 Shared02.fact1279 («conditional_rule.sum-t0» (X := (sp76)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact687 : TopologyByExample.TDSpace (sp66) :=
  propLogic87 _ _ _ Shared03.fact781 fact647 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact688 : TopologyByExample.TDSpace (sp39) :=
  propLogic6 _ _ fact687 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition689 : Nonempty TopologyByExample.Telophase := by
  have h1387 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition690 : Nonempty (sp66) := by
  have h1388 : Nonempty TopologyByExample.Telophase := condition689
  let : Nonempty TopologyByExample.Telophase := h1388
  have h1386 : Nonempty (sp66) := inferInstance
  exact h1386
private theorem fact691 : ¬(T1Space (sp39)) :=
  have _h1389 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact692 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h1392 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact693 : ¬(T2Space (sp39)) :=
  have _h1395 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact694 : TopologyByExample.DSpace (sp66) :=
  propLogic87 _ _ _ Shared03.fact777 fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact695 : TopologyByExample.DSpace (sp39) :=
  propLogic6 _ _ fact694 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact696 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic87 _ _ _ Shared03.fact1725 fact639 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact697 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic6 _ _ fact696 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact698 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic17 _ _ _ fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact699 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic19 _ _ fact698 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact700 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic17 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact701 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic18 _ _ fact700 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic17 _ _ _ fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic25 _ _ _ fact702 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic17 _ _ _ fact651 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic19 _ _ fact704 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic17 _ _ _ fact650 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact707 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic19 _ _ fact706 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact708 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic17 _ _ _ fact655 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact709 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic19 _ _ fact708 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact710 : ¬(CompactSpace (sp66)) :=
  propLogic17 _ _ _ fact659 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact711 : ¬(CompactSpace (sp39)) :=
  propLogic19 _ _ fact710 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact712 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic17 _ _ _ fact663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact713 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic19 _ _ fact712 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact714 : ¬(PrespectralSpace (sp66)) :=
  propLogic17 _ _ _ fact667 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact715 : ¬(PrespectralSpace (sp39)) :=
  propLogic19 _ _ fact714 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact716 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact1242 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact717 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic19 _ _ fact716 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact718 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic17 _ _ _ fact671 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic19 _ _ fact718 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h1450 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact721 : ¬(Finite (sp66)) :=
  propLogic17 _ _ _ fact670 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact722 : ¬(Finite (sp39)) :=
  propLogic19 _ _ fact721 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact723 : ¬(Countable (sp66)) :=
  propLogic17 _ _ _ fact676 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact724 : ¬(Countable (sp39)) :=
  propLogic19 _ _ fact723 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact725 : ¬(FirstCountableTopology (sp66)) :=
  propLogic17 _ _ _ fact680 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact726 : ¬(FirstCountableTopology (sp39)) :=
  propLogic19 _ _ fact725 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact727 : ¬(SecondCountableTopology (sp66)) :=
  propLogic17 _ _ _ fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact728 : ¬(SecondCountableTopology (sp39)) :=
  propLogic19 _ _ fact727 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact729 : BaireSpace (sp39) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact730 : T0Space (sp66) :=
  propLogic87 _ _ _ Shared03.fact785 fact654 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact731 : T0Space (sp39) :=
  propLogic6 _ _ fact730 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact732 : T1Space (sp66) :=
  propLogic87 _ _ _ Shared03.fact776 fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact733 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic22 _ _ _ Shared03.fact1721 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact734 : ¬(T2Space (sp66)) :=
  propLogic17 _ _ _ fact632 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic17 _ _ _ fact666 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact736 : BaireSpace (sp66) :=
  propLogic87 _ _ _ Shared03.fact1717 fact684 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp76)))
private theorem fact737 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic19 _ _ fact628 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition738 : Nonempty (sp76) := by
  have h1489 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h1489
  have h1488 : Nonempty (sp76) := (by
    let X := ℝ
    let h_uncountable := h1489
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h1488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition739 : Nonempty (sp37) := by
  have h1490 : Nonempty (sp76) := condition738
  let : Nonempty (sp76) := h1490
  have h1487 : Nonempty (sp37) := inferInstance
  exact h1487
private theorem fact740 : ¬(T1Space (sp13)) :=
  have _h1491 : Nonempty (sp37) := condition739
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact741 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1494 : Nonempty (sp37) := condition739
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact742 : ¬(T2Space (sp13)) :=
  have _h1497 : Nonempty (sp37) := condition739
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact743 : TopologyByExample.DSpace (sp13) :=
  propLogic6 _ _ fact636 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact744 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic6 _ _ fact640 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact745 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic19 _ _ fact642 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact746 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic19 _ _ fact646 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact747 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic19 _ _ fact649 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact748 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic19 _ _ fact652 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact749 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic19 _ _ fact653 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact750 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic19 _ _ fact656 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact751 : CompactSpace (sp13) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact752 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic19 _ _ fact664 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact753 : ¬(PrespectralSpace (sp13)) :=
  propLogic19 _ _ fact668 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact754 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic19 _ _ fact669 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact755 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic19 _ _ fact672 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact756 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1526 : Nonempty (sp37) := condition739
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact757 : ¬(Finite (sp13)) :=
  propLogic19 _ _ fact674 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact758 : ¬(Countable (sp13)) :=
  propLogic19 _ _ fact677 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact759 : ¬(FirstCountableTopology (sp13)) :=
  propLogic19 _ _ fact681 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact760 : ¬(SecondCountableTopology (sp13)) :=
  propLogic19 _ _ fact683 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact761 : BaireSpace (sp13) :=
  propLogic6 _ _ fact685 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact762 : T0Space (sp13) :=
  propLogic6 _ _ fact686 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact763 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ fact687 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact764 : ¬(T1Space (sp41)) :=
  have _h1543 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact765 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h1546 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact766 : ¬(T2Space (sp41)) :=
  have _h1549 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact767 : TopologyByExample.DSpace (sp41) :=
  propLogic6 _ _ fact694 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact768 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic6 _ _ fact696 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact769 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic19 _ _ fact698 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact770 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic19 _ _ fact700 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact771 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic19 _ _ fact702 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact772 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic19 _ _ fact704 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact773 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic19 _ _ fact706 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact774 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic19 _ _ fact708 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact775 : CompactSpace (sp41) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact776 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic19 _ _ fact712 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact777 : ¬(PrespectralSpace (sp41)) :=
  propLogic19 _ _ fact714 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact778 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic19 _ _ fact716 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact779 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic19 _ _ fact718 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact780 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h1578 : Nonempty (sp66) := condition690
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact781 : ¬(Finite (sp41)) :=
  propLogic19 _ _ fact721 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact782 : ¬(Countable (sp41)) :=
  propLogic19 _ _ fact723 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact783 : ¬(FirstCountableTopology (sp41)) :=
  propLogic19 _ _ fact725 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact784 : ¬(SecondCountableTopology (sp41)) :=
  propLogic19 _ _ fact727 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact785 : BaireSpace (sp41) :=
  propLogic6 _ _ fact736 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact786 : T0Space (sp41) :=
  propLogic6 _ _ fact730 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact787 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic22 _ _ _ Shared03.fact1205 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact788 : ¬(T1Space (sp62)) :=
  propLogic22 _ _ _ Shared02.fact1280 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact789 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic22 _ _ _ Shared02.fact1274 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact790 : ¬(T2Space (sp62)) :=
  propLogic17 _ _ _ fact632 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact791 : TopologyByExample.DSpace (sp62) :=
  propLogic87 _ _ _ Shared03.fact1198 fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact792 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic87 _ _ _ Shared03.fact1190 fact639 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact793 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic17 _ _ _ fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact794 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic17 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact795 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic17 _ _ _ fact648 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact796 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic17 _ _ _ fact651 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact797 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic17 _ _ _ fact650 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact798 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic17 _ _ _ fact655 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact799 : ¬(CompactSpace (sp62)) :=
  propLogic17 _ _ _ fact659 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact800 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic17 _ _ _ fact663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact801 : ¬(PrespectralSpace (sp62)) :=
  propLogic17 _ _ _ fact667 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact802 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic7 _ _ fact638 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp76)))
private theorem fact803 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic87 _ _ _ Shared00.fact1222 fact802 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact804 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic17 _ _ _ fact671 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact805 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic17 _ _ _ fact666 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact806 : ¬(Finite (sp62)) :=
  propLogic17 _ _ _ fact670 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact807 : ¬(Countable (sp62)) :=
  propLogic17 _ _ _ fact676 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact808 : ¬(FirstCountableTopology (sp62)) :=
  propLogic17 _ _ _ fact680 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact809 : ¬(SecondCountableTopology (sp62)) :=
  propLogic17 _ _ _ fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact810 : BaireSpace (sp62) :=
  propLogic87 _ _ _ Shared00.fact1221 fact684 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact811 : T0Space (sp62) :=
  propLogic87 _ _ _ Shared03.fact1197 fact654 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp76)))
private theorem fact812 : TopologyByExample.TDSpace (sp65) :=
  propLogic14 _ _ fact647 («conditional_rule.closed-extension-t-d» (X := (sp76)))
private theorem fact813 : ¬(T1Space (sp65)) :=
  have _h1645 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp76)))
private theorem fact814 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1648 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp76)))
private theorem fact815 : ¬(T2Space (sp65)) :=
  have _h1651 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp76)))
private theorem fact816 : TopologyByExample.DSpace (sp65) :=
  propLogic14 _ _ fact635 («conditional_rule.closed-extension-d-space» (X := (sp76)))
private theorem fact817 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic14 _ _ fact639 («conditional_rule.closed-extension-well-filtered» (X := (sp76)))
private theorem fact818 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic12 _ _ fact641 («conditional_rule.closed-extension-sober» (X := (sp76)))
private theorem fact819 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic11 _ _ fact645 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp76)))
private theorem fact820 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic95 _ _ _ fact648 («conditional_rule.closed-extension-scott» (X := (sp76)))
private theorem fact821 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic12 _ _ fact651 («conditional_rule.closed-extension-b-space» (X := (sp76)))
private theorem fact822 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic12 _ _ fact650 («conditional_rule.closed-extension-c-space» (X := (sp76)))
private theorem fact823 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic12 _ _ fact655 («conditional_rule.closed-extension-core-compact» (X := (sp76)))
private theorem fact824 : ¬(CompactSpace (sp65)) :=
  propLogic12 _ _ fact659 («conditional_rule.closed-extension-compact» (X := (sp76)))
private theorem fact825 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic12 _ _ fact663 («conditional_rule.closed-extension-locally-compact» (X := (sp76)))
private theorem fact826 : ¬(PrespectralSpace (sp65)) :=
  propLogic12 _ _ fact667 («conditional_rule.closed-extension-compact-open-basis» (X := (sp76)))
private theorem fact827 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic14 _ _ fact802 («conditional_rule.closed-extension-coherent» (X := (sp76)))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic12 _ _ fact671 («conditional_rule.closed-extension-noetherian» (X := (sp76)))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1680 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact830 : ¬(Finite (sp65)) :=
  propLogic12 _ _ fact670 («conditional_rule.closed-extension-finite» (X := (sp76)))
private theorem fact831 : ¬(Countable (sp65)) :=
  propLogic12 _ _ fact676 («conditional_rule.closed-extension-countable» (X := (sp76)))
private theorem fact832 : ¬(FirstCountableTopology (sp65)) :=
  propLogic12 _ _ fact680 («conditional_rule.closed-extension-first-countable» (X := (sp76)))
private theorem fact833 : ¬(SecondCountableTopology (sp65)) :=
  propLogic12 _ _ fact682 («conditional_rule.closed-extension-second-countable» (X := (sp76)))
private theorem fact834 : BaireSpace (sp65) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp76)))
private theorem fact835 : T0Space (sp65) :=
  propLogic14 _ _ fact654 («conditional_rule.closed-extension-t0» (X := (sp76)))
private theorem fact836 : TopologyByExample.TDSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact713 fact647 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact837 : T1Space (sp57) :=
  propLogic83 _ _ _ Shared03.fact704 fact634 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact838 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic28 _ _ _ Shared03.fact709 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact839 : ¬(T2Space (sp57)) :=
  propLogic32 _ _ _ fact632 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact840 : TopologyByExample.DSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact705 fact635 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact841 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact719 fact639 («conditional_rule.sum-well-filtered» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic32 _ _ _ fact641 («conditional_rule.sum-sober» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic32 _ _ _ fact645 («conditional_rule.sum-alexandrov» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic32 _ _ _ fact648 («conditional_rule.sum-scott» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic32 _ _ _ fact651 («conditional_rule.sum-b-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic32 _ _ _ fact650 («conditional_rule.sum-c-space» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact847 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic32 _ _ _ fact655 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact848 : ¬(CompactSpace (sp57)) :=
  propLogic32 _ _ _ fact659 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact849 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic32 _ _ _ fact663 («conditional_rule.sum-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact850 : ¬(PrespectralSpace (sp57)) :=
  propLogic32 _ _ _ fact667 («conditional_rule.sum-compact-open-basis» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact851 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact690 fact802 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact852 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic32 _ _ _ fact671 («conditional_rule.sum-noetherian» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact853 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic32 _ _ _ fact666 («conditional_rule.sum-zero-dimensional» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact854 : ¬(Finite (sp57)) :=
  propLogic32 _ _ _ fact670 («conditional_rule.sum-finite» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact855 : ¬(Countable (sp57)) :=
  propLogic32 _ _ _ fact676 («conditional_rule.sum-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact856 : ¬(FirstCountableTopology (sp57)) :=
  propLogic32 _ _ _ fact680 («conditional_rule.sum-first-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact857 : ¬(SecondCountableTopology (sp57)) :=
  propLogic32 _ _ _ fact682 («conditional_rule.sum-second-countable» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact858 : BaireSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact688 fact684 («conditional_rule.sum-baire» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact859 : T0Space (sp57) :=
  propLogic83 _ _ _ Shared03.fact717 fact654 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.ArensFort)) (Y := (sp76)))
private theorem fact860 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic19 _ _ fact787 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition861 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1746 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition862 : Nonempty (sp62) := by
  have h1747 : Nonempty TopologyByExample.SpecRealSpace := condition861
  let : Nonempty TopologyByExample.SpecRealSpace := h1747
  have h1745 : Nonempty (sp62) := inferInstance
  exact h1745
private theorem fact863 : ¬(T1Space (sp38)) :=
  have _h1748 : Nonempty (sp62) := condition862
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact864 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h1751 : Nonempty (sp62) := condition862
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact865 : ¬(T2Space (sp38)) :=
  have _h1754 : Nonempty (sp62) := condition862
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact866 : TopologyByExample.DSpace (sp38) :=
  propLogic6 _ _ fact791 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact867 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic6 _ _ fact792 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact868 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic19 _ _ fact793 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact869 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic19 _ _ fact794 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact870 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic19 _ _ fact795 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact871 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic19 _ _ fact796 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact872 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic19 _ _ fact797 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact873 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic19 _ _ fact798 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact874 : CompactSpace (sp38) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact875 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic19 _ _ fact800 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact876 : ¬(PrespectralSpace (sp38)) :=
  propLogic19 _ _ fact801 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact877 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic6 _ _ fact803 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact878 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic19 _ _ fact804 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact879 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1783 : Nonempty (sp62) := condition862
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact880 : ¬(Finite (sp38)) :=
  propLogic19 _ _ fact806 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact881 : ¬(Countable (sp38)) :=
  propLogic19 _ _ fact807 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact882 : ¬(FirstCountableTopology (sp38)) :=
  propLogic19 _ _ fact808 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact883 : ¬(SecondCountableTopology (sp38)) :=
  propLogic19 _ _ fact809 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact884 : BaireSpace (sp38) :=
  propLogic6 _ _ fact810 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact885 : T0Space (sp38) :=
  propLogic6 _ _ fact811 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact886 : TopologyByExample.TDSpace (sp68) :=
  propLogic6 _ _ fact647 («conditional_rule.open-extension-t-d» (X := (sp76)))
private theorem fact887 : ¬(T1Space (sp68)) :=
  have _h1800 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp76)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h1803 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp76)))
private theorem fact889 : ¬(T2Space (sp68)) :=
  have _h1806 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp76)))
private theorem fact890 : TopologyByExample.DSpace (sp68) :=
  propLogic6 _ _ fact635 («conditional_rule.open-extension-d-space» (X := (sp76)))
private theorem fact891 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic6 _ _ fact639 («conditional_rule.open-extension-well-filtered» (X := (sp76)))
private theorem fact892 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic19 _ _ fact641 («conditional_rule.open-extension-sober» (X := (sp76)))
private theorem fact893 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic19 _ _ fact645 («conditional_rule.open-extension-alexandrov» (X := (sp76)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic19 _ _ fact648 («conditional_rule.open-extension-scott» (X := (sp76)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic19 _ _ fact651 («conditional_rule.open-extension-b-space» (X := (sp76)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic19 _ _ fact650 («conditional_rule.open-extension-c-space» (X := (sp76)))
private theorem fact897 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic19 _ _ fact655 («conditional_rule.open-extension-core-compact» (X := (sp76)))
private theorem fact898 : CompactSpace (sp68) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp76)))
private theorem fact899 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic19 _ _ fact663 («conditional_rule.open-extension-locally-compact» (X := (sp76)))
private theorem fact900 : ¬(PrespectralSpace (sp68)) :=
  propLogic19 _ _ fact667 («conditional_rule.open-extension-compact-open-basis» (X := (sp76)))
private theorem fact901 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic6 _ _ fact802 («conditional_rule.open-extension-coherent» (X := (sp76)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic19 _ _ fact671 («conditional_rule.open-extension-noetherian» (X := (sp76)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h1835 : Nonempty (sp76) := condition738
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp76)))
private theorem fact904 : ¬(Finite (sp68)) :=
  propLogic19 _ _ fact670 («conditional_rule.open-extension-finite» (X := (sp76)))
private theorem fact905 : ¬(Countable (sp68)) :=
  propLogic19 _ _ fact676 («conditional_rule.open-extension-countable» (X := (sp76)))
private theorem fact906 : ¬(FirstCountableTopology (sp68)) :=
  propLogic19 _ _ fact680 («conditional_rule.open-extension-first-countable» (X := (sp76)))
private theorem fact907 : ¬(SecondCountableTopology (sp68)) :=
  propLogic19 _ _ fact682 («conditional_rule.open-extension-second-countable» (X := (sp76)))
private theorem fact908 : BaireSpace (sp68) :=
  propLogic6 _ _ fact684 («conditional_rule.open-extension-baire» (X := (sp76)))
private theorem fact909 : T0Space (sp68) :=
  propLogic6 _ _ fact654 («conditional_rule.open-extension-t0» (X := (sp76)))
private theorem fact910 : PrespectralSpace (TopologyByExample.ClosedExtension (sp20)) :=
  propLogic6 _ _ fact3 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact911 : TopologyByExample.TDSpace (sp26) :=
  propLogic6 _ _ fact6 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition912 : Nonempty (sp49) := by
  have h1855 : Nonempty (sp75) := condition313
  let : Nonempty (sp75) := h1855
  have h1854 : Nonempty (sp49) := inferInstance
  exact h1854
private theorem fact913 : ¬(T1Space (sp26)) :=
  have _h1856 : Nonempty (sp49) := condition912
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact914 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1859 : Nonempty (sp49) := condition912
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact915 : ¬(T2Space (sp26)) :=
  have _h1862 : Nonempty (sp49) := condition912
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact916 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic19 _ _ fact10 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact917 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic19 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact918 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic19 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact919 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact920 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic25 _ _ _ fact14 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact921 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic19 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact922 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic19 _ _ fact16 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact923 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic6 _ _ fact17 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact924 : CompactSpace (sp26) :=
  propLogic6 _ _ fact18 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact925 : LocallyCompactSpace (sp26) :=
  propLogic6 _ _ fact19 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact926 : PrespectralSpace (sp26) :=
  propLogic6 _ _ fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact927 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic6 _ _ fact21 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact928 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic19 _ _ fact22 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact929 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1891 : Nonempty (sp49) := condition912
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact930 : ¬(Finite (sp26)) :=
  propLogic19 _ _ fact24 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact931 : Countable (sp26) :=
  propLogic6 _ _ fact25 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact932 : ¬(FirstCountableTopology (sp26)) :=
  propLogic19 _ _ fact26 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact933 : ¬(SecondCountableTopology (sp26)) :=
  propLogic19 _ _ fact27 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact934 : BaireSpace (sp26) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact935 : T0Space (sp26) :=
  propLogic6 _ _ fact29 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact936 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic19 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact937 : ¬(T1Space (sp2)) :=
  have _h1908 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact938 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h1911 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact939 : ¬(T2Space (sp2)) :=
  have _h1914 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact940 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic19 _ _ fact34 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact941 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic19 _ _ fact35 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact942 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic19 _ _ fact36 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact943 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic18 _ _ fact37 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact944 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic25 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact945 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic19 _ _ fact39 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact946 : TopologyByExample.CSpace (sp2) :=
  propLogic6 _ _ fact40 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact947 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact41 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact948 : ¬(CompactSpace (sp2)) :=
  propLogic19 _ _ fact42 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact949 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact43 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact950 : ¬(PrespectralSpace (sp2)) :=
  propLogic19 _ _ fact44 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact951 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic19 _ _ fact45 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact952 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic19 _ _ fact46 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h1943 : Nonempty (sp18) := condition56
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact954 : ¬(Finite (sp2)) :=
  propLogic19 _ _ fact48 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact955 : ¬(Countable (sp2)) :=
  propLogic19 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact956 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact50 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact957 : ¬(SecondCountableTopology (sp2)) :=
  propLogic19 _ _ fact51 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact958 : BaireSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact959 : T0Space (sp2) :=
  propLogic6 _ _ fact53 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact886 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact961 : ¬(T1Space (sp10)) :=
  propLogic17 _ _ _ Shared03.fact889 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact879 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact963 : ¬(T2Space (sp10)) :=
  propLogic17 _ _ _ Shared03.fact891 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact964 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact870 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact965 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact892 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact966 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact967 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic17 _ _ _ Shared03.fact845 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact968 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact881 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact969 : TopologyByExample.BSpace (sp10) :=
  propLogic87 _ _ _ Shared03.fact1122 Shared03.fact848 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact970 : TopologyByExample.CSpace (sp10) :=
  propLogic87 _ _ _ Shared03.fact1135 Shared03.fact854 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact971 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic87 _ _ _ Shared03.fact1144 Shared03.fact865 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact972 : ¬(CompactSpace (sp10)) :=
  propLogic22 _ _ _ Shared03.fact1139 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact973 : LocallyCompactSpace (sp10) :=
  propLogic87 _ _ _ Shared03.fact1157 Shared03.fact880 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact974 : PrespectralSpace (sp10) :=
  propLogic87 _ _ _ Shared03.fact1142 Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact975 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic22 _ _ _ Shared03.fact1136 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic22 _ _ _ Shared03.fact1159 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic17 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact978 : ¬(Finite (sp10)) :=
  propLogic17 _ _ _ Shared03.fact873 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact979 : ¬(Countable (sp10)) :=
  propLogic17 _ _ _ Shared03.fact868 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact980 : FirstCountableTopology (sp10) :=
  propLogic87 _ _ _ Shared03.fact1154 Shared03.fact875 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact981 : ¬(SecondCountableTopology (sp10)) :=
  propLogic17 _ _ _ Shared03.fact883 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact982 : BaireSpace (sp10) :=
  propLogic87 _ _ _ Shared03.fact1132 Shared03.fact852 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact983 : T0Space (sp10) :=
  propLogic87 _ _ _ Shared03.fact1171 Shared03.fact887 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp51)))
private theorem fact984 : TopologyByExample.TDSpace (sp45) :=
  propLogic30 _ _ _ Shared02.fact954 Shared03.fact1060 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp73)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact985 : TopologyByExample.TDSpace (sp28) :=
  propLogic31 _ _ _ Shared03.fact1169 fact984 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact986 : ¬(T1Space (sp28)) :=
  propLogic29 _ _ _ Shared03.fact927 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact918 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact988 : ¬(T2Space (sp28)) :=
  propLogic29 _ _ _ Shared03.fact928 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact989 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact914 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact929 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact924 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact992 : AlexandrovDiscrete (sp45) :=
  propLogic30 _ _ _ Shared03.fact846 Shared03.fact897 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp73)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact993 : AlexandrovDiscrete (sp28) :=
  propLogic31 _ _ _ Shared03.fact1118 fact992 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact994 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact922 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact995 : TopologyByExample.BSpace (sp45) :=
  propLogic30 _ _ _ Shared03.fact847 Shared03.fact899 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp73)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact996 : TopologyByExample.BSpace (sp28) :=
  propLogic31 _ _ _ Shared03.fact1121 fact995 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact997 : TopologyByExample.CSpace (sp28) :=
  propLogic31 _ _ _ Shared03.fact1134 Shared03.fact906 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic31 _ _ _ Shared03.fact1143 Shared03.fact912 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact999 : ¬(CompactSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1138 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1000 : LocallyCompactSpace (sp28) :=
  propLogic31 _ _ _ Shared03.fact1127 Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1001 : PrespectralSpace (sp45) :=
  propLogic30 _ _ _ Shared03.fact860 Shared03.fact1029 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp73)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1002 : PrespectralSpace (sp28) :=
  propLogic31 _ _ _ Shared03.fact1141 fact1001 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1003 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact908 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1004 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1158 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1005 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic29 _ _ _ Shared03.fact930 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1006 : ¬(Finite (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1137 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1007 : ¬(Countable (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1145 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1008 : FirstCountableTopology (sp28) :=
  propLogic31 _ _ _ Shared03.fact1153 Shared03.fact917 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1009 : ¬(SecondCountableTopology (sp28)) :=
  propLogic27 _ _ _ Shared03.fact1162 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1010 : BaireSpace (sp28) :=
  propLogic31 _ _ _ Shared02.fact1329 Shared03.fact905 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1011 : T0Space (sp28) :=
  propLogic31 _ _ _ Shared03.fact1168 Shared03.fact926 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp45)))
private theorem fact1012 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1013 : ¬(T1Space (sp19)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1014 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1015 : ¬(T2Space (sp19)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1016 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact933 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1017 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact961 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1018 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact953 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1019 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1020 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact946 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1021 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact913 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1022 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact918 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1023 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic31 _ _ _ Shared03.fact324 Shared02.fact929 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1024 : CompactSpace (sp19) :=
  propLogic31 _ _ _ Shared03.fact394 Shared02.fact922 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1025 : LocallyCompactSpace (sp19) :=
  propLogic31 _ _ _ Shared03.fact323 Shared02.fact942 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1026 : PrespectralSpace (sp19) :=
  propLogic31 _ _ _ Shared03.fact861 Shared02.fact925 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1027 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact919 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1028 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic29 _ _ _ Shared02.fact944 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1029 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1030 : ¬(Finite (sp19)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1031 : ¬(Countable (sp19)) :=
  propLogic29 _ _ _ Shared02.fact931 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1032 : FirstCountableTopology (sp19) :=
  propLogic31 _ _ _ Shared03.fact340 Shared02.fact939 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1033 : ¬(SecondCountableTopology (sp19)) :=
  propLogic29 _ _ _ Shared02.fact949 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1034 : BaireSpace (sp19) :=
  propLogic31 _ _ _ Shared03.fact1394 Shared02.fact917 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1035 : T0Space (sp19) :=
  propLogic31 _ _ _ Shared03.fact363 Shared02.fact956 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp48)))
private theorem fact1036 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1037 : ¬(T1Space (sp16)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1038 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1039 : ¬(T2Space (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1040 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic29 _ _ _ Shared03.fact914 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1041 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic29 _ _ _ Shared03.fact929 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1042 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic29 _ _ _ Shared03.fact924 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1043 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1044 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic29 _ _ _ Shared03.fact922 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1045 : TopologyByExample.BSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact321 fact995 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1046 : TopologyByExample.CSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact322 Shared03.fact906 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1047 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact324 Shared03.fact912 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1048 : CompactSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact394 Shared03.fact910 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1049 : LocallyCompactSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact323 Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1050 : PrespectralSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact861 fact1001 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1051 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic29 _ _ _ Shared03.fact908 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1052 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ _ Shared03.fact921 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1053 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1054 : ¬(Finite (sp16)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1055 : ¬(Countable (sp16)) :=
  propLogic29 _ _ _ Shared03.fact913 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1056 : FirstCountableTopology (sp16) :=
  propLogic31 _ _ _ Shared03.fact340 Shared03.fact917 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1057 : ¬(SecondCountableTopology (sp16)) :=
  propLogic29 _ _ _ Shared03.fact923 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1058 : BaireSpace (sp16) :=
  propLogic31 _ _ _ Shared03.fact1394 Shared03.fact905 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1059 : T0Space (sp16) :=
  propLogic31 _ _ _ Shared03.fact363 Shared03.fact926 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1060 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic19 _ _ fact176 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1061 : ¬(T1Space (sp31)) :=
  have _h2160 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1062 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2163 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1063 : ¬(T2Space (sp31)) :=
  have _h2166 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1064 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic19 _ _ fact180 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic19 _ _ fact181 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1066 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic19 _ _ fact182 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic18 _ _ fact183 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1068 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic25 _ _ _ fact184 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ fact185 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1070 : TopologyByExample.CSpace (sp31) :=
  propLogic6 _ _ fact186 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1071 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic6 _ _ fact187 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1072 : ¬(CompactSpace (sp31)) :=
  propLogic19 _ _ fact188 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1073 : LocallyCompactSpace (sp31) :=
  propLogic6 _ _ fact189 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1074 : ¬(PrespectralSpace (sp31)) :=
  propLogic19 _ _ fact190 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1075 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact191 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic19 _ _ fact192 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2195 : Nonempty (sp55) := condition201
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1078 : ¬(Finite (sp31)) :=
  propLogic19 _ _ fact194 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1079 : ¬(Countable (sp31)) :=
  propLogic19 _ _ fact195 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1080 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ fact196 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1081 : ¬(SecondCountableTopology (sp31)) :=
  propLogic19 _ _ fact197 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1082 : BaireSpace (sp31) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1083 : T0Space (sp31) :=
  propLogic6 _ _ fact199 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1084 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact886 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1085 : ¬(T1Space (sp35)) :=
  propLogic29 _ _ _ Shared03.fact889 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact879 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1087 : ¬(T2Space (sp35)) :=
  propLogic29 _ _ _ Shared03.fact891 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1088 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact870 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact892 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1090 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1091 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic29 _ _ _ Shared03.fact845 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1092 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact881 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1093 : TopologyByExample.BSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact1121 Shared03.fact848 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1094 : TopologyByExample.CSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact1134 Shared03.fact854 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1095 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact1143 Shared03.fact865 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1096 : ¬(CompactSpace (sp35)) :=
  propLogic27 _ _ _ Shared03.fact1138 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1097 : LocallyCompactSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact1127 Shared03.fact880 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1098 : PrespectralSpace (sp35) :=
  propLogic31 _ _ _ Shared03.fact1141 Shared03.fact862 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1099 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic31 _ _ _ Shared02.fact1339 Shared03.fact857 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1100 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic27 _ _ _ Shared03.fact1158 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1101 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic29 _ _ _ Shared03.fact896 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1102 : ¬(Finite (sp35)) :=
  propLogic27 _ _ _ Shared03.fact1137 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1103 : ¬(Countable (sp35)) :=
  propLogic27 _ _ _ Shared03.fact1145 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1104 : FirstCountableTopology (sp35) :=
  propLogic31 _ _ _ Shared03.fact1153 Shared03.fact875 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1105 : ¬(SecondCountableTopology (sp35)) :=
  propLogic27 _ _ _ Shared03.fact1162 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1106 : BaireSpace (sp35) :=
  propLogic31 _ _ _ Shared02.fact1329 Shared03.fact852 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1107 : T0Space (sp35) :=
  propLogic31 _ _ _ Shared03.fact1168 Shared03.fact887 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp51)))
private theorem fact1108 : TopologyByExample.TDSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1169 Shared02.fact954 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1109 : ¬(T1Space (sp63)) :=
  propLogic17 _ _ _ Shared03.fact888 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1110 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact878 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1111 : ¬(T2Space (sp63)) :=
  propLogic17 _ _ _ Shared03.fact890 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1112 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact869 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1113 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact877 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1114 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact884 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1115 : AlexandrovDiscrete (sp63) :=
  propLogic87 _ _ _ Shared03.fact1118 Shared03.fact846 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1116 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact871 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1117 : TopologyByExample.BSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1121 Shared03.fact847 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1118 : TopologyByExample.CSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1134 Shared03.fact853 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1119 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1143 Shared03.fact864 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1120 : ¬(CompactSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact1138 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1121 : LocallyCompactSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1127 Shared03.fact863 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1122 : PrespectralSpace (sp63) :=
  propLogic87 _ _ _ Shared03.fact1141 Shared03.fact860 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1123 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic87 _ _ _ Shared02.fact1339 Shared01.fact472 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1124 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic22 _ _ _ Shared03.fact1158 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1125 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic17 _ _ _ Shared03.fact895 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1126 : ¬(Finite (sp63)) :=
  propLogic17 _ _ _ Shared03.fact872 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1127 : ¬(Countable (sp63)) :=
  propLogic17 _ _ _ Shared03.fact867 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1128 : FirstCountableTopology (sp63) :=
  propLogic87 _ _ _ Shared03.fact1153 Shared03.fact874 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1129 : ¬(SecondCountableTopology (sp63)) :=
  propLogic17 _ _ _ Shared03.fact882 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1130 : BaireSpace (sp63) :=
  propLogic87 _ _ _ Shared02.fact1329 Shared03.fact849 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1131 : T0Space (sp63) :=
  propLogic87 _ _ _ Shared03.fact1168 Shared03.fact876 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp73)))
private theorem fact1132 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic19 _ _ fact297 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1133 : ¬(T1Space (sp7)) :=
  have _h2308 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp22)))
private theorem fact1134 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2311 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp22)))
private theorem fact1135 : ¬(T2Space (sp7)) :=
  have _h2314 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp22)))
private theorem fact1136 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic19 _ _ fact301 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic19 _ _ fact302 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic19 _ _ fact303 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic18 _ _ fact304 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic25 _ _ _ fact305 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic19 _ _ fact306 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1142 : TopologyByExample.CSpace (sp7) :=
  propLogic6 _ _ fact307 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1143 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic6 _ _ fact308 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1144 : ¬(CompactSpace (sp7)) :=
  propLogic19 _ _ fact309 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1145 : LocallyCompactSpace (sp7) :=
  propLogic6 _ _ fact310 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1146 : ¬(PrespectralSpace (sp7)) :=
  propLogic19 _ _ fact311 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1147 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic19 _ _ fact312 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic19 _ _ fact316 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2343 : Nonempty (sp22) := condition326
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact1150 : ¬(Finite (sp7)) :=
  propLogic19 _ _ fact319 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1151 : ¬(Countable (sp7)) :=
  propLogic19 _ _ fact320 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1152 : FirstCountableTopology (sp7) :=
  propLogic6 _ _ fact321 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1153 : SecondCountableTopology (sp7) :=
  propLogic6 _ _ fact322 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1154 : BaireSpace (sp7) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1155 : T0Space (sp7) :=
  propLogic6 _ _ fact324 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1156 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact1196 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1157 : ¬(T1Space (sp17)) :=
  propLogic29 _ _ _ Shared00.fact912 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1158 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic29 _ _ _ Shared00.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1159 : ¬(T2Space (sp17)) :=
  propLogic29 _ _ _ Shared00.fact914 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1160 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic29 _ _ _ Shared00.fact892 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1161 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic29 _ _ _ Shared00.fact915 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1162 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic29 _ _ _ Shared00.fact905 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic27 _ _ _ Shared02.fact1168 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1164 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic29 _ _ _ Shared01.fact1606 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact1172 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1166 : TopologyByExample.CSpace (sp17) :=
  propLogic31 _ _ _ Shared03.fact1377 Shared01.fact1588 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1167 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic31 _ _ _ Shared02.fact1187 Shared01.fact1598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1168 : CompactSpace (sp17) :=
  propLogic31 _ _ _ Shared03.fact1689 Shared01.fact1593 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1169 : LocallyCompactSpace (sp17) :=
  propLogic31 _ _ _ Shared03.fact1378 Shared01.fact1604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1170 : ¬(PrespectralSpace (sp17)) :=
  propLogic27 _ _ _ Shared02.fact1171 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1171 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic29 _ _ _ Shared01.fact1591 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic29 _ _ _ fact315 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic29 _ _ _ Shared00.fact923 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1174 : ¬(Finite (sp17)) :=
  propLogic29 _ _ _ fact318 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1175 : ¬(Countable (sp17)) :=
  propLogic27 _ _ _ Shared02.fact1167 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1176 : FirstCountableTopology (sp17) :=
  propLogic31 _ _ _ Shared03.fact1387 Shared01.fact1602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1177 : SecondCountableTopology (sp17) :=
  propLogic31 _ _ _ Shared03.fact1386 Shared01.fact1609 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1178 : BaireSpace (sp17) :=
  propLogic31 _ _ _ Shared03.fact1382 Shared00.fact871 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1179 : T0Space (sp17) :=
  propLogic31 _ _ _ Shared03.fact1392 Shared01.fact1612 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp50)))
private theorem fact1180 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic19 _ _ fact374 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1181 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2409 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1182 : Nonempty (sp42) := by
  have h2410 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  let : Nonempty TopologyByExample.NatTopScottSpace := h2410
  have h2408 : Nonempty (sp42) := inferInstance
  exact h2408
private theorem fact1183 : ¬(T1Space (sp15)) :=
  have _h2411 : Nonempty (sp42) := condition1182
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2414 : Nonempty (sp42) := condition1182
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1185 : ¬(T2Space (sp15)) :=
  have _h2417 : Nonempty (sp42) := condition1182
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1186 : TopologyByExample.DSpace (sp15) :=
  propLogic6 _ _ fact378 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1187 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic19 _ _ fact379 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1188 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic19 _ _ fact380 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic18 _ _ fact381 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic25 _ _ _ fact382 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic19 _ _ fact383 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic19 _ _ fact384 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1193 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic6 _ _ fact385 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1194 : CompactSpace (sp15) :=
  propLogic6 _ _ fact386 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1195 : LocallyCompactSpace (sp15) :=
  propLogic6 _ _ fact387 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1196 : PrespectralSpace (sp15) :=
  propLogic6 _ _ fact388 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1197 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic19 _ _ fact389 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic19 _ _ fact390 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2446 : Nonempty (sp42) := condition1182
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1200 : ¬(Finite (sp15)) :=
  propLogic19 _ _ fact392 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1201 : ¬(Countable (sp15)) :=
  propLogic19 _ _ fact393 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1202 : FirstCountableTopology (sp15) :=
  propLogic6 _ _ fact394 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1203 : SecondCountableTopology (sp15) :=
  propLogic6 _ _ fact395 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1204 : BaireSpace (sp15) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1205 : T0Space (sp15) :=
  propLogic6 _ _ fact397 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1206 : TopologyByExample.TDSpace (sp44) :=
  propLogic6 _ _ Shared02.fact981 («conditional_rule.closed-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1207 : Nonempty (CofiniteTopology ℕ) := by
  have h2465 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2465
  have h2464 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2465
    exact (inferInstance))
  exact h2464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1208 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h2467 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h2467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1209 : Nonempty (sp70) := by
  have h2466 : Nonempty (CofiniteTopology ℕ) := condition1207
  let : Nonempty (CofiniteTopology ℕ) := h2466
  have h2468 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2468
  have h2463 : Nonempty (sp70) := inferInstance
  exact h2463
private theorem fact1210 : ¬(T1Space (sp44)) :=
  have _h2469 : Nonempty (sp70) := condition1209
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h2472 : Nonempty (sp70) := condition1209
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1212 : ¬(T2Space (sp44)) :=
  have _h2475 : Nonempty (sp70) := condition1209
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1213 : TopologyByExample.DSpace (sp44) :=
  propLogic6 _ _ Shared02.fact972 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1214 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic19 _ _ Shared02.fact985 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1215 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic19 _ _ Shared02.fact980 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1216 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic18 _ _ Shared02.fact963 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1217 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic25 _ _ _ Shared02.fact978 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic19 _ _ Shared02.fact964 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic19 _ _ Shared02.fact966 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1220 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic6 _ _ Shared02.fact970 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1221 : CompactSpace (sp44) :=
  propLogic6 _ _ Shared02.fact968 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1222 : LocallyCompactSpace (sp44) :=
  propLogic6 _ _ Shared02.fact976 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1223 : PrespectralSpace (sp44) :=
  propLogic6 _ _ Shared02.fact969 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1224 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic19 _ _ Shared02.fact967 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic19 _ _ Shared02.fact977 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h2504 : Nonempty (sp70) := condition1209
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1227 : ¬(Finite (sp44)) :=
  propLogic19 _ _ Shared02.fact973 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1228 : ¬(Countable (sp44)) :=
  propLogic19 _ _ Shared02.fact971 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1229 : FirstCountableTopology (sp44) :=
  propLogic6 _ _ Shared02.fact974 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1230 : SecondCountableTopology (sp44) :=
  propLogic6 _ _ Shared02.fact979 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1231 : BaireSpace (sp44) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1232 : T0Space (sp44) :=
  propLogic6 _ _ Shared02.fact982 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1233 : ¬(T1Space (sp59)) :=
  have _h2519 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2520 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic32 _ _ _ Shared03.fact957 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2523 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2524 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic65 _ _ _ Shared02.fact940 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : ¬(T2Space (sp59)) :=
  have _h2527 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2528 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic28 _ _ _ Shared02.fact959 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2531 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2532 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic28 _ _ _ Shared03.fact1110 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2535 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2536 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic28 _ _ _ Shared02.fact906 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1238 : ¬(Finite (sp59)) :=
  have _h2539 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2540 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic28 _ _ _ Shared02.fact934 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1239 : ¬(Countable (sp59)) :=
  have _h2543 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  have _h2544 : Nonempty TopologyByExample.NatTopScottSpace := condition1181
  propLogic28 _ _ _ Shared02.fact930 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1240 : SecondCountableTopology (sp59) :=
  propLogic30 _ _ _ Shared02.fact937 Shared03.fact339 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1241 : TopologyByExample.TDSpace (sp67) :=
  propLogic6 _ _ Shared02.fact271 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1242 : ¬(T1Space (sp67)) :=
  have _h2551 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2554 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1244 : ¬(T2Space (sp67)) :=
  have _h2557 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1245 : TopologyByExample.DSpace (sp67) :=
  propLogic6 _ _ Shared03.fact1107 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1246 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic6 _ _ Shared03.fact1082 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1247 : TopologyByExample.SoberSpace (sp67) :=
  propLogic6 _ _ Shared03.fact1081 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1248 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic19 _ _ Shared02.fact908 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic19 _ _ Shared02.fact945 («conditional_rule.open-extension-scott» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic19 _ _ Shared02.fact912 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic19 _ _ Shared02.fact911 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic6 _ _ Shared03.fact1103 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : CompactSpace (sp67) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : LocallyCompactSpace (sp67) :=
  propLogic6 _ _ Shared03.fact1080 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : PrespectralSpace (sp67) :=
  propLogic6 _ _ Shared03.fact1079 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  propLogic19 _ _ Shared03.fact1086 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1257 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic19 _ _ Shared03.fact1110 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1258 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2586 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1208
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1259 : ¬(Finite (sp67)) :=
  propLogic19 _ _ Shared02.fact934 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1260 : ¬(Countable (sp67)) :=
  propLogic19 _ _ Shared02.fact930 («conditional_rule.open-extension-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1261 : FirstCountableTopology (sp67) :=
  propLogic6 _ _ Shared02.fact938 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1262 : SecondCountableTopology (sp67) :=
  propLogic6 _ _ Shared02.fact937 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1263 : BaireSpace (sp67) :=
  propLogic6 _ _ Shared01.fact10 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1264 : T0Space (sp67) :=
  propLogic6 _ _ Shared03.fact1113 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1265 : TopologyByExample.TDSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1053 Shared03.fact647 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(T1Space (sp71)) :=
  propLogic17 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact641 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : ¬(T2Space (sp71)) :=
  propLogic17 _ _ _ Shared03.fact649 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : ¬(TopologyByExample.DSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact638 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact645 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact646 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic22 _ _ _ Shared02.fact1055 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact1081 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact1057 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact1056 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : TopologyByExample.CoreCompactSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1069 Shared03.fact636 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : CompactSpace (sp71) :=
  propLogic87 _ _ _ Shared00.fact22 Shared03.fact633 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : LocallyCompactSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1075 Shared03.fact635 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : PrespectralSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact1067 Shared03.fact634 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic87 _ _ _ Shared00.fact20 Shared03.fact632 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact1079 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact651 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1283 : ¬(Finite (sp71)) :=
  propLogic22 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : ¬(Countable (sp71)) :=
  propLogic22 _ _ _ Shared02.fact1071 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1285 : FirstCountableTopology (sp71) :=
  propLogic87 _ _ _ Shared02.fact1073 Shared03.fact640 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1286 : SecondCountableTopology (sp71) :=
  propLogic87 _ _ _ Shared02.fact1078 Shared03.fact643 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1287 : BaireSpace (sp71) :=
  propLogic87 _ _ _ Shared00.fact15 Shared03.fact629 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1288 : T0Space (sp71) :=
  propLogic87 _ _ _ Shared02.fact1077 Shared03.fact644 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1289 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1290 : ¬(T1Space (sp72)) :=
  propLogic17 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1291 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1292 : ¬(T2Space (sp72)) :=
  propLogic17 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1293 : TopologyByExample.DSpace (sp72) :=
  propLogic87 _ _ _ Shared00.fact31 Shared03.fact332 («conditional_rule.sum-d-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1294 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic87 _ _ _ Shared00.fact48 Shared03.fact851 («conditional_rule.sum-well-filtered» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1295 : TopologyByExample.SoberSpace (sp72) :=
  propLogic87 _ _ _ Shared00.fact45 Shared03.fact850 («conditional_rule.sum-sober» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1296 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic22 _ _ _ Shared02.fact1055 («conditional_rule.sum-alexandrov» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1297 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact1081 («conditional_rule.sum-scott» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1298 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact1057 («conditional_rule.sum-b-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1299 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact1056 («conditional_rule.sum-c-space» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1300 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic87 _ _ _ Shared02.fact1069 Shared03.fact324 («conditional_rule.sum-core-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : CompactSpace (sp72) :=
  propLogic87 _ _ _ Shared00.fact22 Shared03.fact394 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : LocallyCompactSpace (sp72) :=
  propLogic87 _ _ _ Shared02.fact1075 Shared03.fact323 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : PrespectralSpace (sp72) :=
  propLogic87 _ _ _ Shared02.fact1067 Shared03.fact861 («conditional_rule.sum-compact-open-basis» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic87 _ _ _ Shared00.fact20 Shared03.fact1396 («conditional_rule.sum-coherent» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact1079 («conditional_rule.sum-noetherian» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1306 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic17 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(Finite (sp72)) :=
  propLogic22 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : ¬(Countable (sp72)) :=
  propLogic22 _ _ _ Shared02.fact1071 («conditional_rule.sum-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : FirstCountableTopology (sp72) :=
  propLogic87 _ _ _ Shared02.fact1073 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : SecondCountableTopology (sp72) :=
  propLogic87 _ _ _ Shared02.fact1078 Shared03.fact339 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : BaireSpace (sp72) :=
  propLogic87 _ _ _ Shared00.fact15 Shared03.fact1394 («conditional_rule.sum-baire» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : T0Space (sp72) :=
  propLogic87 _ _ _ Shared02.fact1077 Shared03.fact363 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1314 : ¬(T1Space (sp4)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1316 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1317 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic29 _ _ _ Shared00.fact892 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic29 _ _ _ fact1317 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic29 _ _ _ Shared00.fact915 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic29 _ _ _ fact1319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic29 _ _ _ Shared00.fact905 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic29 _ _ _ fact1321 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1324 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact1606 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1325 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ _ fact1324 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1326 : TopologyByExample.BSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1020 Shared01.fact1583 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1327 : TopologyByExample.BSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact321 fact1326 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1328 : TopologyByExample.CSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1021 Shared01.fact1588 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1329 : TopologyByExample.CSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact322 fact1328 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1330 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1032 Shared01.fact1598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1331 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact324 fact1330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1332 : ¬(CompactSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1333 : ¬(CompactSpace (sp4)) :=
  propLogic29 _ _ _ fact1332 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1334 : LocallyCompactSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1031 Shared01.fact1604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1335 : LocallyCompactSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact323 fact1334 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1336 : PrespectralSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1028 Shared01.fact1596 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1337 : PrespectralSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact861 fact1336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1338 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic29 _ _ _ Shared01.fact1591 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1339 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic29 _ _ _ fact1338 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic29 _ _ _ fact1340 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1343 : ¬(Finite (sp4)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1344 : Countable (sp24) :=
  propLogic31 _ _ _ Shared03.fact1034 Shared00.fact890 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1345 : Countable (sp4) :=
  propLogic31 _ _ _ Shared03.fact338 fact1344 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1346 : FirstCountableTopology (sp24) :=
  propLogic31 _ _ _ Shared03.fact1041 Shared01.fact1602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1347 : FirstCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact340 fact1346 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1348 : SecondCountableTopology (sp24) :=
  propLogic31 _ _ _ Shared03.fact1053 Shared01.fact1609 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1349 : SecondCountableTopology (sp4) :=
  propLogic31 _ _ _ Shared03.fact339 fact1348 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1350 : BaireSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1016 Shared00.fact871 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1351 : BaireSpace (sp4) :=
  propLogic31 _ _ _ Shared03.fact1394 fact1350 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1352 : T0Space (sp24) :=
  propLogic31 _ _ _ Shared03.fact1056 Shared01.fact1612 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1353 : T0Space (sp4) :=
  propLogic31 _ _ _ Shared03.fact363 fact1352 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact1354 : TopologyByExample.TDSpace (sp24) :=
  propLogic31 _ _ _ Shared03.fact1059 Shared00.fact909 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1355 : ¬(T1Space (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1357 : ¬(T2Space (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1358 : AlexandrovDiscrete (sp24) :=
  propLogic31 _ _ _ Shared03.fact1019 fact483 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1360 : ¬(Finite (sp24)) :=
  propLogic27 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp50)))
private theorem fact1361 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1362 : ¬(T1Space (sp21)) :=
  propLogic27 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1364 : ¬(T2Space (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1365 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact892 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1366 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact915 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1367 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic29 _ _ _ Shared00.fact905 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic27 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic29 _ _ _ Shared01.fact1606 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1370 : TopologyByExample.BSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact321 Shared01.fact1583 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1371 : TopologyByExample.CSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact322 Shared01.fact1588 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1372 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact324 Shared01.fact1598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1373 : CompactSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact394 Shared01.fact1593 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1374 : LocallyCompactSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact323 Shared01.fact1604 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1375 : PrespectralSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact861 Shared01.fact1596 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1376 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic29 _ _ _ Shared01.fact1591 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic29 _ _ _ fact315 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1379 : ¬(Finite (sp21)) :=
  propLogic27 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1380 : Countable (sp21) :=
  propLogic31 _ _ _ Shared03.fact338 Shared00.fact890 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1381 : FirstCountableTopology (sp21) :=
  propLogic31 _ _ _ Shared03.fact340 Shared01.fact1602 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1382 : SecondCountableTopology (sp21) :=
  propLogic31 _ _ _ Shared03.fact339 Shared01.fact1609 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1383 : BaireSpace (sp21) :=
  propLogic31 _ _ _ Shared03.fact1394 Shared00.fact871 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1384 : T0Space (sp21) :=
  propLogic31 _ _ _ Shared03.fact363 Shared01.fact1612 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1385 : TopologyByExample.TDSpace (sp43) :=
  propLogic6 _ _ fact556 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1386 : Nonempty (sp69) := by
  have h2844 : Nonempty (CofiniteTopology ℕ) := condition1207
  let : Nonempty (CofiniteTopology ℕ) := h2844
  have h2843 : Nonempty (sp69) := inferInstance
  exact h2843
private theorem fact1387 : ¬(T1Space (sp43)) :=
  have _h2845 : Nonempty (sp69) := condition1386
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1388 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2848 : Nonempty (sp69) := condition1386
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1389 : ¬(T2Space (sp43)) :=
  have _h2851 : Nonempty (sp69) := condition1386
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1390 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic19 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1391 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic19 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1392 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic19 _ _ fact562 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1393 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic18 _ _ fact563 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1394 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic25 _ _ _ fact564 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1395 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic19 _ _ fact565 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1396 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic19 _ _ fact566 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1397 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic6 _ _ fact567 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1398 : CompactSpace (sp43) :=
  propLogic6 _ _ fact568 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1399 : LocallyCompactSpace (sp43) :=
  propLogic6 _ _ fact569 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1400 : PrespectralSpace (sp43) :=
  propLogic6 _ _ fact570 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1401 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic6 _ _ fact571 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1402 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic19 _ _ fact572 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1403 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2880 : Nonempty (sp69) := condition1386
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1404 : ¬(Finite (sp43)) :=
  propLogic19 _ _ fact574 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1405 : Countable (sp43) :=
  propLogic6 _ _ fact575 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1406 : FirstCountableTopology (sp43) :=
  propLogic6 _ _ fact576 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1407 : SecondCountableTopology (sp43) :=
  propLogic6 _ _ fact577 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1408 : BaireSpace (sp43) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1409 : T0Space (sp43) :=
  propLogic6 _ _ fact579 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1410 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1411 : ¬(T1Space (sp58)) :=
  propLogic17 _ _ _ Shared03.fact488 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1412 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact484 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1413 : ¬(T2Space (sp58)) :=
  propLogic17 _ _ _ Shared03.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1414 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1415 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1416 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact486 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1417 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic22 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1418 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1419 : TopologyByExample.BSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact321 Shared03.fact462 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1420 : TopologyByExample.CSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact322 Shared03.fact464 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1421 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact324 Shared03.fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1422 : CompactSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact394 Shared03.fact466 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1423 : LocallyCompactSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact323 Shared03.fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1424 : PrespectralSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact861 Shared03.fact467 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1425 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact1396 Shared03.fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1426 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact470 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1427 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic17 _ _ _ Shared03.fact490 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1428 : ¬(Finite (sp58)) :=
  propLogic17 _ _ _ Shared03.fact481 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1429 : Countable (sp58) :=
  propLogic87 _ _ _ Shared03.fact338 Shared03.fact478 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1430 : FirstCountableTopology (sp58) :=
  propLogic87 _ _ _ Shared03.fact340 Shared03.fact482 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1431 : SecondCountableTopology (sp58) :=
  propLogic87 _ _ _ Shared03.fact339 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1432 : BaireSpace (sp58) :=
  propLogic87 _ _ _ Shared03.fact1394 Shared03.fact463 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1433 : T0Space (sp58) :=
  propLogic87 _ _ _ Shared03.fact363 Shared03.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact1434 : TopologyByExample.TDSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact525 Shared03.fact168 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1435 : T1Space (sp52) :=
  propLogic87 _ _ _ Shared03.fact515 Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact520 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1437 : ¬(T2Space (sp52)) :=
  propLogic22 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1438 : TopologyByExample.DSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact516 Shared03.fact176 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1439 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact531 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1440 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1441 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic17 _ _ _ Shared03.fact159 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1442 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic17 _ _ _ Shared03.fact183 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1443 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic17 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1444 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic17 _ _ _ Shared03.fact169 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1445 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact513 Shared03.fact173 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1446 : CompactSpace (sp52) :=
  propLogic87 _ _ _ Shared03.fact511 Shared03.fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1447 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact507 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1448 : ¬(PrespectralSpace (sp52)) :=
  propLogic17 _ _ _ Shared03.fact163 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1449 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact510 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic17 _ _ _ Shared03.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic17 _ _ _ Shared03.fact162 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1452 : ¬(Finite (sp52)) :=
  propLogic17 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1453 : ¬(Countable (sp52)) :=
  propLogic17 _ _ _ Shared03.fact175 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1454 : ¬(FirstCountableTopology (sp52)) :=
  propLogic22 _ _ _ Shared03.fact492 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1455 : ¬(SecondCountableTopology (sp52)) :=
  propLogic22 _ _ _ Shared03.fact523 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1456 : ¬(BaireSpace (sp52)) :=
  propLogic22 _ _ _ Shared03.fact506 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1457 : T0Space (sp52) :=
  propLogic87 _ _ _ Shared03.fact527 Shared03.fact180 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1458 : TopologyByExample.TDSpace (sp23) :=
  propLogic87 _ _ _ Shared00.fact429 Shared03.fact168 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1459 : T1Space (sp23) :=
  propLogic87 _ _ _ Shared00.fact418 Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1460 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic22 _ _ _ Shared00.fact424 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1461 : ¬(T2Space (sp23)) :=
  propLogic22 _ _ _ Shared00.fact435 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1462 : TopologyByExample.DSpace (sp23) :=
  propLogic87 _ _ _ Shared00.fact419 Shared03.fact176 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1463 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic22 _ _ _ Shared00.fact437 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1464 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic22 _ _ _ Shared00.fact428 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1465 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic17 _ _ _ Shared03.fact159 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1466 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact183 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1467 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1468 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact169 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1469 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic87 _ _ _ Shared00.fact412 Shared03.fact173 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1470 : CompactSpace (sp23) :=
  propLogic87 _ _ _ Shared00.fact409 Shared03.fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1471 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic22 _ _ _ Shared00.fact404 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1472 : ¬(PrespectralSpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact163 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1473 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic22 _ _ _ Shared00.fact408 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1474 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1475 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic17 _ _ _ Shared03.fact162 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1476 : ¬(Finite (sp23)) :=
  propLogic17 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1477 : ¬(Countable (sp23)) :=
  propLogic17 _ _ _ Shared03.fact175 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1478 : ¬(FirstCountableTopology (sp23)) :=
  propLogic22 _ _ _ Shared00.fact393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1479 : ¬(SecondCountableTopology (sp23)) :=
  propLogic22 _ _ _ Shared00.fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1480 : BaireSpace (sp23) :=
  propLogic87 _ _ _ Shared00.fact402 Shared03.fact167 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1481 : T0Space (sp23) :=
  propLogic87 _ _ _ Shared00.fact432 Shared03.fact180 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1482 : TopologyByExample.TDSpace (sp14) :=
  propLogic83 _ _ _ Shared00.fact1267 Shared02.fact1053 («conditional_rule.sum-t-d» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1483 : T1Space (sp14) :=
  propLogic83 _ _ _ Shared00.fact1271 Shared02.fact1052 («conditional_rule.sum-t1» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1484 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1256 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1485 : ¬(T2Space (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1273 («conditional_rule.sum-t2» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1486 : TopologyByExample.DSpace (sp14) :=
  propLogic83 _ _ _ Shared00.fact1251 Shared00.fact31 («conditional_rule.sum-d-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1487 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1274 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1488 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1264 («conditional_rule.sum-sober» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic32 _ _ _ Shared02.fact1055 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1490 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact1081 («conditional_rule.sum-scott» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact1057 («conditional_rule.sum-b-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1492 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact1056 («conditional_rule.sum-c-space» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1493 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1243 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1494 : CompactSpace (sp14) :=
  propLogic83 _ _ _ Shared00.fact1239 Shared00.fact22 («conditional_rule.sum-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1495 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1258 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1496 : ¬(PrespectralSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1241 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1497 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1236 («conditional_rule.sum-coherent» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1498 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic32 _ _ _ Shared02.fact1079 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1499 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic28 _ _ _ Shared00.fact1277 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1500 : ¬(Finite (sp14)) :=
  propLogic32 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1501 : ¬(Countable (sp14)) :=
  propLogic32 _ _ _ Shared02.fact1071 («conditional_rule.sum-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1502 : FirstCountableTopology (sp14) :=
  propLogic83 _ _ _ Shared00.fact1254 Shared02.fact1073 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1503 : SecondCountableTopology (sp14) :=
  propLogic83 _ _ _ Shared00.fact1261 Shared02.fact1078 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1504 : BaireSpace (sp14) :=
  propLogic83 _ _ _ Shared00.fact1233 Shared00.fact15 («conditional_rule.sum-baire» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
private theorem fact1505 : T0Space (sp14) :=
  propLogic83 _ _ _ Shared00.fact1270 Shared02.fact1077 («conditional_rule.sum-t0» (X := ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1506 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h3087 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h3087
private theorem fact1507 : ¬(T1Space (sp64)) :=
  have _h3088 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition1506
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1508 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3091 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition1506
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1509 : ¬(T2Space (sp64)) :=
  have _h3094 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition1506
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3097 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition1506
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1511 : ¬(Finite (sp64)) :=
  propLogic19 _ _ Shared02.fact307 («conditional_rule.open-extension-finite» (X := (TopologyByExample.CodedCylinderSpace.Point)))
private theorem fact1512 : TopologyByExample.TDSpace (sp53) :=
  propLogic87 _ _ _ Shared02.fact752 Shared03.fact168 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (Circle)))
private theorem fact1513 : ¬(T1Space (sp53)) :=
  propLogic22 _ _ _ fact1507 («conditional_rule.sum-t1» (X := (sp64)) (Y := (Circle)))
private theorem fact1514 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic22 _ _ _ fact1508 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (Circle)))
private theorem fact1515 : ¬(T2Space (sp53)) :=
  propLogic22 _ _ _ fact1509 («conditional_rule.sum-t2» (X := (sp64)) (Y := (Circle)))
private theorem fact1516 : TopologyByExample.DSpace (sp53) :=
  propLogic87 _ _ _ Shared02.fact745 Shared03.fact176 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (Circle)))
private theorem fact1517 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic22 _ _ _ Shared02.fact754 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (Circle)))
private theorem fact1518 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic22 _ _ _ Shared02.fact751 («conditional_rule.sum-sober» (X := (sp64)) (Y := (Circle)))
private theorem fact1519 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic17 _ _ _ Shared03.fact159 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (Circle)))
private theorem fact1520 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic17 _ _ _ Shared03.fact183 («conditional_rule.sum-scott» (X := (sp64)) (Y := (Circle)))
private theorem fact1521 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic17 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (Circle)))
private theorem fact1522 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic17 _ _ _ Shared03.fact169 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (Circle)))
private theorem fact1523 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic87 _ _ _ Shared02.fact743 Shared03.fact173 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (Circle)))
private theorem fact1524 : CompactSpace (sp53) :=
  propLogic87 _ _ _ Shared02.fact741 Shared03.fact161 («conditional_rule.sum-compact» (X := (sp64)) (Y := (Circle)))
private theorem fact1525 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic22 _ _ _ Shared02.fact747 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (Circle)))
private theorem fact1526 : ¬(PrespectralSpace (sp53)) :=
  propLogic17 _ _ _ Shared03.fact163 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (Circle)))
private theorem fact1527 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic22 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (Circle)))
private theorem fact1528 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic17 _ _ _ Shared03.fact182 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (Circle)))
private theorem fact1529 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic17 _ _ _ Shared03.fact162 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (Circle)))
private theorem fact1530 : ¬(Finite (sp53)) :=
  propLogic17 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (sp64)) (Y := (Circle)))
private theorem fact1531 : ¬(Countable (sp53)) :=
  propLogic17 _ _ _ Shared03.fact175 («conditional_rule.sum-countable» (X := (sp64)) (Y := (Circle)))
private theorem fact1532 : FirstCountableTopology (sp53) :=
  propLogic87 _ _ _ Shared02.fact746 Shared03.fact178 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (Circle)))
private theorem fact1533 : SecondCountableTopology (sp53) :=
  propLogic87 _ _ _ Shared02.fact750 Shared03.fact181 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (Circle)))
private theorem fact1534 : ¬(BaireSpace (sp53)) :=
  propLogic22 _ _ _ Shared02.fact738 («conditional_rule.sum-baire» (X := (sp64)) (Y := (Circle)))
private theorem fact1535 : T0Space (sp53) :=
  propLogic87 _ _ _ Shared02.fact753 Shared03.fact180 («conditional_rule.sum-t0» (X := (sp64)) (Y := (Circle)))
private theorem fact1536 : TopologyByExample.TDSpace (sp27) :=
  propLogic87 _ _ _ Shared02.fact818 Shared03.fact168 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1537 : ¬(T1Space (sp27)) :=
  propLogic22 _ _ _ Shared02.fact821 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1538 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic22 _ _ _ Shared02.fact808 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1539 : ¬(T2Space (sp27)) :=
  propLogic22 _ _ _ Shared02.fact822 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1540 : TopologyByExample.DSpace (sp27) :=
  propLogic87 _ _ _ Shared02.fact804 Shared03.fact176 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1541 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic22 _ _ _ Shared02.fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1542 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic22 _ _ _ Shared02.fact816 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1543 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic17 _ _ _ Shared03.fact159 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1544 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact183 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1545 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1546 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact169 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1547 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic87 _ _ _ Shared02.fact801 Shared03.fact173 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1548 : CompactSpace (sp27) :=
  propLogic87 _ _ _ Shared02.fact799 Shared03.fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1549 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic22 _ _ _ Shared02.fact810 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1550 : ¬(PrespectralSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact163 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1551 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic22 _ _ _ Shared02.fact798 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1552 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1553 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact162 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1554 : ¬(Finite (sp27)) :=
  propLogic17 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1555 : ¬(Countable (sp27)) :=
  propLogic17 _ _ _ Shared03.fact175 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1556 : FirstCountableTopology (sp27) :=
  propLogic87 _ _ _ Shared02.fact806 Shared03.fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1557 : SecondCountableTopology (sp27) :=
  propLogic87 _ _ _ Shared02.fact813 Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1558 : BaireSpace (sp27) :=
  propLogic87 _ _ _ Shared02.fact796 Shared03.fact167 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1559 : T0Space (sp27) :=
  propLogic87 _ _ _ Shared02.fact820 Shared03.fact180 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1560 : TopologyByExample.TDSpace (sp54) :=
  propLogic87 _ _ _ Shared00.fact386 Shared03.fact168 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1561 : T1Space (sp54) :=
  propLogic87 _ _ _ Shared01.fact528 Shared03.fact156 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic22 _ _ _ Shared00.fact382 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1563 : ¬(T2Space (sp54)) :=
  propLogic22 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1564 : TopologyByExample.DSpace (sp54) :=
  propLogic87 _ _ _ Shared00.fact378 Shared03.fact176 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1565 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic22 _ _ _ Shared01.fact537 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1566 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic22 _ _ _ Shared00.fact385 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1567 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic17 _ _ _ Shared03.fact159 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1568 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact183 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1569 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact164 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1570 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact169 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1571 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic87 _ _ _ Shared01.fact524 Shared03.fact173 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1572 : CompactSpace (sp54) :=
  propLogic87 _ _ _ Shared01.fact522 Shared03.fact161 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1573 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic22 _ _ _ Shared01.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1574 : ¬(PrespectralSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact163 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1575 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic22 _ _ _ Shared01.fact520 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1576 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact182 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic17 _ _ _ Shared03.fact162 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1578 : ¬(Finite (sp54)) :=
  propLogic17 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1579 : ¬(Countable (sp54)) :=
  propLogic17 _ _ _ Shared03.fact175 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1580 : FirstCountableTopology (sp54) :=
  propLogic87 _ _ _ Shared01.fact532 Shared03.fact178 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1581 : SecondCountableTopology (sp54) :=
  propLogic87 _ _ _ Shared00.fact384 Shared03.fact181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1582 : ¬(BaireSpace (sp54)) :=
  propLogic22 _ _ _ Shared00.fact366 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
private theorem fact1583 : T0Space (sp54) :=
  propLogic87 _ _ _ Shared01.fact541 Shared03.fact180 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) (Y := (Circle)))
-- 00000000000111110001000: sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact162, fact0, fact1, fact2, Shared02.fact132, Shared02.fact170, Shared02.fact158, Shared02.fact94, Shared02.fact151, Shared02.fact97, Shared02.fact101, Shared02.fact122, Shared02.fact112, Shared02.fact145, fact3, Shared02.fact107, Shared02.fact148, fact4, Shared02.fact136, Shared02.fact129, Shared02.fact139, Shared02.fact154, fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (587776 : Nat).testBit i.val) :=
  Core.mk_realises 587776 (dec_false Shared02.fact162) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false Shared02.fact132) (dec_false Shared02.fact170) (dec_false Shared02.fact158) (dec_false Shared02.fact94) (dec_false Shared02.fact151) (dec_false Shared02.fact97) (dec_false Shared02.fact101) (dec_true Shared02.fact122) (dec_true Shared02.fact112) (dec_true Shared02.fact145) (dec_true fact3) (dec_true Shared02.fact107) (dec_false Shared02.fact148) (dec_false fact4) (dec_false Shared02.fact136) (dec_true Shared02.fact129) (dec_false Shared02.fact139) (dec_false Shared02.fact154) (dec_false fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587776 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact166, realises200⟩
-- 10000000000111110001000: sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness201 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises201 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (587777 : Nat).testBit i.val) :=
  Core.mk_realises 587777 (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_true fact17) (dec_true fact18) (dec_true fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow201 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587777 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact29, realises201⟩
-- 00000000001101000000100: sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness233 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises233 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  Core.mk_realises 1059840 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_true fact41) (dec_false fact42) (dec_true fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow233 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059840 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact53, realises233⟩
-- 00000000001111000000100: open-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness241 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact54, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises241 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  Core.mk_realises 1063936 (dec_false fact54) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_false fact77) (dec_false fact78)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow241 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact79, realises241⟩
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact80, fact81, fact82, fact83, fact85, fact87, fact89, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact109, fact110, fact112, fact114, fact116, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact90) (dec_false fact92) (dec_true fact94) (dec_true fact96) (dec_true fact98) (dec_false fact100) (dec_true fact102) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact120, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact121, fact122, fact123, fact124, fact84, fact86, fact88, fact125, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact126, fact127, fact111, fact113, fact115, fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_true fact125) (dec_false fact91) (dec_true fact93) (dec_true fact95) (dec_true fact97) (dec_false fact99) (dec_true fact101) (dec_true fact103) (dec_false fact105) (dec_false fact107) (dec_false fact126) (dec_false fact127) (dec_false fact111) (dec_true fact113) (dec_false fact115) (dec_false fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact119, realises250⟩
-- 00000000011111100000100: sum(product(poset-two-zeros, nat-top-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  Core.mk_realises 1080832 (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_true fact137) (dec_true fact138) (dec_true fact139) (dec_true fact140) (dec_true fact141) (dec_true fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact151, realises259⟩
-- 10000001011111100000100: sum(poset-two-zeros, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  Core.mk_realises 1080961 (dec_true fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_true fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_true fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact175, realises260⟩
-- 00000000001101010000100: sum(real-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness285 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises285 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  Core.mk_realises 1092608 (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_false fact188) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact199, realises285⟩
-- 00000000001111010000100: open-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness293 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) := ⟨fact200, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises293 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  Core.mk_realises 1096704 (dec_false fact200) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_true fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact224, realises293⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact225, fact226, fact227, fact228, fact230, fact232, fact234, fact235, fact237, fact239, fact241, fact243, fact245, fact247, fact249, fact251, fact253, fact254, fact255, fact257, fact259, fact261, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact230) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact237) (dec_true fact239) (dec_true fact241) (dec_true fact243) (dec_false fact245) (dec_true fact247) (dec_true fact249) (dec_true fact251) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact257) (dec_true fact259) (dec_false fact261) (dec_false fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact265, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact266, fact267, fact268, fact269, fact229, fact231, fact233, fact270, fact236, fact238, fact240, fact242, fact244, fact246, fact248, fact250, fact252, fact271, fact272, fact256, fact258, fact260, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact229) (dec_false fact231) (dec_false fact233) (dec_true fact270) (dec_false fact236) (dec_true fact238) (dec_true fact240) (dec_true fact242) (dec_false fact244) (dec_true fact246) (dec_true fact248) (dec_true fact250) (dec_false fact252) (dec_false fact271) (dec_false fact272) (dec_false fact256) (dec_true fact258) (dec_false fact260) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact264, realises302⟩
-- 00000000011111111000100: sum(nat-top-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness318 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises318 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  Core.mk_realises 1179136 (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_true fact282) (dec_true fact283) (dec_true fact284) (dec_true fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow318 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact296, realises318⟩
-- 10000001011111111000100: product(closed-ray-omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness319 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact963, Shared00.fact966, Shared00.fact955, Shared00.fact968, Shared00.fact946, Shared00.fact969, Shared00.fact961, Shared00.fact925, Shared00.fact957, Shared00.fact927, Shared00.fact931, Shared00.fact941, Shared00.fact936, Shared00.fact956, Shared00.fact938, Shared00.fact934, Shared00.fact933, Shared00.fact973, Shared00.fact949, Shared00.fact944, Shared00.fact951, Shared00.fact959, Shared00.fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises319 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  Core.mk_realises 1179265 (dec_true Shared00.fact963) (dec_false Shared00.fact966) (dec_false Shared00.fact955) (dec_false Shared00.fact968) (dec_false Shared00.fact946) (dec_false Shared00.fact969) (dec_false Shared00.fact961) (dec_true Shared00.fact925) (dec_false Shared00.fact957) (dec_true Shared00.fact927) (dec_true Shared00.fact931) (dec_true Shared00.fact941) (dec_true Shared00.fact936) (dec_true Shared00.fact956) (dec_true Shared00.fact938) (dec_true Shared00.fact934) (dec_true Shared00.fact933) (dec_false Shared00.fact973) (dec_false Shared00.fact949) (dec_false Shared00.fact944) (dec_true Shared00.fact951) (dec_false Shared00.fact959) (dec_false Shared00.fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact964, realises319⟩
-- 00000000001101000000110: sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness345 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact316, fact317, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises345 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  Core.mk_realises 3156992 (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact316) (dec_false fact317) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow345 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact324, realises345⟩
-- 00000000001111000000110: open-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness353 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact325, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises353 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  Core.mk_realises 3161088 (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow353 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact349, realises353⟩
-- 00000000000111100000110: sum(nat-top-scott, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness363 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises363 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  Core.mk_realises 3176448 (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow363 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact373, realises363⟩
-- 10000000000111100000110: product(cantor-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness364 : (TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact1000, Shared01.fact1003, Shared01.fact994, Shared01.fact1004, Shared01.fact991, Shared01.fact1005, Shared01.fact999, Shared01.fact980, Shared01.fact997, Shared01.fact981, Shared01.fact984, Shared01.fact989, Shared01.fact986, Shared01.fact995, Shared01.fact988, Shared01.fact985, Shared01.fact996, Shared01.fact1006, Shared01.fact992, Shared01.fact990, Shared01.fact993, Shared01.fact998, Shared01.fact983⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises364 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  Core.mk_realises 3176449 (dec_true Shared01.fact1000) (dec_false Shared01.fact1003) (dec_false Shared01.fact994) (dec_false Shared01.fact1004) (dec_false Shared01.fact991) (dec_false Shared01.fact1005) (dec_false Shared01.fact999) (dec_false Shared01.fact980) (dec_false Shared01.fact997) (dec_false Shared01.fact981) (dec_false Shared01.fact984) (dec_true Shared01.fact989) (dec_true Shared01.fact986) (dec_true Shared01.fact995) (dec_true Shared01.fact988) (dec_false Shared01.fact985) (dec_false Shared01.fact996) (dec_false Shared01.fact1006) (dec_false Shared01.fact992) (dec_false Shared01.fact990) (dec_true Shared01.fact993) (dec_true Shared01.fact998) (dec_false Shared01.fact983)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1001, realises364⟩
-- 00001000000111100000110: sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness365 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises365 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  Core.mk_realises 3176464 (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_false fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow365 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact397, realises365⟩
-- 10001000000111100000110: open-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness366 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨Shared00.fact727, Shared00.fact732, Shared00.fact711, Shared00.fact733, Shared00.fact700, Shared00.fact735, Shared00.fact723, Shared00.fact677, Shared00.fact717, Shared00.fact681, Shared00.fact690, fact398, fact399, fact400, fact401, Shared00.fact693, Shared00.fact714, Shared00.fact736, Shared00.fact703, Shared00.fact696, Shared00.fact709, Shared00.fact719, Shared00.fact688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises366 : Core.studyRow (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  Core.mk_realises 3176465 (dec_true Shared00.fact727) (dec_false Shared00.fact732) (dec_false Shared00.fact711) (dec_false Shared00.fact733) (dec_true Shared00.fact700) (dec_false Shared00.fact735) (dec_false Shared00.fact723) (dec_false Shared00.fact677) (dec_false Shared00.fact717) (dec_false Shared00.fact681) (dec_false Shared00.fact690) (dec_true fact398) (dec_true fact399) (dec_true fact400) (dec_true fact401) (dec_false Shared00.fact693) (dec_false Shared00.fact714) (dec_false Shared00.fact736) (dec_false Shared00.fact703) (dec_false Shared00.fact696) (dec_true Shared00.fact709) (dec_true Shared00.fact719) (dec_false Shared00.fact688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow366 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176465 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared00.fact731, realises366⟩
-- 11001000000111100000110: product(cofinite-naturals, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness367 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact981, Shared02.fact983, Shared02.fact975, Shared02.fact984, Shared02.fact972, Shared02.fact985, Shared02.fact980, Shared02.fact963, Shared02.fact978, Shared02.fact964, Shared02.fact966, Shared02.fact970, Shared02.fact968, Shared02.fact976, Shared02.fact969, Shared02.fact967, Shared02.fact977, Shared02.fact986, Shared02.fact973, Shared02.fact971, Shared02.fact974, Shared02.fact979, Shared02.fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises367 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  Core.mk_realises 3176467 (dec_true Shared02.fact981) (dec_true Shared02.fact983) (dec_false Shared02.fact975) (dec_false Shared02.fact984) (dec_true Shared02.fact972) (dec_false Shared02.fact985) (dec_false Shared02.fact980) (dec_false Shared02.fact963) (dec_false Shared02.fact978) (dec_false Shared02.fact964) (dec_false Shared02.fact966) (dec_true Shared02.fact970) (dec_true Shared02.fact968) (dec_true Shared02.fact976) (dec_true Shared02.fact969) (dec_false Shared02.fact967) (dec_false Shared02.fact977) (dec_false Shared02.fact986) (dec_false Shared02.fact973) (dec_false Shared02.fact971) (dec_true Shared02.fact974) (dec_true Shared02.fact979) (dec_false Shared02.fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow367 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176467 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact982, realises367⟩
-- 00000000000101110000110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(discrete-naturals, cantor-set)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness403 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))))) := ⟨fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises403 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))) = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  Core.mk_realises 3205120 (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_true fact423) (dec_false fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow403 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((ℕ) × (ℕ → Bool)))), inferInstance, fact425, realises403⟩
-- 10000000000111110000110: sum(cantor-set, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness412 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises412 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  Core.mk_realises 3209217 (dec_true fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_true fact437) (dec_true fact438) (dec_true fact439) (dec_true fact440) (dec_true fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_true fact447) (dec_false fact448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow412 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209217 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact449, realises412⟩
-- 00000000011101100001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness440 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact470, fact471, fact472, fact473⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises440 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  Core.mk_realises 3698176 (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_true fact460) (dec_true fact461) (dec_false fact462) (dec_true fact463) (dec_true fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_true fact470) (dec_true fact471) (dec_true fact472) (dec_false fact473)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow440 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact474, realises440⟩
-- 10000001011101100001110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness441 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises441 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  Core.mk_realises 3698305 (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact485) (dec_false fact486) (dec_true fact487) (dec_true fact488) (dec_true fact489) (dec_false fact490) (dec_true fact491) (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_true fact498) (dec_true fact499) (dec_false fact500)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow441 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact501, realises441⟩
-- 00000000011111100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness450 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact519, fact520, fact521, fact522, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises450 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  Core.mk_realises 3702272 (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_true fact512) (dec_true fact513) (dec_true fact514) (dec_true fact515) (dec_true fact516) (dec_false fact517) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_true fact522) (dec_true fact523) (dec_true fact524) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow450 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact526, realises450⟩
-- 10000001011111100001110: sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness451 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact475, fact527, fact528, fact529, Shared01.fact1600, Shared01.fact1614, Shared01.fact1611, fact484, Shared01.fact1607, Shared01.fact1584, Shared01.fact1589, Shared01.fact1599, Shared01.fact1594, Shared01.fact1605, Shared01.fact1597, Shared01.fact1592, fact518, fact530, fact531, fact469, Shared01.fact1603, Shared01.fact1610, Shared01.fact1585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises451 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  Core.mk_realises 3702401 (dec_true fact475) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false Shared01.fact1600) (dec_false Shared01.fact1614) (dec_false Shared01.fact1611) (dec_true fact484) (dec_false Shared01.fact1607) (dec_true Shared01.fact1584) (dec_true Shared01.fact1589) (dec_true Shared01.fact1599) (dec_true Shared01.fact1594) (dec_true Shared01.fact1605) (dec_true Shared01.fact1597) (dec_false Shared01.fact1592) (dec_false fact518) (dec_false fact530) (dec_false fact531) (dec_true fact469) (dec_true Shared01.fact1603) (dec_true Shared01.fact1610) (dec_false Shared01.fact1585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow451 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared01.fact1613, realises451⟩
-- 00000000000111110001110: sum(closed-ray-bounded-rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness478 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises478 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  Core.mk_realises 3733504 (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true fact543) (dec_true fact544) (dec_true fact545) (dec_true fact546) (dec_true fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_true fact552) (dec_true fact553) (dec_false fact554)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow478 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact555, realises478⟩
-- 10000000000111110001110: sum(cofinite-naturals, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness479 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises479 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  Core.mk_realises 3733505 (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_true fact568) (dec_true fact569) (dec_true fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_true fact577) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow479 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact579, realises479⟩
-- 00000000011111110001110: sum(nat-top-scott, sum(nat-upper-alexandrov, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness484 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) := ⟨fact580, fact581, fact582, fact583, fact585, fact587, fact589, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact609, fact610, fact612, fact614, fact616, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises484 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  Core.mk_realises 3735040 (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact590) (dec_false fact592) (dec_true fact594) (dec_true fact596) (dec_true fact598) (dec_true fact600) (dec_true fact602) (dec_true fact604) (dec_true fact606) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact612) (dec_true fact614) (dec_true fact616) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow484 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact620, realises484⟩
-- 10000001011111110001110: sum(nat-upper-alexandrov, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness485 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact621, fact622, fact623, fact624, fact584, fact586, fact588, fact625, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact626, fact627, fact611, fact613, fact615, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises485 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  Core.mk_realises 3735169 (dec_true fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_true fact625) (dec_false fact591) (dec_true fact593) (dec_true fact595) (dec_true fact597) (dec_true fact599) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_false fact607) (dec_false fact626) (dec_false fact627) (dec_true fact611) (dec_true fact613) (dec_true fact615) (dec_false fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow485 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact619, realises485⟩
-- 00001100000000000000001: sum(cocountable-reals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness504 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact628, fact629, fact630, fact633, fact636, fact640, fact642, fact646, fact649, fact652, fact653, fact656, fact660, fact664, fact668, fact669, fact672, fact673, fact674, fact677, fact681, fact683, fact685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises504 : Core.studyRow ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  Core.mk_realises 4194352 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact633) (dec_true fact636) (dec_true fact640) (dec_false fact642) (dec_false fact646) (dec_false fact649) (dec_false fact652) (dec_false fact653) (dec_false fact656) (dec_false fact660) (dec_false fact664) (dec_false fact668) (dec_false fact669) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact677) (dec_false fact681) (dec_false fact683) (dec_true fact685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow504 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact686, realises504⟩
-- 10001100000000000000001: closed-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness505 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact688, fact691, fact692, fact693, fact695, fact697, fact699, fact701, fact703, fact705, fact707, fact709, fact711, fact713, fact715, fact717, fact719, fact720, fact722, fact724, fact726, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises505 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  Core.mk_realises 4194353 (dec_true fact688) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact695) (dec_true fact697) (dec_false fact699) (dec_false fact701) (dec_false fact703) (dec_false fact705) (dec_false fact707) (dec_false fact709) (dec_false fact711) (dec_false fact713) (dec_false fact715) (dec_false fact717) (dec_false fact719) (dec_false fact720) (dec_false fact722) (dec_false fact724) (dec_false fact726) (dec_false fact728) (dec_true fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow505 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194353 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact731, realises505⟩
-- 11001100000000000000001: sum(telophase, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness506 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact687, fact732, fact733, fact734, fact694, fact696, fact698, fact700, fact702, fact704, fact706, fact708, fact710, fact712, fact714, fact716, fact718, fact735, fact721, fact723, fact725, fact727, fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises506 : Core.studyRow ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  Core.mk_realises 4194355 (dec_true fact687) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_true fact694) (dec_true fact696) (dec_false fact698) (dec_false fact700) (dec_false fact702) (dec_false fact704) (dec_false fact706) (dec_false fact708) (dec_false fact710) (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact718) (dec_false fact735) (dec_false fact721) (dec_false fact723) (dec_false fact725) (dec_false fact727) (dec_true fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow506 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194355 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact730, realises506⟩
-- 00001100000010000000001: open-extension(sum(cocountable-reals, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness518 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact737, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises518 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  Core.mk_realises 4198448 (dec_false fact737) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow518 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.CocountableTopology ℝ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact762, realises518⟩
-- 10001100000010000000001: open-extension(sum(telophase, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness519 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises519 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  Core.mk_realises 4198449 (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow519 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198449 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact786, realises519⟩
-- 00001100000000010000001: sum(spec-reals, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness583 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises583 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  Core.mk_realises 4227120 (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow583 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact811, realises583⟩
-- 10001100000000010000001: closed-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness584 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises584 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  Core.mk_realises 4227121 (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_true fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow584 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227121 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact835, realises584⟩
-- 11001100000000010000001: sum(opc-arens-fort, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness585 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (T1Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ))) := ⟨fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises585 : Core.studyRow ((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  Core.mk_realises 4227123 (dec_true fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow585 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227123 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.ArensFort) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact859, realises585⟩
-- 11101100000000010000001: cocountable-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness586 : (TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (T1Space (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(T2Space (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(CompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.CocountableTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Finite (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(Countable (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ))) ∧ (BaireSpace (TopologyByExample.CocountableTopology ℝ)) := ⟨fact647, fact634, fact638, fact632, fact635, fact639, fact641, fact645, fact648, fact651, fact650, fact655, fact659, fact663, fact667, fact802, fact671, fact666, fact670, fact676, fact680, fact682, fact684⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises586 : Core.studyRow (TopologyByExample.CocountableTopology ℝ) = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  Core.mk_realises 4227127 (dec_true fact647) (dec_true fact634) (dec_true fact638) (dec_false fact632) (dec_true fact635) (dec_true fact639) (dec_false fact641) (dec_false fact645) (dec_false fact648) (dec_false fact651) (dec_false fact650) (dec_false fact655) (dec_false fact659) (dec_false fact663) (dec_false fact667) (dec_true fact802) (dec_false fact671) (dec_false fact666) (dec_false fact670) (dec_false fact676) (dec_false fact680) (dec_false fact682) (dec_true fact684)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow586 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227127 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CocountableTopology ℝ), inferInstance, fact654, realises586⟩
-- 00001100000010010000001: open-extension(sum(spec-reals, cocountable-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness600 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact860, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises600 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))) = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  Core.mk_realises 4231216 (dec_false fact860) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_true fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_false fact875) (dec_false fact876) (dec_true fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow600 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.CocountableTopology ℝ))), inferInstance, fact885, realises600⟩
-- 10001100000010010000001: open-extension(cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness601 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ))) := ⟨fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises601 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  Core.mk_realises 4231217 (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow601 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231217 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact909, realises601⟩
-- 00000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness732 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact163, Shared02.fact168, Shared02.fact143, Shared02.fact169, Shared02.fact133, Shared02.fact171, Shared02.fact159, Shared02.fact95, Shared02.fact152, Shared02.fact98, Shared02.fact102, Shared02.fact123, Shared02.fact113, Shared02.fact146, fact910, Shared02.fact108, Shared02.fact149, Shared02.fact172, Shared02.fact137, Shared02.fact130, Shared02.fact140, Shared02.fact155, Shared02.fact99⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises732 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  Core.mk_realises 4782080 (dec_false Shared02.fact163) (dec_false Shared02.fact168) (dec_false Shared02.fact143) (dec_false Shared02.fact169) (dec_false Shared02.fact133) (dec_false Shared02.fact171) (dec_false Shared02.fact159) (dec_false Shared02.fact95) (dec_false Shared02.fact152) (dec_false Shared02.fact98) (dec_false Shared02.fact102) (dec_true Shared02.fact123) (dec_true Shared02.fact113) (dec_true Shared02.fact146) (dec_true fact910) (dec_true Shared02.fact108) (dec_false Shared02.fact149) (dec_false Shared02.fact172) (dec_false Shared02.fact137) (dec_true Shared02.fact130) (dec_false Shared02.fact140) (dec_false Shared02.fact155) (dec_true Shared02.fact99)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow732 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared02.fact167, realises732⟩
-- 10000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness733 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact911, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises733 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  Core.mk_realises 4782081 (dec_true fact911) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_true fact924) (dec_true fact925) (dec_true fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow733 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact935, realises733⟩
-- 00000000001101000000101: closed-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness765 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises765 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  Core.mk_realises 5254144 (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_true fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow765 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact959, realises765⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_true fact969) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_true fact973) (dec_true fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact983, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact993, fact994, fact996, fact997, fact998, fact999, fact1000, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_true fact993) (dec_false fact994) (dec_true fact996) (dec_true fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_false fact1009) (dec_true fact1010)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1011, realises790⟩
-- 00000000000111100000101: sum(nat-top-scott, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness795 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises795 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  Core.mk_realises 5273600 (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_true fact1032) (dec_false fact1033) (dec_true fact1034)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow795 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1035, realises795⟩
-- 10000000000111100000101: product(closed-ray-omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness796 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact955, Shared02.fact958, Shared02.fact941, Shared02.fact960, Shared02.fact933, Shared02.fact961, Shared02.fact953, Shared02.fact910, Shared02.fact946, Shared02.fact913, Shared02.fact918, Shared02.fact929, Shared02.fact922, Shared02.fact942, Shared02.fact925, Shared02.fact919, Shared02.fact944, Shared02.fact962, Shared02.fact935, Shared02.fact931, Shared02.fact939, Shared02.fact949, Shared02.fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises796 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  Core.mk_realises 5273601 (dec_true Shared02.fact955) (dec_false Shared02.fact958) (dec_false Shared02.fact941) (dec_false Shared02.fact960) (dec_false Shared02.fact933) (dec_false Shared02.fact961) (dec_false Shared02.fact953) (dec_false Shared02.fact910) (dec_false Shared02.fact946) (dec_false Shared02.fact913) (dec_false Shared02.fact918) (dec_true Shared02.fact929) (dec_true Shared02.fact922) (dec_true Shared02.fact942) (dec_true Shared02.fact925) (dec_false Shared02.fact919) (dec_false Shared02.fact944) (dec_false Shared02.fact962) (dec_false Shared02.fact935) (dec_false Shared02.fact931) (dec_true Shared02.fact939) (dec_false Shared02.fact949) (dec_true Shared02.fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow796 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact956, realises796⟩
-- 00000000011111100000101: sum(nat-top-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness804 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises804 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  Core.mk_realises 5275136 (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_true fact1058)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow804 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1059, realises804⟩
-- 10000001011111100000101: product(closed-ray-omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness805 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact984, Shared03.fact927, Shared03.fact918, Shared03.fact928, Shared03.fact914, Shared03.fact929, Shared03.fact924, fact992, Shared03.fact922, fact995, Shared03.fact906, Shared03.fact912, Shared03.fact910, Shared03.fact919, fact1001, Shared03.fact908, Shared03.fact921, Shared03.fact930, Shared03.fact915, Shared03.fact913, Shared03.fact917, Shared03.fact923, Shared03.fact905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises805 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  Core.mk_realises 5275265 (dec_true fact984) (dec_false Shared03.fact927) (dec_false Shared03.fact918) (dec_false Shared03.fact928) (dec_false Shared03.fact914) (dec_false Shared03.fact929) (dec_false Shared03.fact924) (dec_true fact992) (dec_false Shared03.fact922) (dec_true fact995) (dec_true Shared03.fact906) (dec_true Shared03.fact912) (dec_true Shared03.fact910) (dec_true Shared03.fact919) (dec_true fact1001) (dec_false Shared03.fact908) (dec_false Shared03.fact921) (dec_false Shared03.fact930) (dec_false Shared03.fact915) (dec_false Shared03.fact913) (dec_true Shared03.fact917) (dec_false Shared03.fact923) (dec_true Shared03.fact905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow805 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact926, realises805⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1083, realises834⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_true fact1094) (dec_true fact1095) (dec_false fact1096) (dec_true fact1097) (dec_true fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1107, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_false fact1116) (dec_true fact1117) (dec_true fact1118) (dec_true fact1119) (dec_false fact1120) (dec_true fact1121) (dec_true fact1122) (dec_true fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_true fact1128) (dec_false fact1129) (dec_true fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1131, realises858⟩
-- 00000000011111111000101: product(closed-ray-omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness880 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact886, Shared03.fact889, Shared03.fact879, Shared03.fact891, Shared03.fact870, Shared03.fact892, Shared03.fact885, Shared03.fact845, Shared03.fact881, Shared03.fact848, Shared03.fact854, Shared03.fact865, Shared03.fact859, Shared03.fact880, Shared03.fact862, Shared03.fact857, Shared03.fact856, Shared03.fact896, Shared03.fact873, Shared03.fact868, Shared03.fact875, Shared03.fact883, Shared03.fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises880 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  Core.mk_realises 5373440 (dec_false Shared03.fact886) (dec_false Shared03.fact889) (dec_false Shared03.fact879) (dec_false Shared03.fact891) (dec_false Shared03.fact870) (dec_false Shared03.fact892) (dec_false Shared03.fact885) (dec_false Shared03.fact845) (dec_false Shared03.fact881) (dec_true Shared03.fact848) (dec_true Shared03.fact854) (dec_true Shared03.fact865) (dec_true Shared03.fact859) (dec_true Shared03.fact880) (dec_true Shared03.fact862) (dec_true Shared03.fact857) (dec_true Shared03.fact856) (dec_false Shared03.fact896) (dec_false Shared03.fact873) (dec_false Shared03.fact868) (dec_true Shared03.fact875) (dec_false Shared03.fact883) (dec_true Shared03.fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow880 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact887, realises880⟩
-- 10000001011111111000101: closed-ray-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness881 : (TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := ⟨Shared02.fact954, Shared03.fact888, Shared03.fact878, Shared03.fact890, Shared03.fact869, Shared03.fact877, Shared03.fact884, Shared03.fact846, Shared03.fact871, Shared03.fact847, Shared03.fact853, Shared03.fact864, Shared03.fact858, Shared03.fact863, Shared03.fact860, Shared01.fact472, Shared03.fact855, Shared03.fact895, Shared03.fact872, Shared03.fact867, Shared03.fact874, Shared03.fact882, Shared03.fact849⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises881 : Core.studyRow (Topology.WithUpperSet TopologyByExample.OmegaOne) = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  Core.mk_realises 5373569 (dec_true Shared02.fact954) (dec_false Shared03.fact888) (dec_false Shared03.fact878) (dec_false Shared03.fact890) (dec_false Shared03.fact869) (dec_false Shared03.fact877) (dec_false Shared03.fact884) (dec_true Shared03.fact846) (dec_false Shared03.fact871) (dec_true Shared03.fact847) (dec_true Shared03.fact853) (dec_true Shared03.fact864) (dec_true Shared03.fact858) (dec_true Shared03.fact863) (dec_true Shared03.fact860) (dec_true Shared01.fact472) (dec_true Shared03.fact855) (dec_false Shared03.fact895) (dec_false Shared03.fact872) (dec_false Shared03.fact867) (dec_true Shared03.fact874) (dec_false Shared03.fact882) (dec_true Shared03.fact849)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow881 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet TopologyByExample.OmegaOne), inferInstance, Shared03.fact876, realises881⟩
-- 00000000001101000000111: closed-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness912 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises912 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  Core.mk_realises 7351296 (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_true fact1152) (dec_true fact1153) (dec_true fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow912 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1155, realises912⟩
-- 00000000001111000000111: sum(unit-interval-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness924 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises924 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  Core.mk_realises 7355392 (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow924 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1179, realises924⟩
-- 00001000000111100000111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness941 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1180, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises941 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  Core.mk_realises 7370768 (dec_false fact1180) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow941 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1205, realises941⟩
-- 10001000000111100000111: closed-extension(product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness942 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1206, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises942 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  Core.mk_realises 7370769 (dec_true fact1206) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_true fact1221) (dec_true fact1222) (dec_true fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_true fact1230) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow942 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370769 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1232, realises942⟩
-- 00001110000111100000111: product(cantor-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness943 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.fact977, fact1233, fact1234, fact1235, Shared01.fact972, Shared01.fact979, Shared01.fact976, Shared01.fact962, Shared01.fact975, Shared01.fact963, Shared01.fact967, Shared01.fact971, Shared01.fact969, Shared01.fact974, Shared01.fact970, Shared01.fact968, fact1236, fact1237, fact1238, fact1239, Shared01.fact973, fact1240, Shared01.fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises943 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  Core.mk_realises 7370864 (dec_false Shared01.fact977) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true Shared01.fact972) (dec_true Shared01.fact979) (dec_true Shared01.fact976) (dec_false Shared01.fact962) (dec_false Shared01.fact975) (dec_false Shared01.fact963) (dec_false Shared01.fact967) (dec_true Shared01.fact971) (dec_true Shared01.fact969) (dec_true Shared01.fact974) (dec_true Shared01.fact970) (dec_false Shared01.fact968) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true Shared01.fact973) (dec_true fact1240) (dec_true Shared01.fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow943 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact978, realises943⟩
-- 10001110000111100000111: open-extension(cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness944 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises944 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  Core.mk_realises 7370865 (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_true fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow944 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370865 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1264, realises944⟩
-- 11001110000111100000111: cantor-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness945 : (TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (T1Space TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(T2Space TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (CompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (PrespectralSpace TopologyByExample.CantorTwoOriginsSpace) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Finite TopologyByExample.CantorTwoOriginsSpace)) ∧ (¬(Countable TopologyByExample.CantorTwoOriginsSpace)) ∧ (FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace) ∧ (BaireSpace TopologyByExample.CantorTwoOriginsSpace) := ⟨Shared02.fact271, Shared03.fact1106, Shared02.fact940, Shared02.fact959, Shared03.fact1107, Shared03.fact1082, Shared03.fact1081, Shared02.fact908, Shared02.fact945, Shared02.fact912, Shared02.fact911, Shared03.fact1103, Shared02.fact921, Shared03.fact1080, Shared03.fact1079, Shared03.fact1086, Shared03.fact1110, Shared02.fact906, Shared02.fact934, Shared02.fact930, Shared02.fact938, Shared02.fact937, Shared01.fact10⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises945 : Core.studyRow (TopologyByExample.CantorTwoOriginsSpace) = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  Core.mk_realises 7370867 (dec_true Shared02.fact271) (dec_true Shared03.fact1106) (dec_false Shared02.fact940) (dec_false Shared02.fact959) (dec_true Shared03.fact1107) (dec_true Shared03.fact1082) (dec_true Shared03.fact1081) (dec_false Shared02.fact908) (dec_false Shared02.fact945) (dec_false Shared02.fact912) (dec_false Shared02.fact911) (dec_true Shared03.fact1103) (dec_true Shared02.fact921) (dec_true Shared03.fact1080) (dec_true Shared03.fact1079) (dec_false Shared03.fact1086) (dec_false Shared03.fact1110) (dec_false Shared02.fact906) (dec_false Shared02.fact934) (dec_false Shared02.fact930) (dec_true Shared02.fact938) (dec_true Shared02.fact937) (dec_true Shared01.fact10)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow945 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370867 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CantorTwoOriginsSpace), inferInstance, Shared03.fact1113, realises945⟩
-- 11111110000111010000111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness984 : (TopologyByExample.TDSpace Circle) ∧ (T1Space Circle) ∧ (TopologyByExample.KCSpace Circle) ∧ (T2Space Circle) ∧ (TopologyByExample.DSpace Circle) ∧ (TopologyByExample.WellFilteredSpace Circle) ∧ (TopologyByExample.SoberSpace Circle) ∧ (¬(AlexandrovDiscrete Circle)) ∧ (¬(TopologyByExample.ScottTopologySpace Circle)) ∧ (¬(TopologyByExample.BSpace Circle)) ∧ (¬(TopologyByExample.CSpace Circle)) ∧ (TopologyByExample.CoreCompactSpace Circle) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (¬(PrespectralSpace Circle)) ∧ (TopologyByExample.CoherentSpace Circle) ∧ (¬(TopologicalSpace.NoetherianSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (FirstCountableTopology Circle) ∧ (SecondCountableTopology Circle) ∧ (BaireSpace Circle) := ⟨Shared03.fact168, Shared03.fact156, Shared03.fact160, Shared03.fact155, Shared03.fact176, Shared03.fact185, Shared03.fact184, Shared03.fact159, Shared03.fact183, Shared03.fact164, Shared03.fact169, Shared03.fact173, Shared03.fact161, Shared03.fact172, Shared03.fact163, Shared03.fact170, Shared03.fact182, Shared03.fact162, Shared03.fact177, Shared03.fact175, Shared03.fact178, Shared03.fact181, Shared03.fact167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises984 : Core.studyRow (Circle) = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  Core.mk_realises 7387263 (dec_true Shared03.fact168) (dec_true Shared03.fact156) (dec_true Shared03.fact160) (dec_true Shared03.fact155) (dec_true Shared03.fact176) (dec_true Shared03.fact185) (dec_true Shared03.fact184) (dec_false Shared03.fact159) (dec_false Shared03.fact183) (dec_false Shared03.fact164) (dec_false Shared03.fact169) (dec_true Shared03.fact173) (dec_true Shared03.fact161) (dec_true Shared03.fact172) (dec_false Shared03.fact163) (dec_true Shared03.fact170) (dec_false Shared03.fact182) (dec_false Shared03.fact162) (dec_false Shared03.fact177) (dec_false Shared03.fact175) (dec_true Shared03.fact178) (dec_true Shared03.fact181) (dec_true Shared03.fact167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow984 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared03.fact180, realises984⟩
-- 10000000000111110000111: sum(cantor-set, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1002 : (TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1002 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  Core.mk_realises 7403521 (dec_true fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1002 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403521 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1288, realises1002⟩
-- 00001110000111110000111: sum(cantor-set, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1005 : (¬(TopologyByExample.TDSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1005 : Core.studyRow ((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  Core.mk_realises 7403632 (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_true fact1309) (dec_true fact1310) (dec_true fact1311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1005 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403632 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1312, realises1005⟩
-- 00000000011101100001111: sum(nat-top-scott, sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1037 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1313, fact1314, fact1315, fact1316, fact1318, fact1320, fact1322, fact1323, fact1325, fact1327, fact1329, fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1342, fact1343, fact1345, fact1347, fact1349, fact1351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1037 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  Core.mk_realises 7892480 (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_false fact1323) (dec_false fact1325) (dec_true fact1327) (dec_true fact1329) (dec_true fact1331) (dec_false fact1333) (dec_true fact1335) (dec_true fact1337) (dec_false fact1339) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1345) (dec_true fact1347) (dec_true fact1349) (dec_true fact1351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1037 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1353, realises1037⟩
-- 10000001011101100001111: sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1038 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1317, fact1319, fact1321, fact1358, fact1324, fact1326, fact1328, fact1330, fact1332, fact1334, fact1336, fact1338, fact1340, fact1359, fact1360, fact1344, fact1346, fact1348, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1038 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  Core.mk_realises 7892609 (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_true fact1358) (dec_false fact1324) (dec_true fact1326) (dec_true fact1328) (dec_true fact1330) (dec_false fact1332) (dec_true fact1334) (dec_true fact1336) (dec_false fact1338) (dec_false fact1340) (dec_false fact1359) (dec_false fact1360) (dec_true fact1344) (dec_true fact1346) (dec_true fact1348) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1038 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1352, realises1038⟩
-- 00000000011111100001111: sum(nat-top-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1052 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1052 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  Core.mk_realises 7896576 (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_true fact1373) (dec_true fact1374) (dec_true fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1052 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1384, realises1052⟩
-- 10000001011111100001111: product(closed-ray-bounded-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1053 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared00.fact909, Shared00.fact912, Shared00.fact898, Shared00.fact914, Shared00.fact892, Shared00.fact915, Shared00.fact905, fact483, Shared01.fact1606, Shared01.fact1583, Shared01.fact1588, Shared01.fact1598, Shared01.fact1593, Shared01.fact1604, Shared01.fact1596, Shared01.fact1591, fact315, Shared00.fact923, fact318, Shared00.fact890, Shared01.fact1602, Shared01.fact1609, Shared00.fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1053 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  Core.mk_realises 7896705 (dec_true Shared00.fact909) (dec_false Shared00.fact912) (dec_false Shared00.fact898) (dec_false Shared00.fact914) (dec_false Shared00.fact892) (dec_false Shared00.fact915) (dec_false Shared00.fact905) (dec_true fact483) (dec_false Shared01.fact1606) (dec_true Shared01.fact1583) (dec_true Shared01.fact1588) (dec_true Shared01.fact1598) (dec_true Shared01.fact1593) (dec_true Shared01.fact1604) (dec_true Shared01.fact1596) (dec_false Shared01.fact1591) (dec_false fact315) (dec_false Shared00.fact923) (dec_false fact318) (dec_true Shared00.fact890) (dec_true Shared01.fact1602) (dec_true Shared01.fact1609) (dec_true Shared00.fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1053 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact1612, realises1053⟩
-- 10000000000111110001111: closed-extension(sum(cofinite-naturals, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1086 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact1385, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1086 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  Core.mk_realises 7927809 (dec_true fact1385) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1086 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact1409, realises1086⟩
-- 00000000011111110001111: sum(nat-top-scott, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1093 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1093 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  Core.mk_realises 7929344 (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1093 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1433, realises1093⟩
-- 10000001011111110001111: closed-ray-bounded-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1094 : (TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := ⟨Shared03.fact487, Shared03.fact488, Shared03.fact484, Shared03.fact489, Shared03.fact479, Shared03.fact483, Shared03.fact486, Shared03.fact461, Shared03.fact485, Shared03.fact462, Shared03.fact464, Shared03.fact475, Shared03.fact466, Shared03.fact474, Shared03.fact467, Shared03.fact465, Shared03.fact470, Shared03.fact490, Shared03.fact481, Shared03.fact478, Shared03.fact482, Shared03.fact477, Shared03.fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1094 : Core.studyRow (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  Core.mk_realises 7929473 (dec_true Shared03.fact487) (dec_false Shared03.fact488) (dec_false Shared03.fact484) (dec_false Shared03.fact489) (dec_false Shared03.fact479) (dec_false Shared03.fact483) (dec_false Shared03.fact486) (dec_true Shared03.fact461) (dec_false Shared03.fact485) (dec_true Shared03.fact462) (dec_true Shared03.fact464) (dec_true Shared03.fact475) (dec_true Shared03.fact466) (dec_true Shared03.fact474) (dec_true Shared03.fact467) (dec_true Shared03.fact465) (dec_false Shared03.fact470) (dec_false Shared03.fact490) (dec_false Shared03.fact481) (dec_true Shared03.fact478) (dec_true Shared03.fact482) (dec_true Shared03.fact477) (dec_true Shared03.fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1094 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)), inferInstance, Shared03.fact476, realises1094⟩
-- 11001000000110000000000: sum(cofinite-point-countable-branch-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1227 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) := ⟨fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1227 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)) = (fun i ↦ (6163 : Nat).testBit i.val) :=
  Core.mk_realises 6163 (dec_true fact1434) (dec_true fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6163 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)), inferInstance, fact1457, realises1227⟩
-- 11001000000110000000001: sum(cofinite-point-duplicate-countable-branch-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1228 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) := ⟨fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1228 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)) = (fun i ↦ (4200467 : Nat).testBit i.val) :=
  Core.mk_realises 4200467 (dec_true fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200467 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)), inferInstance, fact1481, realises1228⟩
-- 11001000000010000000111: sum(sum(alexandroff-duplicate(cofinite-naturals), cofinite-point(metric-fan)), cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1248 : (TopologyByExample.TDSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (T1Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(T2Space (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (CompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(Finite (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (¬(Countable (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)))) ∧ (FirstCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (SecondCountableTopology (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) ∧ (BaireSpace (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool))) := ⟨fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1248 : Core.studyRow (((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)) = (fun i ↦ (7344147 : Nat).testBit i.val) :=
  Core.mk_realises 7344147 (dec_true fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344147 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) ⊕ (ℕ → Bool)), inferInstance, fact1505, realises1248⟩
-- 11001000000100000001110: coded-cylinder-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1261 : (TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point) ∧ (T1Space TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(T2Space TopologyByExample.CodedCylinderSpace.Point)) ∧ (TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(AlexandrovDiscrete TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(CompactSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(PrespectralSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.CodedCylinderSpace.Point)) ∧ (¬(Finite TopologyByExample.CodedCylinderSpace.Point)) ∧ (Countable TopologyByExample.CodedCylinderSpace.Point) ∧ (FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point) ∧ (SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point) ∧ (¬(BaireSpace TopologyByExample.CodedCylinderSpace.Point)) := ⟨Shared02.fact316, Shared02.fact288, Shared02.fact312, Shared02.fact318, Shared02.fact303, Shared02.fact319, Shared02.fact315, Shared02.fact291, Shared02.fact314, Shared02.fact294, Shared02.fact293, Shared02.fact302, Shared02.fact305, Shared02.fact292, Shared02.fact306, Shared02.fact304, Shared02.fact313, Shared02.fact320, Shared02.fact307, Shared02.fact295, Shared02.fact309, Shared02.fact308, Shared02.fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1261 : Core.studyRow (TopologyByExample.CodedCylinderSpace.Point) = (fun i ↦ (3672083 : Nat).testBit i.val) :=
  Core.mk_realises 3672083 (dec_true Shared02.fact316) (dec_true Shared02.fact288) (dec_false Shared02.fact312) (dec_false Shared02.fact318) (dec_true Shared02.fact303) (dec_false Shared02.fact319) (dec_false Shared02.fact315) (dec_false Shared02.fact291) (dec_false Shared02.fact314) (dec_false Shared02.fact294) (dec_false Shared02.fact293) (dec_true Shared02.fact302) (dec_false Shared02.fact305) (dec_false Shared02.fact292) (dec_false Shared02.fact306) (dec_false Shared02.fact304) (dec_false Shared02.fact313) (dec_false Shared02.fact320) (dec_false Shared02.fact307) (dec_true Shared02.fact295) (dec_true Shared02.fact309) (dec_true Shared02.fact308) (dec_false Shared02.fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1261 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3672083 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CodedCylinderSpace.Point), inferInstance, Shared02.fact317, realises1261⟩
-- 10001000000110000001110: open-extension(coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1262 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)))) := ⟨Shared02.fact752, fact1507, fact1508, fact1509, Shared02.fact745, Shared02.fact754, Shared02.fact751, Shared02.fact736, Shared02.fact749, Shared02.fact737, Shared02.fact739, Shared02.fact743, Shared02.fact741, Shared02.fact747, Shared02.fact742, Shared02.fact740, Shared02.fact748, fact1510, fact1511, Shared02.fact744, Shared02.fact746, Shared02.fact750, Shared02.fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1262 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (3676177 : Nat).testBit i.val) :=
  Core.mk_realises 3676177 (dec_true Shared02.fact752) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true Shared02.fact745) (dec_false Shared02.fact754) (dec_false Shared02.fact751) (dec_false Shared02.fact736) (dec_false Shared02.fact749) (dec_false Shared02.fact737) (dec_false Shared02.fact739) (dec_true Shared02.fact743) (dec_true Shared02.fact741) (dec_false Shared02.fact747) (dec_false Shared02.fact742) (dec_false Shared02.fact740) (dec_false Shared02.fact748) (dec_false fact1510) (dec_false fact1511) (dec_true Shared02.fact744) (dec_true Shared02.fact746) (dec_true Shared02.fact750) (dec_false Shared02.fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1262 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3676177 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, Shared02.fact753, realises1262⟩
-- 10001000000100000001111: closed-extension(coded-cylinder-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1266 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point))) := ⟨Shared01.fact64, Shared01.fact67, Shared01.fact54, Shared01.fact68, Shared01.fact47, Shared01.fact70, Shared01.fact62, Shared01.fact29, Shared01.fact59, Shared01.fact33, Shared01.fact35, Shared01.fact45, Shared01.fact42, Shared01.fact55, Shared01.fact44, Shared01.fact40, Shared01.fact57, Shared01.fact71, Shared01.fact49, Shared01.fact46, Shared01.fact52, Shared01.fact60, Shared01.fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1266 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)) = (fun i ↦ (7866385 : Nat).testBit i.val) :=
  Core.mk_realises 7866385 (dec_true Shared01.fact64) (dec_false Shared01.fact67) (dec_false Shared01.fact54) (dec_false Shared01.fact68) (dec_true Shared01.fact47) (dec_false Shared01.fact70) (dec_false Shared01.fact62) (dec_false Shared01.fact29) (dec_false Shared01.fact59) (dec_false Shared01.fact33) (dec_false Shared01.fact35) (dec_true Shared01.fact45) (dec_false Shared01.fact42) (dec_false Shared01.fact55) (dec_false Shared01.fact44) (dec_false Shared01.fact40) (dec_false Shared01.fact57) (dec_false Shared01.fact71) (dec_false Shared01.fact49) (dec_true Shared01.fact46) (dec_true Shared01.fact52) (dec_true Shared01.fact60) (dec_true Shared01.fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7866385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.CodedCylinderSpace.Point)), inferInstance, Shared01.fact66, realises1266⟩
-- 10001000000110000000110: sum(open-extension(coded-cylinder-space), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1305 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) := ⟨fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1305 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)) = (fun i ↦ (3151889 : Nat).testBit i.val) :=
  Core.mk_realises 3151889 (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151889 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)), inferInstance, fact1535, realises1305⟩
-- 10001000000110000000111: sum(open-extension(duplicate-coded-cylinder-space), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1306 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) := ⟨fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1306 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)) = (fun i ↦ (7346193 : Nat).testBit i.val) :=
  Core.mk_realises 7346193 (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_true fact1557) (dec_true fact1558)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346193 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)), inferInstance, fact1559, realises1306⟩
-- 11001000000110000000110: sum(cofinite-point-coded-cylinder-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1312 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)))) := ⟨fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1312 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)) = (fun i ↦ (3151891 : Nat).testBit i.val) :=
  Core.mk_realises 3151891 (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_true fact1581) (dec_false fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1312 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151891 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) ⊕ (Circle)), inferInstance, fact1583, realises1312⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
