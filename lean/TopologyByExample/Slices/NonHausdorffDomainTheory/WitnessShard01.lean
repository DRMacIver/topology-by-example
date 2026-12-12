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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ChenCore
public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.ChenScott
public import TopologyByExample.Spaces.ChenTopology
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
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
import TopologyByExample.Spaces.DomainFullT4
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
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
public import TopologyByExample.Theorems.MADLabelled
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
import TopologyByExample.Theorems.SeparationMore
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
private noncomputable abbrev sp0 := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))
private noncomputable abbrev sp1 := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))
private noncomputable abbrev sp2 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp3 := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp9 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp12 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp14 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp16 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp17 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp18 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp19 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp20 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp21 := (TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp22 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp23 := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp26 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp27 := ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp29 := ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp30 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp34 := TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))
private noncomputable abbrev sp35 := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)
private noncomputable abbrev sp36 := (TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp37 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)
private noncomputable abbrev sp40 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp44 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp47 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp49 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp50 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp52 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp53 := ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp54 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp55 := (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp57 := ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))
private noncomputable abbrev sp59 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp61 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp62 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp63 := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp65 := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)
private noncomputable abbrev sp66 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)
private noncomputable abbrev sp68 := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)
private noncomputable abbrev sp69 := TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))
private noncomputable abbrev sp70 := (TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp71 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp72 := (TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp73 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp74 := (TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp75 := (TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp76 := (WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp77 := ((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp78 := (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)
private noncomputable abbrev sp79 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp80 := (TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp81 := TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)
private noncomputable abbrev sp82 := (TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)
private noncomputable abbrev sp83 := Topology.WithUpperSet TopologyByExample.OmegaOne
private noncomputable abbrev sp84 := Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)
private noncomputable abbrev sp85 := (TopologyByExample.ChenDcpo) ⊕ (ℕ)
private theorem fact0 : ¬(T1Space (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1045 («conditional_rule.sum-t1» (X := (sp84)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1034 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact2 : ¬(T2Space (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1047 («conditional_rule.sum-t2» (X := (sp84)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact3 : PrespectralSpace (sp31) :=
  propLogic71 _ _ _ Shared03.fact1023 Shared03.fact978 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact4 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic68 _ _ _ Shared03.fact1055 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact5 : ¬(BaireSpace (sp31)) :=
  propLogic69 _ _ _ Shared03.fact976 («conditional_rule.sum-baire» (X := (sp84)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
private theorem fact6 : TopologyByExample.TDSpace (sp62) :=
  propLogic70 _ _ _ Shared03.fact1041 Shared03.fact1322 («conditional_rule.sum-t-d» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact7 : ¬(T1Space (sp62)) :=
  propLogic29 _ _ _ Shared03.fact1045 («conditional_rule.sum-t1» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact8 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact984 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact9 : ¬(T2Space (sp62)) :=
  propLogic31 _ _ _ Shared03.fact992 («conditional_rule.sum-t2» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact10 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact11 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact983 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact12 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact988 («conditional_rule.sum-sober» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic31 _ _ _ Shared03.fact176 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact14 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact986 («conditional_rule.sum-scott» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact15 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact183 («conditional_rule.sum-b-space» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact182 («conditional_rule.sum-c-space» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact17 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic70 _ _ _ Shared03.fact206 Shared03.fact209 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact18 : CompactSpace (sp62) :=
  propLogic70 _ _ _ Shared03.fact198 Shared03.fact199 («conditional_rule.sum-compact» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact19 : LocallyCompactSpace (sp62) :=
  propLogic70 _ _ _ Shared03.fact205 Shared03.fact208 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact20 : PrespectralSpace (sp62) :=
  propLogic70 _ _ _ Shared03.fact1023 Shared03.fact207 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact21 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic70 _ _ _ Shared03.fact191 Shared02.fact893 («conditional_rule.sum-coherent» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact22 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic29 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact996 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact24 : ¬(Finite (sp62)) :=
  propLogic31 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact25 : Countable (sp62) :=
  propLogic70 _ _ _ Shared03.fact219 Shared03.fact220 («conditional_rule.sum-countable» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact26 : ¬(FirstCountableTopology (sp62)) :=
  propLogic31 _ _ _ Shared03.fact175 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact27 : ¬(SecondCountableTopology (sp62)) :=
  propLogic31 _ _ _ Shared03.fact247 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact28 : ¬(BaireSpace (sp62)) :=
  propLogic31 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact29 : T0Space (sp62) :=
  propLogic70 _ _ _ Shared03.fact217 Shared03.fact260 («conditional_rule.sum-t0» (X := (sp84)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact30 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact31 : ¬(T1Space (sp5)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact33 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact34 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact929 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact35 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic30 _ _ _ fact34 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact36 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact952 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact37 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ _ fact36 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact38 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact944 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact39 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ _ fact38 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact40 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact41 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact940 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic30 _ _ _ fact41 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact43 : TopologyByExample.BSpace (sp22) :=
  propLogic71 _ _ _ Shared03.fact1228 Shared00.fact909 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact44 : TopologyByExample.BSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact210 fact43 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact45 : TopologyByExample.CSpace (sp22) :=
  propLogic71 _ _ _ Shared03.fact1232 Shared00.fact914 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact46 : TopologyByExample.CSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact211 fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic71 _ _ _ Shared03.fact1236 Shared00.fact924 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact213 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact49 : ¬(CompactSpace (sp22)) :=
  propLogic68 _ _ _ Shared03.fact1234 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact50 : ¬(CompactSpace (sp5)) :=
  propLogic30 _ _ _ fact49 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact51 : LocallyCompactSpace (sp22) :=
  propLogic71 _ _ _ Shared03.fact1242 Shared00.fact939 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact52 : LocallyCompactSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact212 fact51 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact53 : PrespectralSpace (sp22) :=
  propLogic71 _ _ _ Shared03.fact1235 Shared00.fact921 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact54 : PrespectralSpace (sp5) :=
  propLogic24 _ _ _ Shared03.fact977 fact53 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact55 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic68 _ _ _ Shared03.fact1233 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact56 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic30 _ _ _ fact55 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact57 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic68 _ _ _ Shared03.fact1243 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact58 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic30 _ _ _ fact57 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact59 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact60 : ¬(Finite (sp5)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact61 : ¬(Countable (sp22)) :=
  propLogic69 _ _ _ Shared00.fact927 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact62 : ¬(Countable (sp5)) :=
  propLogic30 _ _ _ fact61 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact63 : FirstCountableTopology (sp22) :=
  propLogic71 _ _ _ Shared03.fact1240 Shared00.fact934 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact64 : FirstCountableTopology (sp5) :=
  propLogic24 _ _ _ Shared03.fact434 fact63 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact65 : ¬(SecondCountableTopology (sp22)) :=
  propLogic69 _ _ _ Shared00.fact942 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact66 : ¬(SecondCountableTopology (sp5)) :=
  propLogic30 _ _ _ fact65 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact67 : ¬(BaireSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact911 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact68 : ¬(BaireSpace (sp5)) :=
  propLogic30 _ _ _ fact67 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact69 : T0Space (sp22) :=
  propLogic71 _ _ _ Shared03.fact1248 Shared00.fact947 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact70 : T0Space (sp5) :=
  propLogic24 _ _ _ Shared03.fact261 fact69 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp22)))
private theorem fact71 : TopologyByExample.TDSpace (sp22) :=
  propLogic71 _ _ _ Shared03.fact1247 Shared00.fact946 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact72 : ¬(T1Space (sp22)) :=
  propLogic69 _ _ _ Shared00.fact949 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact73 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact938 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact74 : ¬(T2Space (sp22)) :=
  propLogic69 _ _ _ Shared00.fact951 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact75 : AlexandrovDiscrete (sp22) :=
  propLogic71 _ _ _ Shared03.fact1227 Shared00.fact906 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact76 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic69 _ _ _ Shared00.fact958 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact77 : ¬(Finite (sp22)) :=
  propLogic69 _ _ _ Shared00.fact932 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp71)))
private theorem fact78 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic68 _ _ _ Shared02.fact1748 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact79 : ¬(T1Space (sp14)) :=
  propLogic69 _ _ _ Shared00.fact949 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact80 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact938 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact81 : ¬(T2Space (sp14)) :=
  propLogic69 _ _ _ Shared00.fact951 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact82 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact929 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact83 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact952 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact944 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact85 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic68 _ _ _ Shared02.fact1715 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact86 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact940 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact87 : TopologyByExample.BSpace (sp14) :=
  propLogic71 _ _ _ Shared02.fact1717 Shared00.fact909 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact88 : TopologyByExample.CSpace (sp14) :=
  propLogic71 _ _ _ Shared02.fact1720 Shared00.fact914 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact89 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic71 _ _ _ Shared02.fact1732 Shared00.fact924 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact90 : CompactSpace (sp14) :=
  propLogic71 _ _ _ Shared02.fact1726 Shared00.fact919 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact91 : LocallyCompactSpace (sp14) :=
  propLogic71 _ _ _ Shared02.fact1740 Shared00.fact939 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact92 : PrespectralSpace (sp14) :=
  propLogic71 _ _ _ Shared02.fact1730 Shared00.fact921 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact93 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic68 _ _ _ Shared02.fact1722 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact94 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic68 _ _ _ Shared01.fact373 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact95 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact958 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact96 : ¬(Finite (sp14)) :=
  propLogic69 _ _ _ Shared00.fact932 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact97 : ¬(Countable (sp14)) :=
  propLogic69 _ _ _ Shared00.fact927 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact98 : FirstCountableTopology (sp14) :=
  propLogic71 _ _ _ Shared02.fact1737 Shared00.fact934 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact99 : ¬(SecondCountableTopology (sp14)) :=
  propLogic69 _ _ _ Shared00.fact942 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact100 : ¬(BaireSpace (sp14)) :=
  propLogic69 _ _ _ Shared00.fact911 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact101 : T0Space (sp14) :=
  propLogic71 _ _ _ Shared02.fact1750 Shared00.fact947 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := (sp71)))
private theorem fact102 : TopologyByExample.TDSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact970 Shared00.fact946 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact103 : ¬(T1Space (sp44)) :=
  propLogic20 _ _ _ Shared03.fact971 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact104 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact105 : ¬(T2Space (sp44)) :=
  propLogic20 _ _ _ Shared03.fact972 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact106 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic30 _ _ _ Shared00.fact929 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact107 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic30 _ _ _ Shared00.fact952 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact108 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic30 _ _ _ Shared00.fact944 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact109 : AlexandrovDiscrete (sp44) :=
  propLogic24 _ _ _ Shared03.fact900 Shared00.fact906 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic30 _ _ _ Shared00.fact940 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact111 : TopologyByExample.BSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact908 Shared00.fact909 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact112 : TopologyByExample.CSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact909 Shared00.fact914 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact113 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact962 Shared00.fact924 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact114 : CompactSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact958 Shared00.fact919 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact115 : LocallyCompactSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact961 Shared00.fact939 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact116 : PrespectralSpace (sp44) :=
  propLogic24 _ _ _ Shared03.fact959 Shared00.fact921 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact117 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact118 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact119 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic20 _ _ _ Shared03.fact974 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact120 : ¬(Finite (sp44)) :=
  propLogic20 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact121 : ¬(Countable (sp44)) :=
  propLogic30 _ _ _ Shared00.fact927 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact122 : FirstCountableTopology (sp44) :=
  propLogic24 _ _ _ Shared03.fact901 Shared00.fact934 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact123 : ¬(SecondCountableTopology (sp44)) :=
  propLogic30 _ _ _ Shared00.fact942 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact124 : ¬(BaireSpace (sp44)) :=
  propLogic30 _ _ _ Shared00.fact911 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact125 : T0Space (sp44) :=
  propLogic24 _ _ _ Shared03.fact928 Shared00.fact947 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp71)))
private theorem fact126 : ¬(TopologyByExample.TDSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact127 : ¬(T1Space (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1101 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1091 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact129 : ¬(T2Space (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1103 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact130 : ¬(TopologyByExample.DSpace (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1082 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact131 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1090 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1097 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1726 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1084 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1729 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact136 : TopologyByExample.CSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1736 Shared03.fact1067 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact137 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1738 Shared03.fact1077 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact138 : ¬(CompactSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1733 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact139 : LocallyCompactSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact1737 Shared03.fact1076 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact140 : ¬(PrespectralSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact1728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact141 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic71 _ _ _ Shared03.fact936 Shared02.fact496 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic68 _ _ _ Shared01.fact1333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1110 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact144 : ¬(Finite (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1085 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact145 : ¬(Countable (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1080 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact146 : FirstCountableTopology (sp70) :=
  propLogic71 _ _ _ Shared03.fact899 Shared03.fact1087 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact147 : ¬(SecondCountableTopology (sp70)) :=
  propLogic69 _ _ _ Shared03.fact1095 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact148 : ¬(BaireSpace (sp70)) :=
  propLogic68 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact149 : T0Space (sp70) :=
  propLogic71 _ _ _ Shared03.fact926 Shared03.fact1089 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp83)))
private theorem fact150 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic22 _ _ fact126 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition151 : Nonempty TopologyByExample.RealScottSpace := by
  have h305 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition152 : Nonempty (sp70) := by
  have h306 : Nonempty TopologyByExample.RealScottSpace := condition151
  let : Nonempty TopologyByExample.RealScottSpace := h306
  have h304 : Nonempty (sp70) := inferInstance
  exact h304
private theorem fact153 : ¬(T1Space (sp46)) :=
  have _h307 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h310 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact155 : ¬(T2Space (sp46)) :=
  have _h313 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact156 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic22 _ _ fact130 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic22 _ _ fact131 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic22 _ _ fact132 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact159 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic22 _ _ fact133 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact160 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic22 _ _ fact134 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact161 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic22 _ _ fact135 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact162 : TopologyByExample.CSpace (sp46) :=
  propLogic25 _ _ fact136 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact163 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic25 _ _ fact137 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact164 : CompactSpace (sp46) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact165 : LocallyCompactSpace (sp46) :=
  propLogic25 _ _ fact139 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact166 : ¬(PrespectralSpace (sp46)) :=
  propLogic22 _ _ fact140 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact167 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic25 _ _ fact141 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact168 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic22 _ _ fact142 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact169 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h342 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact170 : ¬(Finite (sp46)) :=
  propLogic22 _ _ fact144 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact171 : ¬(Countable (sp46)) :=
  propLogic22 _ _ fact145 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact172 : FirstCountableTopology (sp46) :=
  propLogic25 _ _ fact146 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact173 : ¬(SecondCountableTopology (sp46)) :=
  propLogic22 _ _ fact147 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact174 : ¬(BaireSpace (sp46)) :=
  propLogic22 _ _ fact148 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact175 : T0Space (sp46) :=
  propLogic25 _ _ fact149 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact176 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact177 : ¬(T1Space (sp21)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact178 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact179 : ¬(T2Space (sp21)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact180 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact929 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact181 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic69 _ _ _ fact180 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact182 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact952 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact183 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic69 _ _ _ fact182 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact184 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact944 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact185 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic69 _ _ _ fact184 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact186 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact187 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact940 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact188 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic69 _ _ _ fact187 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact189 : TopologyByExample.BSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact550 Shared00.fact909 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact190 : TopologyByExample.BSpace (sp21) :=
  propLogic71 _ _ _ Shared03.fact210 fact189 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact191 : TopologyByExample.CSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact553 Shared00.fact914 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact192 : TopologyByExample.CSpace (sp21) :=
  propLogic71 _ _ _ Shared03.fact211 fact191 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact193 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact565 Shared00.fact924 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact194 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic71 _ _ _ Shared03.fact213 fact193 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact195 : ¬(CompactSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact196 : ¬(CompactSpace (sp21)) :=
  propLogic69 _ _ _ fact195 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact197 : LocallyCompactSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact563 Shared00.fact939 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact198 : LocallyCompactSpace (sp21) :=
  propLogic71 _ _ _ Shared03.fact212 fact197 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact199 : PrespectralSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact564 Shared00.fact921 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact200 : PrespectralSpace (sp21) :=
  propLogic71 _ _ _ Shared03.fact977 fact199 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact201 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact557 Shared00.fact917 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact202 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic71 _ _ _ Shared03.fact1521 fact201 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact203 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic69 _ _ _ fact203 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact206 : ¬(Finite (sp21)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact207 : ¬(Countable (sp52)) :=
  propLogic20 _ _ _ Shared03.fact566 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact208 : ¬(Countable (sp21)) :=
  propLogic69 _ _ _ fact207 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact209 : FirstCountableTopology (sp52) :=
  propLogic24 _ _ _ Shared03.fact569 Shared00.fact934 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact210 : FirstCountableTopology (sp21) :=
  propLogic71 _ _ _ Shared03.fact434 fact209 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact211 : ¬(SecondCountableTopology (sp52)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact212 : ¬(SecondCountableTopology (sp21)) :=
  propLogic69 _ _ _ fact211 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact213 : ¬(BaireSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact911 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact214 : ¬(BaireSpace (sp21)) :=
  propLogic69 _ _ _ fact213 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact215 : T0Space (sp52) :=
  propLogic24 _ _ _ Shared03.fact576 Shared00.fact947 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact216 : T0Space (sp21) :=
  propLogic71 _ _ _ Shared03.fact261 fact215 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact217 : TopologyByExample.TDSpace (sp52) :=
  propLogic24 _ _ _ Shared03.fact575 Shared00.fact946 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact218 : ¬(T1Space (sp52)) :=
  propLogic30 _ _ _ Shared00.fact949 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact219 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact938 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact220 : ¬(T2Space (sp52)) :=
  propLogic30 _ _ _ Shared00.fact951 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact221 : AlexandrovDiscrete (sp52) :=
  propLogic24 _ _ _ Shared03.fact549 Shared00.fact906 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact222 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic30 _ _ _ Shared00.fact958 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact223 : ¬(Finite (sp52)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp71)))
private theorem fact224 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact225 : ¬(T1Space (sp41)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact226 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact227 : ¬(T2Space (sp41)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact228 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic30 _ _ _ Shared00.fact929 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact229 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic30 _ _ _ Shared00.fact952 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact230 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic30 _ _ _ Shared00.fact944 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact231 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact232 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic30 _ _ _ Shared00.fact940 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact233 : TopologyByExample.BSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact210 Shared00.fact909 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact234 : TopologyByExample.CSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact211 Shared00.fact914 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact235 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact213 Shared00.fact924 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact236 : CompactSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact200 Shared00.fact919 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact237 : LocallyCompactSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact212 Shared00.fact939 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact238 : PrespectralSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact977 Shared00.fact921 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact239 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact1521 Shared00.fact917 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact240 : TopologicalSpace.NoetherianSpace (sp41) :=
  propLogic24 _ _ _ Shared03.fact193 Shared00.fact916 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact241 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact242 : ¬(Finite (sp41)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact243 : ¬(Countable (sp41)) :=
  propLogic30 _ _ _ Shared00.fact927 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact244 : FirstCountableTopology (sp41) :=
  propLogic24 _ _ _ Shared03.fact434 Shared00.fact934 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact245 : ¬(SecondCountableTopology (sp41)) :=
  propLogic30 _ _ _ Shared00.fact942 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact246 : ¬(BaireSpace (sp41)) :=
  propLogic30 _ _ _ Shared00.fact911 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact247 : T0Space (sp41) :=
  propLogic24 _ _ _ Shared03.fact261 Shared00.fact947 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp71)))
private theorem fact248 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact249 : ¬(T1Space (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1046 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact250 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact251 : ¬(T2Space (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact252 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact253 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact254 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact255 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1726 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact256 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1037 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact257 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1729 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact258 : TopologyByExample.CSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact1736 Shared03.fact1018 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact259 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact1738 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact260 : ¬(CompactSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1733 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact261 : LocallyCompactSpace (sp33) :=
  propLogic24 _ _ _ Shared03.fact1737 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact262 : ¬(PrespectralSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1728 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact263 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition264 : Nonempty (sp84) := by
  have h535 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h536 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h535
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h536
  have h534 : Nonempty (sp84) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h535
    let h_nonempty := h536
    exact (inferInstance))
  exact h534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition265 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h538 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h538
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h537 : Nonempty (sp84) := condition264
  have _h539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition265
  propLogic29 _ _ _ Shared03.fact241 («conditional_rule.product-noetherian» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic30 _ _ _ fact266 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic30 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact269 : ¬(Finite (sp63)) :=
  have _h546 : Nonempty (sp84) := condition264
  have _h547 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition265
  propLogic29 _ _ _ Shared03.fact229 («conditional_rule.product-finite» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact270 : ¬(Finite (sp33)) :=
  propLogic30 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact271 : ¬(Countable (sp33)) :=
  propLogic20 _ _ _ Shared03.fact1725 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact272 : FirstCountableTopology (sp33) :=
  propLogic24 _ _ _ Shared03.fact899 Shared03.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact273 : SecondCountableTopology (sp33) :=
  propLogic24 _ _ _ Shared03.fact898 Shared03.fact1039 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact274 : ¬(BaireSpace (sp33)) :=
  propLogic20 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact275 : T0Space (sp33) :=
  propLogic24 _ _ _ Shared03.fact926 Shared03.fact1044 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact276 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic22 _ _ fact248 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition277 : Nonempty (sp33) := by
  have h564 : Nonempty TopologyByExample.RealScottSpace := condition151
  let : Nonempty TopologyByExample.RealScottSpace := h564
  have h563 : Nonempty (sp33) := inferInstance
  exact h563
private theorem fact278 : ¬(T1Space (sp15)) :=
  have _h565 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact279 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h568 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact280 : ¬(T2Space (sp15)) :=
  have _h571 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact281 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic22 _ _ fact252 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic22 _ _ fact253 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic22 _ _ fact254 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact284 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic22 _ _ fact255 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact285 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic22 _ _ fact256 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact286 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic22 _ _ fact257 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact287 : TopologyByExample.CSpace (sp15) :=
  propLogic25 _ _ fact258 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact288 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic25 _ _ fact259 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact289 : CompactSpace (sp15) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact290 : LocallyCompactSpace (sp15) :=
  propLogic25 _ _ fact261 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact291 : ¬(PrespectralSpace (sp15)) :=
  propLogic22 _ _ fact262 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact292 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic22 _ _ fact263 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic22 _ _ fact267 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h600 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact295 : ¬(Finite (sp15)) :=
  propLogic22 _ _ fact270 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact296 : ¬(Countable (sp15)) :=
  propLogic22 _ _ fact271 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact297 : FirstCountableTopology (sp15) :=
  propLogic25 _ _ fact272 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact298 : SecondCountableTopology (sp15) :=
  propLogic25 _ _ fact273 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact299 : ¬(BaireSpace (sp15)) :=
  propLogic22 _ _ fact274 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact300 : T0Space (sp15) :=
  propLogic25 _ _ fact275 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact301 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact302 : ¬(T1Space (sp50)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact304 : ¬(T2Space (sp50)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact305 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact951 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact306 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact962 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact960 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact941 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact943 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact312 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic24 _ _ _ Shared03.fact213 Shared01.fact948 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact313 : CompactSpace (sp50) :=
  propLogic24 _ _ _ Shared03.fact200 Shared01.fact945 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact314 : LocallyCompactSpace (sp50) :=
  propLogic24 _ _ _ Shared03.fact212 Shared01.fact957 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact315 : PrespectralSpace (sp50) :=
  propLogic24 _ _ _ Shared03.fact977 Shared01.fact947 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact316 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact944 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact959 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact319 : ¬(Finite (sp50)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact320 : ¬(Countable (sp50)) :=
  propLogic30 _ _ _ Shared01.fact950 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact321 : FirstCountableTopology (sp50) :=
  propLogic24 _ _ _ Shared03.fact434 Shared01.fact954 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact322 : SecondCountableTopology (sp50) :=
  propLogic24 _ _ _ Shared03.fact433 Shared01.fact961 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact323 : ¬(BaireSpace (sp50)) :=
  propLogic30 _ _ _ Shared01.fact942 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact324 : T0Space (sp50) :=
  propLogic24 _ _ _ Shared03.fact261 Shared01.fact964 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp75)))
private theorem fact325 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact326 : ¬(T1Space (sp56)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact327 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact328 : ¬(T2Space (sp56)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact329 : TopologyByExample.DSpace (sp56) :=
  propLogic24 _ _ _ Shared03.fact424 Shared03.fact1128 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1142 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact332 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact333 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1140 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact334 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1118 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1120 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic24 _ _ _ Shared03.fact213 Shared03.fact1125 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : CompactSpace (sp56) :=
  propLogic24 _ _ _ Shared03.fact200 Shared03.fact1123 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : LocallyCompactSpace (sp56) :=
  propLogic24 _ _ _ Shared03.fact212 Shared03.fact1136 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : PrespectralSpace (sp56) :=
  propLogic24 _ _ _ Shared03.fact977 Shared03.fact1124 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1121 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(Finite (sp56)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : ¬(Countable (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1127 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : FirstCountableTopology (sp56) :=
  propLogic24 _ _ _ Shared03.fact434 Shared03.fact1133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : SecondCountableTopology (sp56) :=
  propLogic24 _ _ _ Shared03.fact433 Shared03.fact1141 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact347 : ¬(BaireSpace (sp56)) :=
  propLogic30 _ _ _ Shared03.fact1119 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact348 : T0Space (sp56) :=
  propLogic24 _ _ _ Shared03.fact261 Shared03.fact1144 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact349 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1542 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact350 : ¬(T1Space (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1544 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1538 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact352 : ¬(T2Space (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1546 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic31 _ _ _ Shared01.fact1699 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic31 _ _ _ Shared01.fact1715 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic31 _ _ _ Shared01.fact1711 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1518 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact357 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic31 _ _ _ Shared01.fact1708 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact358 : TopologyByExample.BSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1519 Shared01.fact1680 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact359 : TopologyByExample.CSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1520 Shared01.fact1684 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact360 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1526 Shared01.fact1698 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact361 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1523 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact362 : LocallyCompactSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1539 Shared01.fact1705 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact363 : PrespectralSpace (sp3) :=
  propLogic70 _ _ _ Shared03.fact1525 Shared01.fact1694 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact364 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic31 _ _ _ Shared01.fact1687 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1540 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1550 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact367 : ¬(Finite (sp3)) :=
  propLogic29 _ _ _ Shared03.fact1528 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact368 : Countable (sp37) :=
  propLogic24 _ _ _ Shared03.fact734 Shared03.fact1029 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact369 : Countable (sp3) :=
  propLogic70 _ _ _ Shared03.fact1527 fact368 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact370 : FirstCountableTopology (sp3) :=
  propLogic70 _ _ _ Shared03.fact1529 Shared01.fact1703 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact371 : SecondCountableTopology (sp3) :=
  propLogic70 _ _ _ Shared03.fact1541 Shared01.fact1710 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact372 : ¬(BaireSpace (sp3)) :=
  propLogic31 _ _ _ Shared01.fact1681 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact373 : T0Space (sp3) :=
  propLogic70 _ _ _ Shared03.fact1543 Shared01.fact1714 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) (Y := (sp37)))
private theorem fact374 : TopologyByExample.TDSpace (sp37) :=
  propLogic24 _ _ _ Shared03.fact744 Shared03.fact1043 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact375 : TopologyByExample.TDSpace (sp12) :=
  propLogic71 _ _ _ Shared00.fact618 fact374 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact376 : ¬(T1Space (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact377 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact378 : ¬(T2Space (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact379 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic69 _ _ _ Shared01.fact1699 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact380 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic69 _ _ _ Shared01.fact1715 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact381 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic69 _ _ _ Shared01.fact1711 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact382 : AlexandrovDiscrete (sp63) :=
  propLogic13 _ _ _ Shared03.fact204 Shared03.fact1005 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp84)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact383 : AlexandrovDiscrete (sp37) :=
  propLogic24 _ _ _ Shared03.fact724 fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact384 : AlexandrovDiscrete (sp12) :=
  propLogic71 _ _ _ Shared03.fact1425 fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact385 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic69 _ _ _ Shared01.fact1708 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact386 : TopologyByExample.BSpace (sp12) :=
  propLogic71 _ _ _ Shared03.fact1501 Shared01.fact1680 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact387 : TopologyByExample.CSpace (sp12) :=
  propLogic71 _ _ _ Shared03.fact1502 Shared01.fact1684 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact388 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic71 _ _ _ Shared03.fact1427 Shared01.fact1698 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact389 : ¬(CompactSpace (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact390 : LocallyCompactSpace (sp12) :=
  propLogic71 _ _ _ Shared03.fact1426 Shared01.fact1705 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact391 : PrespectralSpace (sp12) :=
  propLogic71 _ _ _ Shared03.fact1524 Shared01.fact1694 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact392 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic69 _ _ _ Shared01.fact1687 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact395 : ¬(Finite (sp12)) :=
  propLogic68 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact396 : Countable (sp12) :=
  propLogic71 _ _ _ Shared03.fact1435 fact368 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact397 : FirstCountableTopology (sp12) :=
  propLogic71 _ _ _ Shared03.fact1494 Shared01.fact1703 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact398 : SecondCountableTopology (sp12) :=
  propLogic71 _ _ _ Shared03.fact1507 Shared01.fact1710 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact399 : ¬(BaireSpace (sp12)) :=
  propLogic69 _ _ _ Shared01.fact1681 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact400 : T0Space (sp12) :=
  propLogic71 _ _ _ Shared03.fact1452 Shared01.fact1714 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp37)))
private theorem fact401 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact402 : ¬(T1Space (sp10)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact403 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact404 : ¬(T2Space (sp10)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact405 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1699 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact406 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1715 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact407 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1711 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact408 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact409 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1708 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact410 : TopologyByExample.BSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact210 Shared01.fact1680 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact411 : TopologyByExample.CSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact211 Shared01.fact1684 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact412 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact213 Shared01.fact1698 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact413 : CompactSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact200 Shared01.fact1690 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact414 : LocallyCompactSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact212 Shared01.fact1705 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact415 : PrespectralSpace (sp10) :=
  propLogic71 _ _ _ Shared03.fact977 Shared01.fact1694 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact416 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1687 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact417 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic30 _ _ _ fact266 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic69 _ _ _ fact417 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact420 : ¬(Finite (sp10)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact421 : Countable (sp10) :=
  propLogic71 _ _ _ Shared03.fact221 fact368 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact422 : FirstCountableTopology (sp10) :=
  propLogic71 _ _ _ Shared03.fact434 Shared01.fact1703 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact423 : SecondCountableTopology (sp10) :=
  propLogic71 _ _ _ Shared03.fact433 Shared01.fact1710 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact424 : ¬(BaireSpace (sp10)) :=
  propLogic69 _ _ _ Shared01.fact1681 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact425 : T0Space (sp10) :=
  propLogic71 _ _ _ Shared03.fact261 Shared01.fact1714 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact426 : ¬(T1Space (sp37)) :=
  propLogic20 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact427 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact428 : ¬(T2Space (sp37)) :=
  propLogic20 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact429 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic20 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact430 : ¬(Finite (sp37)) :=
  propLogic20 _ _ _ Shared03.fact736 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact431 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic30 _ _ _ Shared03.fact454 («conditional_rule.sum-t-d» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(T1Space (sp54)) :=
  propLogic20 _ _ _ Shared03.fact1045 («conditional_rule.sum-t1» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact1034 («conditional_rule.sum-kc-space» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(T2Space (sp54)) :=
  propLogic20 _ _ _ Shared03.fact1047 («conditional_rule.sum-t2» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact251 («conditional_rule.sum-well-filtered» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact252 («conditional_rule.sum-sober» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic30 _ _ _ Shared03.fact388 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact244 («conditional_rule.sum-scott» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic30 _ _ _ Shared03.fact394 («conditional_rule.sum-b-space» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic30 _ _ _ Shared03.fact398 («conditional_rule.sum-c-space» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact206 Shared03.fact413 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : CompactSpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact198 Shared03.fact405 («conditional_rule.sum-compact» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact444 : LocallyCompactSpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact205 Shared00.fact1003 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : PrespectralSpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact1023 Shared00.fact995 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic24 _ _ _ Shared03.fact191 Shared00.fact992 («conditional_rule.sum-coherent» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-zero-dimensional» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(Finite (sp54)) :=
  propLogic20 _ _ _ Shared03.fact229 («conditional_rule.sum-finite» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : Countable (sp54) :=
  propLogic24 _ _ _ Shared03.fact219 Shared00.fact996 («conditional_rule.sum-countable» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : FirstCountableTopology (sp54) :=
  propLogic24 _ _ _ Shared03.fact1031 Shared03.fact435 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : SecondCountableTopology (sp54) :=
  propLogic24 _ _ _ Shared03.fact218 Shared03.fact448 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact453 : ¬(BaireSpace (sp54)) :=
  propLogic30 _ _ _ Shared00.fact989 («conditional_rule.sum-baire» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : T0Space (sp54) :=
  propLogic24 _ _ _ Shared03.fact217 Shared03.fact458 («conditional_rule.sum-t0» (X := (sp84)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : TopologyByExample.TDSpace (sp79) :=
  propLogic70 _ _ _ Shared03.fact796 Shared03.fact1041 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact456 : ¬(T1Space (sp79)) :=
  propLogic31 _ _ _ Shared03.fact1045 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact1034 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact458 : ¬(T2Space (sp79)) :=
  propLogic31 _ _ _ Shared03.fact1047 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact459 : ¬(TopologyByExample.DSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact251 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact461 : ¬(TopologyByExample.SoberSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact252 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact462 : ¬(AlexandrovDiscrete (sp79)) :=
  propLogic29 _ _ _ Shared03.fact387 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact244 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact464 : ¬(TopologyByExample.BSpace (sp79)) :=
  propLogic29 _ _ _ Shared03.fact393 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact465 : ¬(TopologyByExample.CSpace (sp79)) :=
  propLogic29 _ _ _ Shared03.fact392 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp79) :=
  propLogic70 _ _ _ Shared03.fact30 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact467 : CompactSpace (sp79) :=
  propLogic70 _ _ _ Shared03.fact18 Shared03.fact198 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact468 : LocallyCompactSpace (sp79) :=
  propLogic70 _ _ _ Shared03.fact29 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact469 : PrespectralSpace (sp79) :=
  propLogic70 _ _ _ Shared03.fact21 Shared03.fact1023 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact470 : TopologyByExample.CoherentSpace (sp79) :=
  propLogic70 _ _ _ Shared03.fact783 Shared03.fact191 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact472 : ¬(ZeroDimensionalSpace (sp79)) :=
  propLogic31 _ _ _ Shared03.fact1055 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact473 : ¬(Finite (sp79)) :=
  propLogic31 _ _ _ Shared03.fact229 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact474 : Countable (sp79) :=
  propLogic70 _ _ _ Shared03.fact23 Shared03.fact219 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact475 : FirstCountableTopology (sp79) :=
  propLogic70 _ _ _ Shared03.fact14 Shared03.fact1031 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact476 : SecondCountableTopology (sp79) :=
  propLogic70 _ _ _ Shared03.fact13 Shared03.fact218 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact477 : ¬(BaireSpace (sp79)) :=
  propLogic29 _ _ _ Shared03.fact780 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact478 : T0Space (sp79) :=
  propLogic70 _ _ _ Shared03.fact45 Shared03.fact217 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp84)))
private theorem fact479 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact480 : ¬(T1Space (sp48)) :=
  propLogic68 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic68 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact482 : ¬(T2Space (sp48)) :=
  propLogic68 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact483 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact484 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic69 _ _ _ fact483 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact485 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact251 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact486 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic69 _ _ _ fact485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact487 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact252 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact488 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic69 _ _ _ fact487 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact489 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact490 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact244 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact491 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic69 _ _ _ fact490 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact492 : TopologyByExample.BSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact725 Shared03.fact1004 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact493 : TopologyByExample.BSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact210 fact492 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact494 : TopologyByExample.CSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact727 Shared03.fact1016 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact495 : TopologyByExample.CSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact211 fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact496 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact733 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact497 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact213 fact496 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact498 : CompactSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact730 Shared03.fact198 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact499 : CompactSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact200 fact498 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact500 : LocallyCompactSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact732 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact501 : LocallyCompactSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact212 fact500 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact502 : PrespectralSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact731 Shared03.fact1023 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact503 : PrespectralSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact977 fact502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact504 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact729 Shared03.fact191 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact505 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic71 _ _ _ Shared03.fact1521 fact504 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic69 _ _ _ fact506 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic68 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact509 : ¬(Finite (sp48)) :=
  propLogic68 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact510 : Countable (sp74) :=
  propLogic71 _ _ _ Shared03.fact734 Shared03.fact219 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact511 : Countable (sp48) :=
  propLogic71 _ _ _ Shared03.fact221 fact510 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact512 : FirstCountableTopology (sp74) :=
  propLogic71 _ _ _ Shared03.fact737 Shared03.fact1031 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact513 : FirstCountableTopology (sp48) :=
  propLogic71 _ _ _ Shared03.fact434 fact512 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact514 : SecondCountableTopology (sp74) :=
  propLogic71 _ _ _ Shared03.fact741 Shared03.fact218 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact515 : SecondCountableTopology (sp48) :=
  propLogic71 _ _ _ Shared03.fact433 fact514 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact516 : ¬(BaireSpace (sp74)) :=
  propLogic68 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact517 : ¬(BaireSpace (sp48)) :=
  propLogic69 _ _ _ fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact518 : T0Space (sp74) :=
  propLogic71 _ _ _ Shared03.fact743 Shared03.fact217 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact519 : T0Space (sp48) :=
  propLogic71 _ _ _ Shared03.fact261 fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp74)))
private theorem fact520 : TopologyByExample.TDSpace (sp74) :=
  propLogic71 _ _ _ Shared03.fact744 Shared03.fact1041 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact521 : ¬(T1Space (sp74)) :=
  propLogic69 _ _ _ Shared03.fact1045 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact522 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact1034 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact523 : ¬(T2Space (sp74)) :=
  propLogic69 _ _ _ Shared03.fact1047 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact524 : AlexandrovDiscrete (sp74) :=
  propLogic71 _ _ _ Shared03.fact724 Shared03.fact204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic69 _ _ _ Shared03.fact1055 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact526 : ¬(Finite (sp74)) :=
  propLogic69 _ _ _ Shared03.fact229 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp84)))
private theorem fact527 : PrespectralSpace (TopologyByExample.ClosedExtension (sp31)) :=
  propLogic25 _ _ fact3 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact528 : TopologyByExample.TDSpace (sp38) :=
  propLogic25 _ _ fact6 («conditional_rule.closed-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition529 : Nonempty (sp62) := by
  have h1072 : Nonempty (sp84) := condition264
  let : Nonempty (sp84) := h1072
  have h1071 : Nonempty (sp62) := inferInstance
  exact h1071
private theorem fact530 : ¬(T1Space (sp38)) :=
  have _h1073 : Nonempty (sp62) := condition529
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h1076 : Nonempty (sp62) := condition529
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact532 : ¬(T2Space (sp38)) :=
  have _h1079 : Nonempty (sp62) := condition529
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact533 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic22 _ _ fact10 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact534 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic22 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact535 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic22 _ _ fact12 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact536 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic21 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact537 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic28 _ _ _ fact14 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic22 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic22 _ _ fact16 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact540 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic25 _ _ fact17 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact541 : CompactSpace (sp38) :=
  propLogic25 _ _ fact18 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact542 : LocallyCompactSpace (sp38) :=
  propLogic25 _ _ fact19 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact543 : PrespectralSpace (sp38) :=
  propLogic25 _ _ fact20 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact544 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic25 _ _ fact21 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic22 _ _ fact22 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1108 : Nonempty (sp62) := condition529
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact547 : ¬(Finite (sp38)) :=
  propLogic22 _ _ fact24 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact548 : Countable (sp38) :=
  propLogic25 _ _ fact25 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact549 : ¬(FirstCountableTopology (sp38)) :=
  propLogic22 _ _ fact26 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact550 : ¬(SecondCountableTopology (sp38)) :=
  propLogic22 _ _ fact27 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact551 : BaireSpace (sp38) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact552 : T0Space (sp38) :=
  propLogic25 _ _ fact29 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact553 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1765 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition554 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp59)) := by
  have h1126 : Nonempty TopologyByExample.RealScottSpace := condition151
  let : Nonempty TopologyByExample.RealScottSpace := h1126
  have h1125 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp59)) := inferInstance
  exact h1125
private theorem fact555 : ¬(T1Space (sp7)) :=
  have _h1127 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp59)) := condition554
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact556 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1130 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp59)) := condition554
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact557 : ¬(T2Space (sp7)) :=
  have _h1133 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp59)) := condition554
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact558 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1757 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact559 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1767 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact560 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1764 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact561 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic21 _ _ Shared01.fact1749 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact562 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic28 _ _ _ Shared01.fact1762 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact563 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1750 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact564 : TopologyByExample.CSpace (sp7) :=
  propLogic25 _ _ Shared01.fact1751 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact565 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic25 _ _ Shared01.fact1755 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact566 : ¬(CompactSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1753 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact567 : LocallyCompactSpace (sp7) :=
  propLogic25 _ _ Shared01.fact1760 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact568 : ¬(PrespectralSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1754 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact569 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1752 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact570 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic22 _ _ Shared01.fact1761 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact571 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1162 : Nonempty ((TopologyByExample.RealScottSpace) ⊕ (sp59)) := condition554
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact572 : ¬(Finite (sp7)) :=
  propLogic22 _ _ Shared01.fact1758 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact573 : ¬(Countable (sp7)) :=
  propLogic22 _ _ Shared01.fact1756 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact574 : FirstCountableTopology (sp7) :=
  propLogic25 _ _ Shared01.fact1759 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact575 : ¬(SecondCountableTopology (sp7)) :=
  propLogic22 _ _ Shared01.fact1763 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact576 : BaireSpace (sp7) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact577 : T0Space (sp7) :=
  propLogic25 _ _ Shared01.fact1766 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ (sp59))))
private theorem fact578 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1099 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact579 : ¬(T1Space (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1102 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact580 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1092 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact581 : ¬(T2Space (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1104 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact582 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1083 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact583 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1105 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact584 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1098 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact585 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1059 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact586 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1094 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact587 : TopologyByExample.BSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1228 Shared03.fact1062 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact588 : TopologyByExample.CSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1232 Shared03.fact1068 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact589 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1236 Shared03.fact1078 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact590 : ¬(CompactSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1234 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact591 : LocallyCompactSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1242 Shared03.fact1093 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact592 : PrespectralSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1235 Shared03.fact1075 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact593 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1233 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact594 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic68 _ _ _ Shared03.fact1243 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact595 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1111 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact596 : ¬(Finite (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1086 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact597 : ¬(Countable (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1081 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact598 : FirstCountableTopology (sp20) :=
  propLogic71 _ _ _ Shared03.fact1240 Shared03.fact1088 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact599 : ¬(SecondCountableTopology (sp20)) :=
  propLogic69 _ _ _ Shared03.fact1096 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact600 : BaireSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact1231 Shared03.fact1066 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact601 : T0Space (sp20) :=
  propLogic71 _ _ _ Shared03.fact1248 Shared03.fact1100 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp66)))
private theorem fact602 : TopologyByExample.TDSpace (sp59) :=
  propLogic13 _ _ _ Shared02.fact516 Shared03.fact1042 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp83)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact603 : TopologyByExample.TDSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact575 fact602 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact604 : ¬(T1Space (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1021 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact605 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1010 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact606 : ¬(T2Space (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1023 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact607 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1000 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact608 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1024 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1018 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact610 : AlexandrovDiscrete (sp59) :=
  propLogic13 _ _ _ Shared03.fact1060 Shared03.fact1005 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (sp83)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact611 : AlexandrovDiscrete (sp40) :=
  propLogic24 _ _ _ Shared03.fact549 fact610 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1014 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact613 : TopologyByExample.BSpace (sp59) :=
  propLogic13 _ _ _ Shared03.fact1061 Shared03.fact1006 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (sp83)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact614 : TopologyByExample.BSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact550 fact613 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact615 : TopologyByExample.CSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact553 Shared01.fact986 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact616 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact565 Shared01.fact995 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact617 : ¬(CompactSpace (sp40)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact618 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact563 Shared01.fact1011 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact619 : PrespectralSpace (sp59) :=
  propLogic13 _ _ _ Shared03.fact1074 Shared03.fact1024 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (sp83)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact620 : PrespectralSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact564 fact619 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact621 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact988 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact622 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic20 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact623 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic30 _ _ _ Shared01.fact1030 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact624 : ¬(Finite (sp40)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact625 : ¬(Countable (sp40)) :=
  propLogic20 _ _ _ Shared03.fact566 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact626 : FirstCountableTopology (sp40) :=
  propLogic24 _ _ _ Shared03.fact569 Shared01.fact1006 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact627 : ¬(SecondCountableTopology (sp40)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact628 : BaireSpace (sp40) :=
  propLogic24 _ _ _ Shared03.fact552 Shared01.fact980 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact629 : T0Space (sp40) :=
  propLogic24 _ _ _ Shared03.fact576 Shared01.fact1019 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact631 : ¬(T1Space (sp30)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact632 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact633 : ¬(T2Space (sp30)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact634 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1147 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact635 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1169 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact636 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1161 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact637 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact638 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact639 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1131 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact640 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1137 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact213 Shared02.fact1144 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact642 : CompactSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact200 Shared02.fact1141 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact643 : LocallyCompactSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact212 Shared02.fact1155 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact644 : PrespectralSpace (sp30) :=
  propLogic24 _ _ _ Shared03.fact977 Shared02.fact1142 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact645 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1139 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1157 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact648 : ¬(Finite (sp30)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact649 : ¬(Countable (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1146 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact650 : FirstCountableTopology (sp30) :=
  propLogic24 _ _ _ Shared03.fact434 Shared02.fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact651 : ¬(SecondCountableTopology (sp30)) :=
  propLogic30 _ _ _ Shared02.fact1160 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact652 : BaireSpace (sp30) :=
  propLogic24 _ _ _ Shared00.fact642 Shared02.fact1136 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact653 : T0Space (sp30) :=
  propLogic24 _ _ _ Shared03.fact261 Shared02.fact1165 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact654 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact655 : ¬(T1Space (sp25)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact656 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact657 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact658 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic30 _ _ _ Shared01.fact1000 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact659 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic30 _ _ _ Shared01.fact1024 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact660 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic30 _ _ _ Shared01.fact1018 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact661 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact662 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic30 _ _ _ Shared01.fact1014 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact663 : TopologyByExample.BSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact210 fact613 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact664 : TopologyByExample.CSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact211 Shared01.fact986 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact665 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact213 Shared01.fact995 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact666 : CompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact200 Shared01.fact991 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact667 : LocallyCompactSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact212 Shared01.fact1011 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact668 : PrespectralSpace (sp25) :=
  propLogic24 _ _ _ Shared03.fact977 fact619 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact669 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic30 _ _ _ Shared01.fact988 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic30 _ _ _ Shared01.fact1013 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact672 : ¬(Finite (sp25)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact673 : ¬(Countable (sp25)) :=
  propLogic30 _ _ _ Shared01.fact998 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact674 : FirstCountableTopology (sp25) :=
  propLogic24 _ _ _ Shared03.fact434 Shared01.fact1006 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact675 : ¬(SecondCountableTopology (sp25)) :=
  propLogic30 _ _ _ Shared01.fact1016 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact676 : BaireSpace (sp25) :=
  propLogic24 _ _ _ Shared00.fact642 Shared01.fact980 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact677 : T0Space (sp25) :=
  propLogic24 _ _ _ Shared03.fact261 Shared01.fact1019 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact678 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic22 _ _ fact126 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact679 : ¬(T1Space (sp45)) :=
  have _h1379 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact680 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1382 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact681 : ¬(T2Space (sp45)) :=
  have _h1385 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact682 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic22 _ _ fact130 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact683 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic22 _ _ fact131 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact684 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic22 _ _ fact132 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact685 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic21 _ _ fact133 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact686 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic28 _ _ _ fact134 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact687 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic22 _ _ fact135 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact688 : TopologyByExample.CSpace (sp45) :=
  propLogic25 _ _ fact136 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact689 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic25 _ _ fact137 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact690 : ¬(CompactSpace (sp45)) :=
  propLogic22 _ _ fact138 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact691 : LocallyCompactSpace (sp45) :=
  propLogic25 _ _ fact139 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact692 : ¬(PrespectralSpace (sp45)) :=
  propLogic22 _ _ fact140 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact693 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic25 _ _ fact141 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact694 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic22 _ _ fact142 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact695 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1414 : Nonempty (sp70) := condition152
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact696 : ¬(Finite (sp45)) :=
  propLogic22 _ _ fact144 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact697 : ¬(Countable (sp45)) :=
  propLogic22 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact698 : FirstCountableTopology (sp45) :=
  propLogic25 _ _ fact146 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact699 : ¬(SecondCountableTopology (sp45)) :=
  propLogic22 _ _ fact147 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact700 : BaireSpace (sp45) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact701 : T0Space (sp45) :=
  propLogic25 _ _ fact149 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact702 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1099 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact703 : ¬(T1Space (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1102 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact704 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1092 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact705 : ¬(T2Space (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1104 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact706 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1083 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact707 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1105 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact708 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1098 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact709 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1059 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact710 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1094 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact711 : TopologyByExample.BSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact550 Shared03.fact1062 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact712 : TopologyByExample.CSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact553 Shared03.fact1068 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact713 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact565 Shared03.fact1078 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact714 : ¬(CompactSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact715 : LocallyCompactSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact563 Shared03.fact1093 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact716 : PrespectralSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact564 Shared03.fact1075 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact717 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact557 Shared03.fact1071 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact718 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic20 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact719 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic30 _ _ _ Shared03.fact1111 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact720 : ¬(Finite (sp51)) :=
  propLogic20 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact721 : ¬(Countable (sp51)) :=
  propLogic20 _ _ _ Shared03.fact566 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact722 : FirstCountableTopology (sp51) :=
  propLogic24 _ _ _ Shared03.fact569 Shared03.fact1088 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact723 : ¬(SecondCountableTopology (sp51)) :=
  propLogic20 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact724 : BaireSpace (sp51) :=
  propLogic24 _ _ _ Shared03.fact552 Shared03.fact1066 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact725 : T0Space (sp51) :=
  propLogic24 _ _ _ Shared03.fact576 Shared03.fact1100 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp66)))
private theorem fact726 : TopologyByExample.TDSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact575 Shared02.fact516 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact727 : ¬(T1Space (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1101 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact728 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1091 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact729 : ¬(T2Space (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1103 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact730 : ¬(TopologyByExample.DSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1082 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact731 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1090 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact732 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1097 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact733 : AlexandrovDiscrete (sp76) :=
  propLogic71 _ _ _ Shared03.fact549 Shared03.fact1060 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact734 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1084 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact735 : TopologyByExample.BSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact550 Shared03.fact1061 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact736 : TopologyByExample.CSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact553 Shared03.fact1067 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact737 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact565 Shared03.fact1077 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact738 : ¬(CompactSpace (sp76)) :=
  propLogic68 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact739 : LocallyCompactSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact563 Shared03.fact1076 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact740 : PrespectralSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact564 Shared03.fact1074 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact741 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact557 Shared02.fact496 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact742 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic68 _ _ _ Shared03.fact570 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact743 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1110 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact744 : ¬(Finite (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1085 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact745 : ¬(Countable (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1080 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact746 : FirstCountableTopology (sp76) :=
  propLogic71 _ _ _ Shared03.fact569 Shared03.fact1087 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact747 : ¬(SecondCountableTopology (sp76)) :=
  propLogic69 _ _ _ Shared03.fact1095 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact748 : BaireSpace (sp76) :=
  propLogic71 _ _ _ Shared03.fact552 Shared03.fact1063 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact749 : T0Space (sp76) :=
  propLogic71 _ _ _ Shared03.fact576 Shared03.fact1089 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp83)))
private theorem fact750 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic22 _ _ fact248 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact751 : ¬(T1Space (sp13)) :=
  have _h1527 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1530 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact753 : ¬(T2Space (sp13)) :=
  have _h1533 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact754 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic22 _ _ fact252 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic22 _ _ fact253 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic22 _ _ fact254 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic21 _ _ fact255 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic28 _ _ _ fact256 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic22 _ _ fact257 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact760 : TopologyByExample.CSpace (sp13) :=
  propLogic25 _ _ fact258 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic25 _ _ fact259 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact762 : ¬(CompactSpace (sp13)) :=
  propLogic22 _ _ fact260 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact763 : LocallyCompactSpace (sp13) :=
  propLogic25 _ _ fact261 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact764 : ¬(PrespectralSpace (sp13)) :=
  propLogic22 _ _ fact262 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic22 _ _ fact263 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic22 _ _ fact267 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1562 : Nonempty (sp33) := condition277
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact768 : ¬(Finite (sp13)) :=
  propLogic22 _ _ fact270 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact769 : ¬(Countable (sp13)) :=
  propLogic22 _ _ fact271 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact770 : FirstCountableTopology (sp13) :=
  propLogic25 _ _ fact272 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact771 : SecondCountableTopology (sp13) :=
  propLogic25 _ _ fact273 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact772 : BaireSpace (sp13) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact773 : T0Space (sp13) :=
  propLogic25 _ _ fact275 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact1282 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact775 : ¬(T1Space (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1046 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact776 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact777 : ¬(T2Space (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1048 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact778 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact779 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact780 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact781 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic20 _ _ _ Shared03.fact1256 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact782 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1037 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact783 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact1260 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact784 : TopologyByExample.CSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact1262 Shared03.fact1018 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact785 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact1273 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact786 : CompactSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact1270 Shared03.fact1022 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact787 : LocallyCompactSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact1263 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact788 : ¬(PrespectralSpace (sp26)) :=
  propLogic20 _ _ _ Shared03.fact1259 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact789 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact790 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic30 _ _ _ fact266 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact791 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic30 _ _ _ Shared03.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact792 : ¬(Finite (sp26)) :=
  propLogic30 _ _ _ fact269 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact793 : ¬(Countable (sp26)) :=
  propLogic20 _ _ _ Shared03.fact1255 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact794 : FirstCountableTopology (sp26) :=
  propLogic24 _ _ _ Shared03.fact1275 Shared03.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact795 : SecondCountableTopology (sp26) :=
  propLogic24 _ _ _ Shared03.fact1254 Shared03.fact1039 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact796 : BaireSpace (sp26) :=
  propLogic24 _ _ _ Shared03.fact1758 Shared03.fact1015 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact797 : T0Space (sp26) :=
  propLogic24 _ _ _ Shared03.fact1253 Shared03.fact1044 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact798 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic22 _ _ fact325 («conditional_rule.closed-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition799 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1628 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition800 : Nonempty (sp56) := by
  have h1629 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  let : Nonempty TopologyByExample.NatTopScottSpace := h1629
  have h1627 : Nonempty (sp56) := inferInstance
  exact h1627
private theorem fact801 : ¬(T1Space (sp24)) :=
  have _h1630 : Nonempty (sp56) := condition800
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h1633 : Nonempty (sp56) := condition800
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact803 : ¬(T2Space (sp24)) :=
  have _h1636 : Nonempty (sp56) := condition800
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact804 : TopologyByExample.DSpace (sp24) :=
  propLogic25 _ _ fact329 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic22 _ _ fact330 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact806 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic22 _ _ fact331 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic21 _ _ fact332 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic28 _ _ _ fact333 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic22 _ _ fact334 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic22 _ _ fact335 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic25 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact812 : CompactSpace (sp24) :=
  propLogic25 _ _ fact337 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact813 : LocallyCompactSpace (sp24) :=
  propLogic25 _ _ fact338 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact814 : PrespectralSpace (sp24) :=
  propLogic25 _ _ fact339 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact815 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic22 _ _ fact340 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic22 _ _ fact341 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h1665 : Nonempty (sp56) := condition800
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact818 : ¬(Finite (sp24)) :=
  propLogic22 _ _ fact343 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact819 : ¬(Countable (sp24)) :=
  propLogic22 _ _ fact344 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact820 : FirstCountableTopology (sp24) :=
  propLogic25 _ _ fact345 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact821 : SecondCountableTopology (sp24) :=
  propLogic25 _ _ fact346 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact822 : BaireSpace (sp24) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact823 : T0Space (sp24) :=
  propLogic25 _ _ fact348 («conditional_rule.closed-extension-t0» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition824 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1680 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1680
private theorem fact825 : ¬(T1Space (sp73)) :=
  have _h1681 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1682 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic31 _ _ _ Shared03.fact990 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact826 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h1685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1686 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic72 _ _ _ Shared03.fact1134 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact827 : ¬(T2Space (sp73)) :=
  have _h1689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1690 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic29 _ _ _ Shared03.fact1146 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact828 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  have _h1693 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1694 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic29 _ _ _ Shared03.fact1137 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact829 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h1697 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1698 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic29 _ _ _ Shared03.fact1112 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact830 : ¬(Finite (sp73)) :=
  have _h1701 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1702 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic29 _ _ _ Shared03.fact1129 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact831 : ¬(Countable (sp73)) :=
  have _h1705 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition824
  have _h1706 : Nonempty TopologyByExample.NatTopScottSpace := condition799
  propLogic29 _ _ _ Shared03.fact1126 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact832 : SecondCountableTopology (sp73) :=
  propLogic13 _ _ _ Shared03.fact1131 Shared03.fact433 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact833 : TopologyByExample.CoherentSpace Circle :=
  propLogic1 _ _ Shared03.fact104 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle)))
private theorem fact834 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact835 : ¬(T1Space (sp9)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact837 : ¬(T2Space (sp9)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact838 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact839 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic30 _ _ _ fact838 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact840 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic30 _ _ _ fact840 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact842 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact843 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic30 _ _ _ fact842 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact844 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact845 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1037 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact846 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic30 _ _ _ fact845 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact847 : TopologyByExample.BSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1501 Shared03.fact1007 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact848 : TopologyByExample.BSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact210 fact847 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact849 : TopologyByExample.CSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1502 Shared03.fact1018 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact850 : TopologyByExample.CSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact211 fact849 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact851 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1427 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact852 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact213 fact851 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact853 : ¬(CompactSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact854 : ¬(CompactSpace (sp9)) :=
  propLogic30 _ _ _ fact853 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact855 : LocallyCompactSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1426 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact856 : LocallyCompactSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact212 fact855 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact857 : PrespectralSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1524 Shared03.fact1025 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact858 : PrespectralSpace (sp9) :=
  propLogic24 _ _ _ Shared03.fact977 fact857 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact859 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic30 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact860 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ _ fact859 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact861 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact862 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic30 _ _ _ fact861 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact863 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact864 : ¬(Finite (sp9)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact865 : Countable (sp36) :=
  propLogic24 _ _ _ Shared03.fact1435 Shared03.fact1029 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact866 : Countable (sp9) :=
  propLogic24 _ _ _ Shared03.fact221 fact865 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact867 : FirstCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared03.fact1494 Shared03.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact868 : FirstCountableTopology (sp9) :=
  propLogic24 _ _ _ Shared03.fact434 fact867 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact869 : SecondCountableTopology (sp36) :=
  propLogic24 _ _ _ Shared03.fact1507 Shared03.fact1039 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact870 : SecondCountableTopology (sp9) :=
  propLogic24 _ _ _ Shared03.fact433 fact869 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact871 : BaireSpace (sp36) :=
  propLogic24 _ _ _ Shared03.fact1551 Shared03.fact1015 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact872 : BaireSpace (sp9) :=
  propLogic24 _ _ _ Shared00.fact642 fact871 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact873 : T0Space (sp36) :=
  propLogic24 _ _ _ Shared03.fact1452 Shared03.fact1044 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact874 : T0Space (sp9) :=
  propLogic24 _ _ _ Shared03.fact261 fact873 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp36)))
private theorem fact875 : TopologyByExample.TDSpace (sp36) :=
  propLogic24 _ _ _ Shared00.fact618 Shared03.fact1043 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact876 : ¬(T1Space (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact877 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact878 : ¬(T2Space (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact879 : AlexandrovDiscrete (sp36) :=
  propLogic24 _ _ _ Shared03.fact1425 fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact880 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact881 : ¬(Finite (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact882 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic20 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact883 : ¬(T1Space (sp32)) :=
  propLogic20 _ _ _ Shared03.fact990 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact1299 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact885 : ¬(T2Space (sp32)) :=
  propLogic20 _ _ _ Shared01.fact1311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact886 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact887 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact888 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact1037 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact891 : TopologyByExample.BSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact210 Shared03.fact1007 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact892 : TopologyByExample.CSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact211 Shared03.fact1018 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact893 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact213 Shared03.fact1027 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact894 : CompactSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact200 Shared03.fact1022 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact895 : LocallyCompactSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact212 Shared03.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact896 : PrespectralSpace (sp32) :=
  propLogic24 _ _ _ Shared03.fact977 Shared03.fact1025 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact897 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic30 _ _ _ Shared03.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact898 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic30 _ _ _ fact266 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact899 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic20 _ _ _ Shared01.fact1317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact900 : ¬(Finite (sp32)) :=
  propLogic20 _ _ _ Shared02.fact357 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact901 : Countable (sp32) :=
  propLogic24 _ _ _ Shared03.fact221 Shared03.fact1029 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact902 : FirstCountableTopology (sp32) :=
  propLogic24 _ _ _ Shared03.fact434 Shared03.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact903 : SecondCountableTopology (sp32) :=
  propLogic24 _ _ _ Shared03.fact433 Shared03.fact1039 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact904 : BaireSpace (sp32) :=
  propLogic24 _ _ _ Shared00.fact642 Shared03.fact1015 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact905 : T0Space (sp32) :=
  propLogic24 _ _ _ Shared03.fact261 Shared03.fact1044 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact906 : TopologyByExample.TDSpace (sp58) :=
  propLogic25 _ _ fact455 («conditional_rule.closed-extension-t-d» (X := (sp79)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition907 : Nonempty (CofiniteTopology ℕ) := by
  have h1861 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1861
  have h1860 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1861
    exact (inferInstance))
  exact h1860
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition908 : Nonempty (sp79) := by
  have h1862 : Nonempty (CofiniteTopology ℕ) := condition907
  let : Nonempty (CofiniteTopology ℕ) := h1862
  have h1859 : Nonempty (sp79) := inferInstance
  exact h1859
private theorem fact909 : ¬(T1Space (sp58)) :=
  have _h1863 : Nonempty (sp79) := condition908
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp79)))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1866 : Nonempty (sp79) := condition908
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp79)))
private theorem fact911 : ¬(T2Space (sp58)) :=
  have _h1869 : Nonempty (sp79) := condition908
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp79)))
private theorem fact912 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic22 _ _ fact459 («conditional_rule.closed-extension-d-space» (X := (sp79)))
private theorem fact913 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic22 _ _ fact460 («conditional_rule.closed-extension-well-filtered» (X := (sp79)))
private theorem fact914 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic22 _ _ fact461 («conditional_rule.closed-extension-sober» (X := (sp79)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic21 _ _ fact462 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp79)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic28 _ _ _ fact463 («conditional_rule.closed-extension-scott» (X := (sp79)))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic22 _ _ fact464 («conditional_rule.closed-extension-b-space» (X := (sp79)))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic22 _ _ fact465 («conditional_rule.closed-extension-c-space» (X := (sp79)))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic25 _ _ fact466 («conditional_rule.closed-extension-core-compact» (X := (sp79)))
private theorem fact920 : CompactSpace (sp58) :=
  propLogic25 _ _ fact467 («conditional_rule.closed-extension-compact» (X := (sp79)))
private theorem fact921 : LocallyCompactSpace (sp58) :=
  propLogic25 _ _ fact468 («conditional_rule.closed-extension-locally-compact» (X := (sp79)))
private theorem fact922 : PrespectralSpace (sp58) :=
  propLogic25 _ _ fact469 («conditional_rule.closed-extension-compact-open-basis» (X := (sp79)))
private theorem fact923 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic25 _ _ fact470 («conditional_rule.closed-extension-coherent» (X := (sp79)))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic22 _ _ fact471 («conditional_rule.closed-extension-noetherian» (X := (sp79)))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1898 : Nonempty (sp79) := condition908
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp79)))
private theorem fact926 : ¬(Finite (sp58)) :=
  propLogic22 _ _ fact473 («conditional_rule.closed-extension-finite» (X := (sp79)))
private theorem fact927 : Countable (sp58) :=
  propLogic25 _ _ fact474 («conditional_rule.closed-extension-countable» (X := (sp79)))
private theorem fact928 : FirstCountableTopology (sp58) :=
  propLogic25 _ _ fact475 («conditional_rule.closed-extension-first-countable» (X := (sp79)))
private theorem fact929 : SecondCountableTopology (sp58) :=
  propLogic25 _ _ fact476 («conditional_rule.closed-extension-second-countable» (X := (sp79)))
private theorem fact930 : BaireSpace (sp58) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (sp79)))
private theorem fact931 : T0Space (sp58) :=
  propLogic25 _ _ fact478 («conditional_rule.closed-extension-t0» (X := (sp79)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic68 _ _ _ Shared03.fact255 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact933 : ¬(T1Space (sp72)) :=
  propLogic69 _ _ _ Shared03.fact1045 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact1034 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact935 : ¬(T2Space (sp72)) :=
  propLogic69 _ _ _ Shared03.fact1047 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact936 : ¬(TopologyByExample.DSpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact225 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact937 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact251 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact938 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact252 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact939 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic68 _ _ _ Shared03.fact1057 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact244 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact941 : TopologyByExample.BSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact210 Shared03.fact1004 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact942 : TopologyByExample.CSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact211 Shared03.fact1016 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact943 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact213 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact944 : CompactSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact200 Shared03.fact198 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact945 : LocallyCompactSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact212 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact946 : PrespectralSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact977 Shared03.fact1023 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact947 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic71 _ _ _ Shared03.fact1521 Shared03.fact191 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact948 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact949 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic69 _ _ _ Shared03.fact1055 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact950 : ¬(Finite (sp72)) :=
  propLogic69 _ _ _ Shared03.fact229 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact951 : Countable (sp72) :=
  propLogic71 _ _ _ Shared03.fact221 Shared03.fact219 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact952 : FirstCountableTopology (sp72) :=
  propLogic71 _ _ _ Shared03.fact434 Shared03.fact1031 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact953 : SecondCountableTopology (sp72) :=
  propLogic71 _ _ _ Shared03.fact433 Shared03.fact218 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact954 : BaireSpace (sp72) :=
  propLogic71 _ _ _ Shared00.fact642 Shared03.fact1008 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact955 : T0Space (sp72) :=
  propLogic71 _ _ _ Shared03.fact261 Shared03.fact217 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp84)))
private theorem fact956 : ¬(TopologyByExample.TDSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic69 _ _ _ Shared03.fact168 («conditional_rule.sum-t-d» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact957 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic29 _ _ _ fact956 («conditional_rule.sum-t-d» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact958 : ¬(T1Space (sp47)) :=
  propLogic31 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact959 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact960 : ¬(T2Space (sp47)) :=
  propLogic31 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact961 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact962 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact963 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact964 : ¬(AlexandrovDiscrete ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic69 _ _ _ Shared03.fact131 («conditional_rule.sum-alexandrov» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact965 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic29 _ _ _ fact964 («conditional_rule.sum-alexandrov» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact966 : ¬(TopologyByExample.ScottTopologySpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic68 _ _ _ Shared03.fact244 («conditional_rule.sum-scott» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic29 _ _ _ fact966 («conditional_rule.sum-scott» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact968 : ¬(TopologyByExample.BSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic69 _ _ _ Shared03.fact130 («conditional_rule.sum-b-space» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic29 _ _ _ fact968 («conditional_rule.sum-b-space» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact970 : TopologyByExample.CSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact1016 Shared03.fact167 («conditional_rule.sum-c-space» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact971 : TopologyByExample.CSpace (sp47) :=
  propLogic70 _ _ _ fact970 Shared03.fact727 («conditional_rule.sum-c-space» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact972 : TopologyByExample.CoreCompactSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact206 Shared03.fact141 («conditional_rule.sum-core-compact» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact973 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic70 _ _ _ fact972 Shared03.fact733 («conditional_rule.sum-core-compact» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact974 : CompactSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact198 Shared03.fact137 («conditional_rule.sum-compact» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact975 : CompactSpace (sp47) :=
  propLogic70 _ _ _ fact974 Shared03.fact730 («conditional_rule.sum-compact» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact976 : LocallyCompactSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact205 Shared03.fact140 («conditional_rule.sum-locally-compact» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact977 : LocallyCompactSpace (sp47) :=
  propLogic70 _ _ _ fact976 Shared03.fact732 («conditional_rule.sum-locally-compact» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact978 : ¬(PrespectralSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic69 _ _ _ Shared03.fact129 («conditional_rule.sum-compact-open-basis» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact979 : ¬(PrespectralSpace (sp47)) :=
  propLogic29 _ _ _ fact978 («conditional_rule.sum-compact-open-basis» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact980 : TopologyByExample.CoherentSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact191 Shared03.fact135 («conditional_rule.sum-coherent» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact981 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic70 _ _ _ fact980 Shared03.fact729 («conditional_rule.sum-coherent» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact982 : ¬(TopologicalSpace.NoetherianSpace ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic68 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic29 _ _ _ fact982 («conditional_rule.sum-noetherian» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact985 : ¬(Finite (sp47)) :=
  propLogic31 _ _ _ Shared03.fact736 («conditional_rule.sum-finite» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact986 : Countable ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact219 Shared03.fact143 («conditional_rule.sum-countable» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact987 : Countable (sp47) :=
  propLogic70 _ _ _ fact986 Shared03.fact734 («conditional_rule.sum-countable» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact988 : FirstCountableTopology ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact1031 Shared03.fact157 («conditional_rule.sum-first-countable» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact989 : FirstCountableTopology (sp47) :=
  propLogic70 _ _ _ fact988 Shared03.fact737 («conditional_rule.sum-first-countable» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact990 : SecondCountableTopology ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact218 Shared03.fact156 («conditional_rule.sum-second-countable» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact991 : SecondCountableTopology (sp47) :=
  propLogic70 _ _ _ fact990 Shared03.fact741 («conditional_rule.sum-second-countable» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact992 : ¬(BaireSpace (sp47)) :=
  propLogic31 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact993 : T0Space ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ Shared03.fact217 Shared03.fact147 («conditional_rule.sum-t0» (X := (sp84)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact994 : T0Space (sp47) :=
  propLogic70 _ _ _ fact993 Shared03.fact743 («conditional_rule.sum-t0» (X := ((sp84) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact995 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact169 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact996 : ¬(T1Space (sp49)) :=
  propLogic68 _ _ _ Shared03.fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact159 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact998 : ¬(T2Space (sp49)) :=
  propLogic68 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact999 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact152 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1000 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact173 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1001 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact166 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1002 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic68 _ _ _ Shared03.fact132 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1003 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic69 _ _ _ Shared03.fact244 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1004 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact133 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1005 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ Shared03.fact167 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1006 : TopologyByExample.CSpace (sp49) :=
  propLogic71 _ _ _ fact1005 Shared03.fact1016 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1007 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic71 _ _ _ Shared03.fact142 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1008 : CompactSpace (sp49) :=
  propLogic71 _ _ _ Shared03.fact138 Shared03.fact198 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1009 : LocallyCompactSpace (sp49) :=
  propLogic71 _ _ _ Shared03.fact160 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1010 : ¬(PrespectralSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact139 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1011 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic71 _ _ _ Shared03.fact136 Shared03.fact191 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1012 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact162 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1013 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic68 _ _ _ Shared03.fact174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1014 : ¬(Finite (sp49)) :=
  propLogic68 _ _ _ Shared03.fact155 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1015 : Countable (sp49) :=
  propLogic71 _ _ _ Shared03.fact144 Shared03.fact219 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1016 : FirstCountableTopology (sp49) :=
  propLogic71 _ _ _ Shared03.fact158 Shared03.fact1031 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1017 : SecondCountableTopology (sp49) :=
  propLogic71 _ _ _ Shared03.fact163 Shared03.fact218 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1018 : BaireSpace (sp49) :=
  propLogic71 _ _ _ Shared03.fact134 Shared03.fact1008 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1019 : T0Space (sp49) :=
  propLogic71 _ _ _ Shared03.fact170 Shared03.fact217 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (sp84)))
private theorem fact1020 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic29 _ _ _ fact957 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1021 : ¬(T1Space (sp2)) :=
  propLogic31 _ _ _ Shared00.fact1150 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1022 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic31 _ _ _ Shared00.fact1142 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1023 : ¬(T2Space (sp2)) :=
  propLogic31 _ _ _ Shared00.fact1151 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1024 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic29 _ _ _ fact961 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1025 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic29 _ _ _ fact962 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1026 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic29 _ _ _ fact963 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1027 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic29 _ _ _ fact965 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1028 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic29 _ _ _ fact967 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic29 _ _ _ fact969 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1030 : TopologyByExample.CSpace (sp2) :=
  propLogic70 _ _ _ fact971 Shared03.fact1619 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1031 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic70 _ _ _ fact973 Shared03.fact1428 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1032 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ _ Shared03.fact1557 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1033 : LocallyCompactSpace (sp2) :=
  propLogic70 _ _ _ fact977 Shared03.fact1568 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1034 : ¬(PrespectralSpace (sp2)) :=
  propLogic29 _ _ _ fact979 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1035 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic31 _ _ _ Shared03.fact1555 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1036 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ _ Shared03.fact1570 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1037 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic31 _ _ _ Shared00.fact1153 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1038 : ¬(Finite (sp2)) :=
  propLogic31 _ _ _ Shared00.fact1140 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1039 : Countable (sp2) :=
  propLogic70 _ _ _ fact987 Shared03.fact1436 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1040 : FirstCountableTopology (sp2) :=
  propLogic70 _ _ _ fact989 Shared03.fact1565 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1041 : SecondCountableTopology (sp2) :=
  propLogic70 _ _ _ fact991 Shared03.fact1575 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1042 : ¬(BaireSpace (sp2)) :=
  propLogic29 _ _ _ fact992 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1043 : T0Space (sp2) :=
  propLogic70 _ _ _ fact994 Shared03.fact1453 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1044 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic29 _ _ _ fact995 («conditional_rule.sum-t-d» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1045 : ¬(T1Space (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1150 («conditional_rule.sum-t1» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1142 («conditional_rule.sum-kc-space» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1047 : ¬(T2Space (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1151 («conditional_rule.sum-t2» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1048 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic29 _ _ _ fact999 («conditional_rule.sum-d-space» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1049 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic29 _ _ _ fact1000 («conditional_rule.sum-well-filtered» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1050 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic29 _ _ _ fact1001 («conditional_rule.sum-sober» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic29 _ _ _ fact1002 («conditional_rule.sum-alexandrov» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1052 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic29 _ _ _ fact1003 («conditional_rule.sum-scott» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic29 _ _ _ fact1004 («conditional_rule.sum-b-space» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1054 : TopologyByExample.CSpace (sp4) :=
  propLogic70 _ _ _ fact1006 Shared03.fact1619 («conditional_rule.sum-c-space» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1055 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic70 _ _ _ fact1007 Shared03.fact1428 («conditional_rule.sum-core-compact» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1056 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact1557 («conditional_rule.sum-compact» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1057 : LocallyCompactSpace (sp4) :=
  propLogic70 _ _ _ fact1009 Shared03.fact1568 («conditional_rule.sum-locally-compact» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1058 : ¬(PrespectralSpace (sp4)) :=
  propLogic29 _ _ _ fact1010 («conditional_rule.sum-compact-open-basis» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1059 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact1555 («conditional_rule.sum-coherent» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact1570 («conditional_rule.sum-noetherian» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1153 («conditional_rule.sum-zero-dimensional» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1062 : ¬(Finite (sp4)) :=
  propLogic31 _ _ _ Shared00.fact1140 («conditional_rule.sum-finite» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1063 : Countable (sp4) :=
  propLogic70 _ _ _ fact1015 Shared03.fact1436 («conditional_rule.sum-countable» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1064 : FirstCountableTopology (sp4) :=
  propLogic70 _ _ _ fact1016 Shared03.fact1565 («conditional_rule.sum-first-countable» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1065 : SecondCountableTopology (sp4) :=
  propLogic70 _ _ _ fact1017 Shared03.fact1575 («conditional_rule.sum-second-countable» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1066 : BaireSpace (sp4) :=
  propLogic70 _ _ _ fact1018 Shared03.fact1553 («conditional_rule.sum-baire» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1067 : T0Space (sp4) :=
  propLogic70 _ _ _ fact1019 Shared03.fact1453 («conditional_rule.sum-t0» (X := (sp49)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1068 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic29 _ _ _ fact957 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1069 : ¬(T1Space (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1070 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1071 : ¬(T2Space (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1072 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic29 _ _ _ fact961 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1073 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic29 _ _ _ fact962 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1074 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic29 _ _ _ fact963 («conditional_rule.sum-sober» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1075 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic29 _ _ _ fact965 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1076 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic29 _ _ _ fact967 («conditional_rule.sum-scott» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1077 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic29 _ _ _ fact969 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1078 : TopologyByExample.CSpace (sp16) :=
  propLogic70 _ _ _ fact971 Shared03.fact1502 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic70 _ _ _ fact973 Shared03.fact1427 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1080 : ¬(CompactSpace (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1081 : LocallyCompactSpace (sp16) :=
  propLogic70 _ _ _ fact977 Shared03.fact1426 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1082 : ¬(PrespectralSpace (sp16)) :=
  propLogic29 _ _ _ fact979 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1083 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic70 _ _ _ fact981 Shared03.fact1475 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1084 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1085 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1086 : ¬(Finite (sp16)) :=
  propLogic31 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1087 : Countable (sp16) :=
  propLogic70 _ _ _ fact987 Shared03.fact1435 («conditional_rule.sum-countable» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1088 : FirstCountableTopology (sp16) :=
  propLogic70 _ _ _ fact989 Shared03.fact1494 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1089 : SecondCountableTopology (sp16) :=
  propLogic70 _ _ _ fact991 Shared03.fact1507 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1090 : ¬(BaireSpace (sp16)) :=
  propLogic29 _ _ _ fact992 («conditional_rule.sum-baire» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1091 : T0Space (sp16) :=
  propLogic70 _ _ _ fact994 Shared03.fact1452 («conditional_rule.sum-t0» (X := (sp47)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1092 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic29 _ _ _ fact995 («conditional_rule.sum-t-d» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1093 : ¬(T1Space (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1535 («conditional_rule.sum-t1» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1094 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1537 («conditional_rule.sum-kc-space» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1095 : ¬(T2Space (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1545 («conditional_rule.sum-t2» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1096 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic29 _ _ _ fact999 («conditional_rule.sum-d-space» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1097 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic29 _ _ _ fact1000 («conditional_rule.sum-well-filtered» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1098 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic29 _ _ _ fact1001 («conditional_rule.sum-sober» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1099 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic29 _ _ _ fact1002 («conditional_rule.sum-alexandrov» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1100 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic29 _ _ _ fact1003 («conditional_rule.sum-scott» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1101 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic29 _ _ _ fact1004 («conditional_rule.sum-b-space» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1102 : TopologyByExample.CSpace (sp18) :=
  propLogic70 _ _ _ fact1006 Shared03.fact1502 («conditional_rule.sum-c-space» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1103 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic70 _ _ _ fact1007 Shared03.fact1427 («conditional_rule.sum-core-compact» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1104 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1480 («conditional_rule.sum-compact» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1105 : LocallyCompactSpace (sp18) :=
  propLogic70 _ _ _ fact1009 Shared03.fact1426 («conditional_rule.sum-locally-compact» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1106 : ¬(PrespectralSpace (sp18)) :=
  propLogic29 _ _ _ fact1010 («conditional_rule.sum-compact-open-basis» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1107 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic70 _ _ _ fact1011 Shared03.fact1475 («conditional_rule.sum-coherent» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1108 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1499 («conditional_rule.sum-noetherian» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1109 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1549 («conditional_rule.sum-zero-dimensional» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1110 : ¬(Finite (sp18)) :=
  propLogic31 _ _ _ Shared03.fact1492 («conditional_rule.sum-finite» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1111 : Countable (sp18) :=
  propLogic70 _ _ _ fact1015 Shared03.fact1435 («conditional_rule.sum-countable» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1112 : FirstCountableTopology (sp18) :=
  propLogic70 _ _ _ fact1016 Shared03.fact1494 («conditional_rule.sum-first-countable» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1113 : SecondCountableTopology (sp18) :=
  propLogic70 _ _ _ fact1017 Shared03.fact1507 («conditional_rule.sum-second-countable» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1114 : BaireSpace (sp18) :=
  propLogic70 _ _ _ fact1018 Shared03.fact1551 («conditional_rule.sum-baire» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1115 : T0Space (sp18) :=
  propLogic70 _ _ _ fact1019 Shared03.fact1452 («conditional_rule.sum-t0» (X := (sp49)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1116 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic29 _ _ _ fact957 («conditional_rule.sum-t-d» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1117 : ¬(T1Space (sp17)) :=
  propLogic31 _ _ _ Shared03.fact971 («conditional_rule.sum-t1» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic31 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1119 : ¬(T2Space (sp17)) :=
  propLogic31 _ _ _ Shared03.fact972 («conditional_rule.sum-t2» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1120 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic29 _ _ _ fact961 («conditional_rule.sum-d-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1121 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic29 _ _ _ fact962 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1122 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic29 _ _ _ fact963 («conditional_rule.sum-sober» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic29 _ _ _ fact965 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1124 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic29 _ _ _ fact967 («conditional_rule.sum-scott» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1125 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic29 _ _ _ fact969 («conditional_rule.sum-b-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1126 : TopologyByExample.CSpace (sp17) :=
  propLogic70 _ _ _ fact971 Shared03.fact909 («conditional_rule.sum-c-space» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1127 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic70 _ _ _ fact973 Shared03.fact962 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1128 : CompactSpace (sp17) :=
  propLogic70 _ _ _ fact975 Shared03.fact958 («conditional_rule.sum-compact» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1129 : LocallyCompactSpace (sp17) :=
  propLogic70 _ _ _ fact977 Shared03.fact961 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1130 : ¬(PrespectralSpace (sp17)) :=
  propLogic29 _ _ _ fact979 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1131 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic31 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic31 _ _ _ Shared03.fact974 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1134 : ¬(Finite (sp17)) :=
  propLogic31 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1135 : Countable (sp17) :=
  propLogic70 _ _ _ fact987 Shared03.fact916 («conditional_rule.sum-countable» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1136 : FirstCountableTopology (sp17) :=
  propLogic70 _ _ _ fact989 Shared03.fact901 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1137 : SecondCountableTopology (sp17) :=
  propLogic70 _ _ _ fact991 Shared03.fact917 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1138 : ¬(BaireSpace (sp17)) :=
  propLogic29 _ _ _ fact992 («conditional_rule.sum-baire» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1139 : T0Space (sp17) :=
  propLogic70 _ _ _ fact994 Shared03.fact928 («conditional_rule.sum-t0» (X := (sp47)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1140 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic29 _ _ _ fact995 («conditional_rule.sum-t-d» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1141 : ¬(T1Space (sp19)) :=
  propLogic31 _ _ _ Shared03.fact971 («conditional_rule.sum-t1» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1142 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact965 («conditional_rule.sum-kc-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1143 : ¬(T2Space (sp19)) :=
  propLogic31 _ _ _ Shared03.fact972 («conditional_rule.sum-t2» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1144 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic29 _ _ _ fact999 («conditional_rule.sum-d-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1145 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic29 _ _ _ fact1000 («conditional_rule.sum-well-filtered» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1146 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic29 _ _ _ fact1001 («conditional_rule.sum-sober» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic29 _ _ _ fact1002 («conditional_rule.sum-alexandrov» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1148 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic29 _ _ _ fact1003 («conditional_rule.sum-scott» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1149 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic29 _ _ _ fact1004 («conditional_rule.sum-b-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1150 : TopologyByExample.CSpace (sp19) :=
  propLogic70 _ _ _ fact1006 Shared03.fact909 («conditional_rule.sum-c-space» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1151 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic70 _ _ _ fact1007 Shared03.fact962 («conditional_rule.sum-core-compact» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1152 : CompactSpace (sp19) :=
  propLogic70 _ _ _ fact1008 Shared03.fact958 («conditional_rule.sum-compact» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1153 : LocallyCompactSpace (sp19) :=
  propLogic70 _ _ _ fact1009 Shared03.fact961 («conditional_rule.sum-locally-compact» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1154 : ¬(PrespectralSpace (sp19)) :=
  propLogic29 _ _ _ fact1010 («conditional_rule.sum-compact-open-basis» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1155 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact890 («conditional_rule.sum-coherent» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1156 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact967 («conditional_rule.sum-noetherian» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1157 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic31 _ _ _ Shared03.fact974 («conditional_rule.sum-zero-dimensional» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1158 : ¬(Finite (sp19)) :=
  propLogic31 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1159 : Countable (sp19) :=
  propLogic70 _ _ _ fact1015 Shared03.fact916 («conditional_rule.sum-countable» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1160 : FirstCountableTopology (sp19) :=
  propLogic70 _ _ _ fact1016 Shared03.fact901 («conditional_rule.sum-first-countable» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1161 : SecondCountableTopology (sp19) :=
  propLogic70 _ _ _ fact1017 Shared03.fact917 («conditional_rule.sum-second-countable» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1162 : BaireSpace (sp19) :=
  propLogic70 _ _ _ fact1018 Shared03.fact957 («conditional_rule.sum-baire» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1163 : T0Space (sp19) :=
  propLogic70 _ _ _ fact1019 Shared03.fact928 («conditional_rule.sum-t0» (X := (sp49)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1164 : TopologyByExample.TDSpace (sp65) :=
  propLogic71 _ _ _ Shared01.fact1927 Shared03.fact112 («conditional_rule.sum-t-d» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1165 : T1Space (sp65) :=
  propLogic71 _ _ _ Shared01.fact1909 Shared03.fact100 («conditional_rule.sum-t1» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1166 : TopologyByExample.KCSpace (sp65) :=
  propLogic71 _ _ _ Shared01.fact1913 Shared03.fact104 («conditional_rule.sum-kc-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1167 : ¬(T2Space (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1928 («conditional_rule.sum-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1168 : TopologyByExample.DSpace (sp65) :=
  propLogic71 _ _ _ Shared01.fact1924 Shared03.fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1169 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic71 _ _ _ Shared01.fact1920 Shared03.fact128 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1170 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1926 («conditional_rule.sum-sober» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1171 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic69 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1172 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic69 _ _ _ Shared03.fact126 («conditional_rule.sum-scott» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1173 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic69 _ _ _ Shared03.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1174 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic69 _ _ _ Shared03.fact113 («conditional_rule.sum-c-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1175 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1923 («conditional_rule.sum-core-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1176 : CompactSpace (sp65) :=
  propLogic71 _ _ _ Shared01.fact1915 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1177 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1922 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1178 : ¬(PrespectralSpace (sp65)) :=
  propLogic69 _ _ _ Shared03.fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1179 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic71 _ _ _ Shared01.fact1914 fact833 («conditional_rule.sum-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic69 _ _ _ Shared03.fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1181 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic69 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1182 : ¬(Finite (sp65)) :=
  propLogic69 _ _ _ Shared03.fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1183 : ¬(Countable (sp65)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1184 : ¬(FirstCountableTopology (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1921 («conditional_rule.sum-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1185 : ¬(SecondCountableTopology (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1925 («conditional_rule.sum-second-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1186 : ¬(BaireSpace (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1912 («conditional_rule.sum-baire» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1187 : T0Space (sp65) :=
  propLogic71 _ _ _ Shared01.fact1916 Shared03.fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1188 : TopologyByExample.TDSpace (sp67) :=
  propLogic71 _ _ _ Shared00.fact489 Shared03.fact112 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1189 : T1Space (sp67) :=
  propLogic71 _ _ _ Shared00.fact476 Shared03.fact100 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic68 _ _ _ Shared00.fact482 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1191 : ¬(T2Space (sp67)) :=
  propLogic68 _ _ _ Shared00.fact492 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1192 : TopologyByExample.DSpace (sp67) :=
  propLogic71 _ _ _ Shared00.fact477 Shared03.fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1193 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic68 _ _ _ Shared00.fact494 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1194 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic68 _ _ _ Shared00.fact488 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic69 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact126 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact113 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1199 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic71 _ _ _ Shared00.fact474 Shared03.fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1200 : CompactSpace (sp67) :=
  propLogic71 _ _ _ Shared00.fact472 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1201 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic68 _ _ _ Shared00.fact468 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1202 : ¬(PrespectralSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1203 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  propLogic68 _ _ _ Shared00.fact471 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic69 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1206 : ¬(Finite (sp67)) :=
  propLogic69 _ _ _ Shared03.fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1207 : ¬(Countable (sp67)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1208 : ¬(FirstCountableTopology (sp67)) :=
  propLogic68 _ _ _ Shared00.fact453 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1209 : ¬(SecondCountableTopology (sp67)) :=
  propLogic68 _ _ _ Shared00.fact486 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1210 : ¬(BaireSpace (sp67)) :=
  propLogic68 _ _ _ Shared00.fact467 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1211 : T0Space (sp67) :=
  propLogic71 _ _ _ Shared00.fact491 Shared03.fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point)) (Y := (Circle)))
private theorem fact1212 : TopologyByExample.TDSpace (sp35) :=
  propLogic71 _ _ _ Shared01.fact514 Shared03.fact112 («conditional_rule.sum-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1213 : T1Space (sp35) :=
  propLogic71 _ _ _ Shared01.fact496 Shared03.fact100 («conditional_rule.sum-t1» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact504 («conditional_rule.sum-kc-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1215 : ¬(T2Space (sp35)) :=
  propLogic68 _ _ _ Shared01.fact518 («conditional_rule.sum-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1216 : TopologyByExample.DSpace (sp35) :=
  propLogic71 _ _ _ Shared01.fact497 Shared03.fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact513 («conditional_rule.sum-sober» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic69 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic69 _ _ _ Shared03.fact126 («conditional_rule.sum-scott» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic69 _ _ _ Shared03.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic69 _ _ _ Shared03.fact113 («conditional_rule.sum-c-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1223 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic71 _ _ _ Shared01.fact490 Shared03.fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1224 : CompactSpace (sp35) :=
  propLogic71 _ _ _ Shared01.fact487 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1226 : ¬(PrespectralSpace (sp35)) :=
  propLogic69 _ _ _ Shared03.fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1227 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic68 _ _ _ Shared01.fact486 («conditional_rule.sum-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic69 _ _ _ Shared03.fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic69 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1230 : ¬(Finite (sp35)) :=
  propLogic69 _ _ _ Shared03.fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1231 : ¬(Countable (sp35)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1232 : ¬(FirstCountableTopology (sp35)) :=
  propLogic68 _ _ _ Shared01.fact471 («conditional_rule.sum-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1233 : ¬(SecondCountableTopology (sp35)) :=
  propLogic68 _ _ _ Shared01.fact510 («conditional_rule.sum-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1234 : BaireSpace (sp35) :=
  propLogic71 _ _ _ Shared01.fact480 Shared03.fact111 («conditional_rule.sum-baire» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1235 : T0Space (sp35) :=
  propLogic71 _ _ _ Shared01.fact517 Shared03.fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) (Y := (Circle)))
private theorem fact1236 : TopologyByExample.TDSpace (sp68) :=
  propLogic71 _ _ _ Shared02.fact922 Shared03.fact112 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1237 : ¬(T1Space (sp68)) :=
  propLogic68 _ _ _ Shared02.fact924 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1238 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic68 _ _ _ Shared02.fact918 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1239 : ¬(T2Space (sp68)) :=
  propLogic68 _ _ _ Shared02.fact925 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1240 : TopologyByExample.DSpace (sp68) :=
  propLogic71 _ _ _ Shared02.fact916 Shared03.fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1241 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic68 _ _ _ Shared02.fact926 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1242 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic68 _ _ _ Shared02.fact921 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1243 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic69 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1244 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact126 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1245 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1246 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact113 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1247 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic71 _ _ _ Shared02.fact915 Shared03.fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1248 : CompactSpace (sp68) :=
  propLogic71 _ _ _ Shared02.fact914 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1249 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic68 _ _ _ Shared02.fact919 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1250 : ¬(PrespectralSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1251 : ¬(TopologyByExample.CoherentSpace (sp68)) :=
  propLogic68 _ _ _ Shared02.fact913 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1252 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic69 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1254 : ¬(Finite (sp68)) :=
  propLogic69 _ _ _ Shared03.fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1255 : ¬(Countable (sp68)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1256 : FirstCountableTopology (sp68) :=
  propLogic71 _ _ _ Shared02.fact917 Shared03.fact121 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1257 : SecondCountableTopology (sp68) :=
  propLogic71 _ _ _ Shared02.fact920 Shared03.fact124 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1258 : ¬(BaireSpace (sp68)) :=
  propLogic68 _ _ _ Shared02.fact912 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1259 : T0Space (sp68) :=
  propLogic71 _ _ _ Shared02.fact923 Shared03.fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1260 : TopologyByExample.TDSpace (sp39) :=
  propLogic71 _ _ _ Shared03.fact825 Shared03.fact112 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1261 : ¬(T1Space (sp39)) :=
  propLogic68 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact816 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1263 : ¬(T2Space (sp39)) :=
  propLogic68 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1264 : TopologyByExample.DSpace (sp39) :=
  propLogic71 _ _ _ Shared03.fact812 Shared03.fact119 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1265 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact832 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1266 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact823 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic69 _ _ _ Shared03.fact103 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact126 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact108 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact113 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1271 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic71 _ _ _ Shared03.fact809 Shared03.fact116 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1272 : CompactSpace (sp39) :=
  propLogic71 _ _ _ Shared03.fact807 Shared03.fact105 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1273 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact818 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1274 : ¬(PrespectralSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact107 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1275 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic68 _ _ _ Shared03.fact806 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact125 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic69 _ _ _ Shared03.fact106 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1278 : ¬(Finite (sp39)) :=
  propLogic69 _ _ _ Shared03.fact120 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1279 : ¬(Countable (sp39)) :=
  propLogic69 _ _ _ Shared03.fact118 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1280 : FirstCountableTopology (sp39) :=
  propLogic71 _ _ _ Shared03.fact814 Shared03.fact121 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1281 : SecondCountableTopology (sp39) :=
  propLogic71 _ _ _ Shared03.fact821 Shared03.fact124 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1282 : BaireSpace (sp39) :=
  propLogic71 _ _ _ Shared03.fact804 Shared03.fact111 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1283 : T0Space (sp39) :=
  propLogic71 _ _ _ Shared03.fact827 Shared03.fact123 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) (Y := (Circle)))
private theorem fact1284 : TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo := inferInstance
private theorem fact1285 : SecondCountableTopology TopologyByExample.ChenDcpo := inferInstance
private theorem fact1286 : TopologyByExample.DSpace TopologyByExample.ChenDcpo := inferInstance
private theorem fact1287 : ¬(TopologyByExample.SoberSpace TopologyByExample.ChenDcpo) := TopologyByExample.ChenDcpo.not_soberSpace
private theorem fact1288 : ¬(LocallyCompactSpace TopologyByExample.ChenDcpo) :=
  propLogic139 _ _ _ _ _ fact1285 fact1284 fact1286 fact1287 (fun _ _ _ _ ↦ «conditional_rule.second-countable-locally-compact-scott-d-space-implies-sober» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1289 : ¬(AlexandrovDiscrete TopologyByExample.ChenDcpo) :=
  propLogic2 _ _ fact1288 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1290 : ¬(TopologyByExample.TDSpace TopologyByExample.ChenDcpo) :=
  propLogic3 _ _ _ fact1284 fact1289 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1291 : TopologyByExample.UltraconnectedSpace TopologyByExample.ChenDcpo := TopologyByExample.ChenDcpo.ultraconnectedSpace
private theorem fact1292 : NormalSpace TopologyByExample.ChenDcpo :=
  propLogic1 _ _ fact1291 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1293 : TopologyByExample.PseudonormalSpace TopologyByExample.ChenDcpo :=
  propLogic0 _ _ fact1292 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1294 : CompactSpace TopologyByExample.ChenDcpo := inferInstance
private theorem fact1295 : WeaklyLocallyCompactSpace TopologyByExample.ChenDcpo :=
  propLogic0 _ _ fact1294 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1296 : ¬(RegularSpace TopologyByExample.ChenDcpo) :=
  propLogic60 _ _ _ fact1295 fact1288 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1297 : ¬(T1Space TopologyByExample.ChenDcpo) :=
  propLogic12 _ _ _ fact1293 fact1296 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1298 : FirstCountableTopology TopologyByExample.ChenDcpo :=
  propLogic1 _ _ fact1285 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1299 : ¬(T2Space TopologyByExample.ChenDcpo) :=
  propLogic9 _ _ fact1287 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1300 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ChenDcpo) :=
  propLogic36 _ _ _ fact1298 fact1299 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1301 : ¬(TopologyByExample.KCSpace TopologyByExample.ChenDcpo) :=
  propLogic2 _ _ fact1300 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1302 : TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo := inferInstance
private theorem fact1303 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo) :=
  propLogic12 _ _ _ fact1302 fact1288 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1304 : ¬(TopologyByExample.CSpace TopologyByExample.ChenDcpo) :=
  propLogic34 _ _ _ fact1286 fact1287 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1305 : ¬(TopologyByExample.BSpace TopologyByExample.ChenDcpo) :=
  propLogic2 _ _ fact1304 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1306 : ¬(PrespectralSpace TopologyByExample.ChenDcpo) :=
  propLogic100 _ _ _ _ fact1284 fact1286 fact1287 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1307 : ¬(TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo) :=
  propLogic47 _ _ _ _ _ fact1298 fact1302 fact1286 fact1288 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1308 : T0Space TopologyByExample.ChenDcpo :=
  propLogic0 _ _ fact1286 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1309 : ¬(Countable TopologyByExample.ChenDcpo) :=
  propLogic140 _ _ _ _ _ fact1302 fact1284 fact1286 fact1287 (fun _ _ _ _ ↦ «conditional_rule.countable-core-compact-scott-d-space-implies-sober» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1310 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ChenDcpo) :=
  propLogic108 _ _ _ _ fact1308 fact1285 fact1309 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1311 : ¬(TotallySeparatedSpace TopologyByExample.ChenDcpo) :=
  propLogic9 _ _ fact1299 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1312 : ¬(ZeroDimensionalSpace TopologyByExample.ChenDcpo) :=
  propLogic12 _ _ _ fact1308 fact1311 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1313 : ¬(Finite TopologyByExample.ChenDcpo) :=
  propLogic9 _ _ fact1309 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1314 : ¬(BaireSpace TopologyByExample.ChenDcpo) := TopologyByExample.ChenDcpo.not_baireSpace
private theorem fact1315 : ¬(TopologyByExample.TDSpace (sp85)) :=
  propLogic29 _ _ _ fact1290 («conditional_rule.sum-t-d» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1316 : ¬(T1Space (sp85)) :=
  propLogic29 _ _ _ fact1297 («conditional_rule.sum-t1» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp85)) :=
  propLogic29 _ _ _ fact1301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1318 : ¬(T2Space (sp85)) :=
  propLogic29 _ _ _ fact1299 («conditional_rule.sum-t2» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1319 : TopologyByExample.DSpace (sp85) :=
  propLogic70 _ _ _ fact1286 Shared00.fact524 («conditional_rule.sum-d-space» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp85)) :=
  propLogic29 _ _ _ fact1303 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp85)) :=
  propLogic29 _ _ _ fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1322 : ¬(AlexandrovDiscrete (sp85)) :=
  propLogic29 _ _ _ fact1289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1323 : TopologyByExample.ScottTopologySpace (sp85) :=
  propLogic70 _ _ _ fact1284 Shared00.fact529 («conditional_rule.sum-scott» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1324 : ¬(TopologyByExample.BSpace (sp85)) :=
  propLogic29 _ _ _ fact1305 («conditional_rule.sum-b-space» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1325 : ¬(TopologyByExample.CSpace (sp85)) :=
  propLogic29 _ _ _ fact1304 («conditional_rule.sum-c-space» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1326 : TopologyByExample.CoreCompactSpace (sp85) :=
  propLogic70 _ _ _ fact1302 Shared02.fact1805 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1327 : ¬(CompactSpace (sp85)) :=
  propLogic31 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1328 : ¬(LocallyCompactSpace (sp85)) :=
  propLogic29 _ _ _ fact1288 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1329 : ¬(PrespectralSpace (sp85)) :=
  propLogic29 _ _ _ fact1306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1330 : ¬(TopologyByExample.CoherentSpace (sp85)) :=
  propLogic29 _ _ _ fact1307 («conditional_rule.sum-coherent» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1331 : ¬(TopologicalSpace.NoetherianSpace (sp85)) :=
  propLogic29 _ _ _ fact1310 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1332 : ¬(ZeroDimensionalSpace (sp85)) :=
  propLogic29 _ _ _ fact1312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1333 : ¬(Finite (sp85)) :=
  propLogic29 _ _ _ fact1313 («conditional_rule.sum-finite» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1334 : ¬(Countable (sp85)) :=
  propLogic29 _ _ _ fact1309 («conditional_rule.sum-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1335 : FirstCountableTopology (sp85) :=
  propLogic70 _ _ _ fact1298 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1336 : SecondCountableTopology (sp85) :=
  propLogic70 _ _ _ fact1285 Shared00.fact525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1337 : ¬(BaireSpace (sp85)) :=
  propLogic29 _ _ _ fact1314 («conditional_rule.sum-baire» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1338 : T0Space (sp85) :=
  propLogic70 _ _ _ fact1308 Shared02.fact1816 («conditional_rule.sum-t0» (X := (TopologyByExample.ChenDcpo)) (Y := (ℕ)))
private theorem fact1339 : ¬(TopologyByExample.TDSpace (sp82)) :=
  propLogic29 _ _ _ fact1290 («conditional_rule.sum-t-d» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1340 : ¬(T1Space (sp82)) :=
  propLogic29 _ _ _ fact1297 («conditional_rule.sum-t1» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp82)) :=
  propLogic29 _ _ _ fact1301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1342 : ¬(T2Space (sp82)) :=
  propLogic29 _ _ _ fact1299 («conditional_rule.sum-t2» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1343 : TopologyByExample.DSpace (sp82) :=
  propLogic70 _ _ _ fact1286 Shared03.fact568 («conditional_rule.sum-d-space» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1344 : ¬(TopologyByExample.WellFilteredSpace (sp82)) :=
  propLogic29 _ _ _ fact1303 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp82)) :=
  propLogic29 _ _ _ fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp82)) :=
  propLogic29 _ _ _ fact1289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1347 : TopologyByExample.ScottTopologySpace (sp82) :=
  propLogic70 _ _ _ fact1284 Shared03.fact572 («conditional_rule.sum-scott» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp82)) :=
  propLogic29 _ _ _ fact1305 («conditional_rule.sum-b-space» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp82)) :=
  propLogic29 _ _ _ fact1304 («conditional_rule.sum-c-space» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1350 : TopologyByExample.CoreCompactSpace (sp82) :=
  propLogic70 _ _ _ fact1302 Shared03.fact565 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1351 : ¬(CompactSpace (sp82)) :=
  propLogic31 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1352 : ¬(LocallyCompactSpace (sp82)) :=
  propLogic29 _ _ _ fact1288 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1353 : ¬(PrespectralSpace (sp82)) :=
  propLogic29 _ _ _ fact1306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1354 : ¬(TopologyByExample.CoherentSpace (sp82)) :=
  propLogic29 _ _ _ fact1307 («conditional_rule.sum-coherent» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp82)) :=
  propLogic29 _ _ _ fact1310 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp82)) :=
  propLogic29 _ _ _ fact1312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1357 : ¬(Finite (sp82)) :=
  propLogic29 _ _ _ fact1313 («conditional_rule.sum-finite» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1358 : ¬(Countable (sp82)) :=
  propLogic29 _ _ _ fact1309 («conditional_rule.sum-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1359 : FirstCountableTopology (sp82) :=
  propLogic70 _ _ _ fact1298 Shared03.fact569 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1360 : ¬(SecondCountableTopology (sp82)) :=
  propLogic31 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1361 : ¬(BaireSpace (sp82)) :=
  propLogic29 _ _ _ fact1314 («conditional_rule.sum-baire» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1362 : T0Space (sp82) :=
  propLogic70 _ _ _ fact1308 Shared03.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.ChenDcpo)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1363 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic22 _ _ fact1339 («conditional_rule.open-extension-t-d» (X := (sp82)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1364 : Nonempty TopologyByExample.ChenDcpo := by
  have h2762 : Nonempty TopologyByExample.ChenDcpo := inferInstance
  exact h2762
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1365 : Nonempty (sp82) := by
  have h2763 : Nonempty TopologyByExample.ChenDcpo := condition1364
  let : Nonempty TopologyByExample.ChenDcpo := h2763
  have h2761 : Nonempty (sp82) := inferInstance
  exact h2761
private theorem fact1366 : ¬(T1Space (sp69)) :=
  have _h2764 : Nonempty (sp82) := condition1365
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp82)))
private theorem fact1367 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h2767 : Nonempty (sp82) := condition1365
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp82)))
private theorem fact1368 : ¬(T2Space (sp69)) :=
  have _h2770 : Nonempty (sp82) := condition1365
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp82)))
private theorem fact1369 : TopologyByExample.DSpace (sp69) :=
  propLogic25 _ _ fact1343 («conditional_rule.open-extension-d-space» (X := (sp82)))
private theorem fact1370 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic22 _ _ fact1344 («conditional_rule.open-extension-well-filtered» (X := (sp82)))
private theorem fact1371 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic22 _ _ fact1345 («conditional_rule.open-extension-sober» (X := (sp82)))
private theorem fact1372 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic22 _ _ fact1346 («conditional_rule.open-extension-alexandrov» (X := (sp82)))
private theorem fact1373 : TopologyByExample.ScottTopologySpace (sp69) :=
  propLogic25 _ _ fact1347 («conditional_rule.open-extension-scott» (X := (sp82)))
private theorem fact1374 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic22 _ _ fact1348 («conditional_rule.open-extension-b-space» (X := (sp82)))
private theorem fact1375 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic22 _ _ fact1349 («conditional_rule.open-extension-c-space» (X := (sp82)))
private theorem fact1376 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic25 _ _ fact1350 («conditional_rule.open-extension-core-compact» (X := (sp82)))
private theorem fact1377 : CompactSpace (sp69) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp82)))
private theorem fact1378 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic22 _ _ fact1352 («conditional_rule.open-extension-locally-compact» (X := (sp82)))
private theorem fact1379 : ¬(PrespectralSpace (sp69)) :=
  propLogic22 _ _ fact1353 («conditional_rule.open-extension-compact-open-basis» (X := (sp82)))
private theorem fact1380 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  propLogic22 _ _ fact1354 («conditional_rule.open-extension-coherent» (X := (sp82)))
private theorem fact1381 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic22 _ _ fact1355 («conditional_rule.open-extension-noetherian» (X := (sp82)))
private theorem fact1382 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h2799 : Nonempty (sp82) := condition1365
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp82)))
private theorem fact1383 : ¬(Finite (sp69)) :=
  propLogic22 _ _ fact1357 («conditional_rule.open-extension-finite» (X := (sp82)))
private theorem fact1384 : ¬(Countable (sp69)) :=
  propLogic22 _ _ fact1358 («conditional_rule.open-extension-countable» (X := (sp82)))
private theorem fact1385 : FirstCountableTopology (sp69) :=
  propLogic25 _ _ fact1359 («conditional_rule.open-extension-first-countable» (X := (sp82)))
private theorem fact1386 : ¬(SecondCountableTopology (sp69)) :=
  propLogic22 _ _ fact1360 («conditional_rule.open-extension-second-countable» (X := (sp82)))
private theorem fact1387 : ¬(BaireSpace (sp69)) :=
  propLogic22 _ _ fact1361 («conditional_rule.open-extension-baire» (X := (sp82)))
private theorem fact1388 : T0Space (sp69) :=
  propLogic25 _ _ fact1362 («conditional_rule.open-extension-t0» (X := (sp82)))
private theorem fact1389 : ¬(TopologyByExample.TDSpace (sp81)) :=
  propLogic22 _ _ fact1290 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1390 : ¬(T1Space (sp81)) :=
  have _h2816 : Nonempty TopologyByExample.ChenDcpo := condition1364
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1391 : ¬(TopologyByExample.KCSpace (sp81)) :=
  have _h2819 : Nonempty TopologyByExample.ChenDcpo := condition1364
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1392 : ¬(T2Space (sp81)) :=
  have _h2822 : Nonempty TopologyByExample.ChenDcpo := condition1364
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1393 : TopologyByExample.DSpace (sp81) :=
  propLogic25 _ _ fact1286 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1394 : ¬(TopologyByExample.WellFilteredSpace (sp81)) :=
  propLogic22 _ _ fact1303 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1395 : ¬(TopologyByExample.SoberSpace (sp81)) :=
  propLogic22 _ _ fact1287 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1396 : ¬(AlexandrovDiscrete (sp81)) :=
  propLogic21 _ _ fact1289 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1397 : TopologyByExample.ScottTopologySpace (sp81) :=
  propLogic141 _ _ _ fact1284 fact1286 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1398 : ¬(TopologyByExample.BSpace (sp81)) :=
  propLogic22 _ _ fact1305 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1399 : ¬(TopologyByExample.CSpace (sp81)) :=
  propLogic22 _ _ fact1304 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1400 : TopologyByExample.CoreCompactSpace (sp81) :=
  propLogic25 _ _ fact1302 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1401 : CompactSpace (sp81) :=
  propLogic25 _ _ fact1294 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1402 : ¬(LocallyCompactSpace (sp81)) :=
  propLogic22 _ _ fact1288 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1403 : ¬(PrespectralSpace (sp81)) :=
  propLogic22 _ _ fact1306 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1404 : ¬(TopologyByExample.CoherentSpace (sp81)) :=
  propLogic22 _ _ fact1307 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1405 : ¬(TopologicalSpace.NoetherianSpace (sp81)) :=
  propLogic22 _ _ fact1310 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1406 : ¬(ZeroDimensionalSpace (sp81)) :=
  have _h2851 : Nonempty TopologyByExample.ChenDcpo := condition1364
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1407 : ¬(Finite (sp81)) :=
  propLogic22 _ _ fact1313 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1408 : ¬(Countable (sp81)) :=
  propLogic22 _ _ fact1309 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1409 : FirstCountableTopology (sp81) :=
  propLogic25 _ _ fact1298 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1410 : SecondCountableTopology (sp81) :=
  propLogic25 _ _ fact1285 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1411 : BaireSpace (sp81) :=
  propLogic6 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1412 : T0Space (sp81) :=
  propLogic25 _ _ fact1308 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ChenDcpo)))
private theorem fact1413 : ¬(TopologyByExample.TDSpace (sp78)) :=
  propLogic29 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (ℕ)))
private theorem fact1414 : ¬(T1Space (sp78)) :=
  propLogic29 _ _ _ fact1390 («conditional_rule.sum-t1» (X := (sp81)) (Y := (ℕ)))
private theorem fact1415 : ¬(TopologyByExample.KCSpace (sp78)) :=
  propLogic29 _ _ _ fact1391 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (ℕ)))
private theorem fact1416 : ¬(T2Space (sp78)) :=
  propLogic29 _ _ _ fact1392 («conditional_rule.sum-t2» (X := (sp81)) (Y := (ℕ)))
private theorem fact1417 : TopologyByExample.DSpace (sp78) :=
  propLogic70 _ _ _ fact1393 Shared00.fact524 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (ℕ)))
private theorem fact1418 : ¬(TopologyByExample.WellFilteredSpace (sp78)) :=
  propLogic29 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (ℕ)))
private theorem fact1419 : ¬(TopologyByExample.SoberSpace (sp78)) :=
  propLogic29 _ _ _ fact1395 («conditional_rule.sum-sober» (X := (sp81)) (Y := (ℕ)))
private theorem fact1420 : ¬(AlexandrovDiscrete (sp78)) :=
  propLogic29 _ _ _ fact1396 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (ℕ)))
private theorem fact1421 : TopologyByExample.ScottTopologySpace (sp78) :=
  propLogic70 _ _ _ fact1397 Shared00.fact529 («conditional_rule.sum-scott» (X := (sp81)) (Y := (ℕ)))
private theorem fact1422 : ¬(TopologyByExample.BSpace (sp78)) :=
  propLogic29 _ _ _ fact1398 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (ℕ)))
private theorem fact1423 : ¬(TopologyByExample.CSpace (sp78)) :=
  propLogic29 _ _ _ fact1399 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (ℕ)))
private theorem fact1424 : TopologyByExample.CoreCompactSpace (sp78) :=
  propLogic70 _ _ _ fact1400 Shared02.fact1805 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (ℕ)))
private theorem fact1425 : ¬(CompactSpace (sp78)) :=
  propLogic31 _ _ _ Shared00.fact515 («conditional_rule.sum-compact» (X := (sp81)) (Y := (ℕ)))
private theorem fact1426 : ¬(LocallyCompactSpace (sp78)) :=
  propLogic29 _ _ _ fact1402 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (ℕ)))
private theorem fact1427 : ¬(PrespectralSpace (sp78)) :=
  propLogic29 _ _ _ fact1403 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (ℕ)))
private theorem fact1428 : ¬(TopologyByExample.CoherentSpace (sp78)) :=
  propLogic29 _ _ _ fact1404 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (ℕ)))
private theorem fact1429 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  propLogic29 _ _ _ fact1405 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (ℕ)))
private theorem fact1430 : ¬(ZeroDimensionalSpace (sp78)) :=
  propLogic29 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (ℕ)))
private theorem fact1431 : ¬(Finite (sp78)) :=
  propLogic29 _ _ _ fact1407 («conditional_rule.sum-finite» (X := (sp81)) (Y := (ℕ)))
private theorem fact1432 : ¬(Countable (sp78)) :=
  propLogic29 _ _ _ fact1408 («conditional_rule.sum-countable» (X := (sp81)) (Y := (ℕ)))
private theorem fact1433 : FirstCountableTopology (sp78) :=
  propLogic70 _ _ _ fact1409 Shared00.fact526 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (ℕ)))
private theorem fact1434 : SecondCountableTopology (sp78) :=
  propLogic70 _ _ _ fact1410 Shared00.fact525 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (ℕ)))
private theorem fact1435 : BaireSpace (sp78) :=
  propLogic70 _ _ _ fact1411 Shared00.fact508 («conditional_rule.sum-baire» (X := (sp81)) (Y := (ℕ)))
private theorem fact1436 : T0Space (sp78) :=
  propLogic70 _ _ _ fact1412 Shared02.fact1816 («conditional_rule.sum-t0» (X := (sp81)) (Y := (ℕ)))
private theorem fact1437 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic29 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1438 : ¬(T1Space (sp64)) :=
  propLogic29 _ _ _ fact1390 («conditional_rule.sum-t1» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic29 _ _ _ fact1391 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1440 : ¬(T2Space (sp64)) :=
  propLogic29 _ _ _ fact1392 («conditional_rule.sum-t2» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1441 : TopologyByExample.DSpace (sp64) :=
  propLogic70 _ _ _ fact1393 Shared03.fact568 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1442 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic29 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1443 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic29 _ _ _ fact1395 («conditional_rule.sum-sober» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic29 _ _ _ fact1396 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1445 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic70 _ _ _ fact1397 Shared03.fact572 («conditional_rule.sum-scott» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic29 _ _ _ fact1398 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic29 _ _ _ fact1399 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1448 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic70 _ _ _ fact1400 Shared03.fact565 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1449 : ¬(CompactSpace (sp64)) :=
  propLogic31 _ _ _ Shared03.fact559 («conditional_rule.sum-compact» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1450 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic29 _ _ _ fact1402 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1451 : ¬(PrespectralSpace (sp64)) :=
  propLogic29 _ _ _ fact1403 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic29 _ _ _ fact1404 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic29 _ _ _ fact1405 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic29 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1455 : ¬(Finite (sp64)) :=
  propLogic29 _ _ _ fact1407 («conditional_rule.sum-finite» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1456 : ¬(Countable (sp64)) :=
  propLogic29 _ _ _ fact1408 («conditional_rule.sum-countable» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1457 : FirstCountableTopology (sp64) :=
  propLogic70 _ _ _ fact1409 Shared03.fact569 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1458 : ¬(SecondCountableTopology (sp64)) :=
  propLogic31 _ _ _ Shared03.fact573 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1459 : BaireSpace (sp64) :=
  propLogic70 _ _ _ fact1411 Shared03.fact552 («conditional_rule.sum-baire» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1460 : T0Space (sp64) :=
  propLogic70 _ _ _ fact1412 Shared03.fact576 («conditional_rule.sum-t0» (X := (sp81)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic22 _ _ fact1437 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1462 : Nonempty (WithDiscreteTopology ℝ) := by
  have h2966 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2966
  have h2967 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2966
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2967
  have h2965 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2966
    let h_infinite := h2967
    exact (inferInstance))
  exact h2965
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1463 : Nonempty (sp64) := by
  have h2968 : Nonempty (WithDiscreteTopology ℝ) := condition1462
  let : Nonempty (WithDiscreteTopology ℝ) := h2968
  have h2964 : Nonempty (sp64) := inferInstance
  exact h2964
private theorem fact1464 : ¬(T1Space (sp43)) :=
  have _h2969 : Nonempty (sp64) := condition1463
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact1465 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2972 : Nonempty (sp64) := condition1463
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact1466 : ¬(T2Space (sp43)) :=
  have _h2975 : Nonempty (sp64) := condition1463
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact1467 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ fact1441 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact1468 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic22 _ _ fact1442 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact1469 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic22 _ _ fact1443 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact1470 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic22 _ _ fact1444 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact1471 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic25 _ _ fact1445 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact1472 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic22 _ _ fact1446 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact1473 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic22 _ _ fact1447 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact1474 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic25 _ _ fact1448 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact1475 : CompactSpace (sp43) :=
  propLogic6 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact1476 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic22 _ _ fact1450 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact1477 : ¬(PrespectralSpace (sp43)) :=
  propLogic22 _ _ fact1451 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact1478 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic22 _ _ fact1452 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact1479 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic22 _ _ fact1453 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact1480 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3004 : Nonempty (sp64) := condition1463
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1481 : ¬(Finite (sp43)) :=
  propLogic22 _ _ fact1455 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact1482 : ¬(Countable (sp43)) :=
  propLogic22 _ _ fact1456 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact1483 : FirstCountableTopology (sp43) :=
  propLogic25 _ _ fact1457 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact1484 : ¬(SecondCountableTopology (sp43)) :=
  propLogic22 _ _ fact1458 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact1485 : BaireSpace (sp43) :=
  propLogic25 _ _ fact1459 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact1486 : T0Space (sp43) :=
  propLogic25 _ _ fact1460 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact1487 : T1Space (sp34) :=
  propLogic25 _ _ fact1165 («conditional_rule.alexandroff-duplicate-t1» (X := (sp65)))
private theorem fact1488 : TopologyByExample.TDSpace (sp34) :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp34)))
private theorem fact1489 : TopologyByExample.KCSpace (sp34) :=
  propLogic25 _ _ fact1166 («conditional_rule.alexandroff-duplicate-kc-space» (X := (sp65)))
private theorem fact1490 : ¬(T2Space (sp34)) :=
  propLogic22 _ _ fact1167 («conditional_rule.alexandroff-duplicate-t2» (X := (sp65)))
private theorem fact1491 : TopologyByExample.DSpace (sp34) :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp34)))
private theorem fact1492 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic25 _ _ fact1169 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (sp65)))
private theorem fact1493 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic21 _ _ fact1170 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (sp65)))
private theorem fact1494 : ¬(FirstCountableTopology (sp34)) :=
  propLogic142 _ _ _ fact1184 («conditional_rule.alexandroff-duplicate-first-countable» (X := (sp65)))
private theorem fact1495 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic2 _ _ fact1494 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (sp34)))
private theorem fact1496 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic23 _ _ _ fact1488 fact1495 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp34)))
private theorem fact1497 : ¬(PrespectralSpace (sp34)) :=
  propLogic22 _ _ fact1178 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (sp65)))
private theorem fact1498 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic2 _ _ fact1497 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp34)))
private theorem fact1499 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic22 _ _ fact1177 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (sp65)))
private theorem fact1500 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic2 _ _ fact1499 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp34)))
private theorem fact1501 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic22 _ _ fact1175 («conditional_rule.alexandroff-duplicate-core-compact» (X := (sp65)))
private theorem fact1502 : CompactSpace (sp34) :=
  propLogic25 _ _ fact1176 («conditional_rule.alexandroff-duplicate-compact» (X := (sp65)))
private theorem fact1503 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp34)))
private theorem fact1504 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic9 _ _ fact1497 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (sp34)))
private theorem fact1505 : ¬(CompletelyRegularSpace (sp65)) :=
  propLogic68 _ _ _ Shared01.fact1919 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) (Y := (Circle)))
private theorem fact1506 : ¬(CompletelyRegularSpace (sp34)) :=
  propLogic22 _ _ fact1505 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (sp65)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic9 _ _ fact1506 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (sp34)))
private theorem fact1508 : ¬(Finite (sp34)) :=
  propLogic22 _ _ fact1182 («conditional_rule.alexandroff-duplicate-finite» (X := (sp65)))
private theorem fact1509 : ¬(Countable (sp34)) :=
  propLogic22 _ _ fact1183 («conditional_rule.alexandroff-duplicate-countable» (X := (sp65)))
private theorem fact1510 : ¬(SecondCountableTopology (sp34)) :=
  propLogic9 _ _ fact1494 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp34)))
private theorem fact1511 : BaireSpace (sp34) :=
  propLogic6 _ («conditional_rule.alexandroff-duplicate-baire» (X := (sp65)))
private theorem fact1512 : T0Space (sp34) :=
  propLogic25 _ _ fact1187 («conditional_rule.alexandroff-duplicate-t0» (X := (sp65)))
private theorem fact1513 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic31 _ _ _ fact1290 («conditional_rule.sum-t-d» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1514 : ¬(T1Space (sp23)) :=
  propLogic31 _ _ _ fact1297 («conditional_rule.sum-t1» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1515 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic31 _ _ _ fact1301 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1516 : ¬(T2Space (sp23)) :=
  propLogic31 _ _ _ fact1299 («conditional_rule.sum-t2» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1517 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic29 _ _ _ Shared01.fact780 («conditional_rule.sum-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1518 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic31 _ _ _ fact1303 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1519 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic31 _ _ _ fact1287 («conditional_rule.sum-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1520 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic31 _ _ _ fact1289 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1521 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic70 _ _ _ Shared01.fact793 fact1284 («conditional_rule.sum-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1522 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic31 _ _ _ fact1305 («conditional_rule.sum-b-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1523 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic31 _ _ _ fact1304 («conditional_rule.sum-c-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1524 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic70 _ _ _ Shared01.fact777 fact1302 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1525 : ¬(CompactSpace (sp23)) :=
  propLogic29 _ _ _ Shared00.fact1751 («conditional_rule.sum-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1526 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic31 _ _ _ fact1288 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1527 : ¬(PrespectralSpace (sp23)) :=
  propLogic31 _ _ _ fact1306 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1528 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic31 _ _ _ fact1307 («conditional_rule.sum-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1529 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic31 _ _ _ fact1310 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1530 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic31 _ _ _ fact1312 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1531 : ¬(Finite (sp23)) :=
  propLogic31 _ _ _ fact1313 («conditional_rule.sum-finite» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1532 : ¬(Countable (sp23)) :=
  propLogic31 _ _ _ fact1309 («conditional_rule.sum-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1533 : ¬(FirstCountableTopology (sp23)) :=
  propLogic29 _ _ _ Shared01.fact784 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1534 : ¬(SecondCountableTopology (sp23)) :=
  propLogic29 _ _ _ Shared01.fact797 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1535 : ¬(BaireSpace (sp23)) :=
  propLogic31 _ _ _ fact1314 («conditional_rule.sum-baire» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1536 : T0Space (sp23) :=
  propLogic70 _ _ _ Shared01.fact802 fact1308 («conditional_rule.sum-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1537 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic31 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1538 : ¬(T1Space (sp0)) :=
  propLogic31 _ _ _ fact1390 («conditional_rule.sum-t1» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1539 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic31 _ _ _ fact1391 («conditional_rule.sum-kc-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1540 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ fact1392 («conditional_rule.sum-t2» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1541 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic29 _ _ _ Shared02.fact1912 («conditional_rule.sum-d-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1542 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic31 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1543 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic31 _ _ _ fact1395 («conditional_rule.sum-sober» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1544 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ _ fact1396 («conditional_rule.sum-alexandrov» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1545 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic70 _ _ _ Shared02.fact1920 fact1397 («conditional_rule.sum-scott» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1546 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic31 _ _ _ fact1398 («conditional_rule.sum-b-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1547 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic31 _ _ _ fact1399 («conditional_rule.sum-c-space» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1548 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic70 _ _ _ Shared02.fact1911 fact1400 («conditional_rule.sum-core-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1549 : ¬(CompactSpace (sp0)) :=
  propLogic29 _ _ _ Shared02.fact1903 («conditional_rule.sum-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1550 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic31 _ _ _ fact1402 («conditional_rule.sum-locally-compact» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1551 : ¬(PrespectralSpace (sp0)) :=
  propLogic31 _ _ _ fact1403 («conditional_rule.sum-compact-open-basis» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1552 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ _ fact1404 («conditional_rule.sum-coherent» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1553 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ _ fact1405 («conditional_rule.sum-noetherian» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1554 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1555 : ¬(Finite (sp0)) :=
  propLogic31 _ _ _ fact1407 («conditional_rule.sum-finite» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1556 : ¬(Countable (sp0)) :=
  propLogic31 _ _ _ fact1408 («conditional_rule.sum-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1557 : ¬(FirstCountableTopology (sp0)) :=
  propLogic29 _ _ _ Shared02.fact1915 («conditional_rule.sum-first-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1558 : ¬(SecondCountableTopology (sp0)) :=
  propLogic29 _ _ _ Shared02.fact1921 («conditional_rule.sum-second-countable» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1559 : BaireSpace (sp0) :=
  propLogic70 _ _ _ Shared02.fact1902 fact1411 («conditional_rule.sum-baire» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1560 : T0Space (sp0) :=
  propLogic70 _ _ _ Shared02.fact1926 fact1412 («conditional_rule.sum-t0» (X := (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1561 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1562 : ¬(T1Space (sp60)) :=
  propLogic31 _ _ _ Shared02.fact1387 («conditional_rule.sum-t1» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1563 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic31 _ _ _ Shared01.fact1331 («conditional_rule.sum-kc-space» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1564 : ¬(T2Space (sp60)) :=
  propLogic31 _ _ _ Shared01.fact1338 («conditional_rule.sum-t2» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1565 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact895 («conditional_rule.sum-d-space» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1566 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact933 («conditional_rule.sum-well-filtered» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1567 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact923 («conditional_rule.sum-sober» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1568 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic31 _ _ _ Shared03.fact1726 («conditional_rule.sum-alexandrov» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1569 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic70 _ _ _ fact1347 Shared03.fact907 («conditional_rule.sum-scott» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1570 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact1729 («conditional_rule.sum-b-space» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1571 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic29 _ _ _ fact1349 («conditional_rule.sum-c-space» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1572 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic70 _ _ _ fact1350 Shared03.fact1738 («conditional_rule.sum-core-compact» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1573 : ¬(CompactSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact1733 («conditional_rule.sum-compact» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1574 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic29 _ _ _ fact1352 («conditional_rule.sum-locally-compact» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1575 : ¬(PrespectralSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact1728 («conditional_rule.sum-compact-open-basis» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1576 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic29 _ _ _ fact1354 («conditional_rule.sum-coherent» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1577 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic31 _ _ _ Shared01.fact1333 («conditional_rule.sum-noetherian» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1578 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic31 _ _ _ Shared01.fact1339 («conditional_rule.sum-zero-dimensional» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1579 : ¬(Finite (sp60)) :=
  propLogic31 _ _ _ Shared01.fact1327 («conditional_rule.sum-finite» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1580 : ¬(Countable (sp60)) :=
  propLogic31 _ _ _ Shared03.fact1725 («conditional_rule.sum-countable» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1581 : FirstCountableTopology (sp60) :=
  propLogic70 _ _ _ fact1359 Shared03.fact899 («conditional_rule.sum-first-countable» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1582 : ¬(SecondCountableTopology (sp60)) :=
  propLogic29 _ _ _ fact1360 («conditional_rule.sum-second-countable» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1583 : ¬(BaireSpace (sp60)) :=
  propLogic31 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1584 : T0Space (sp60) :=
  propLogic70 _ _ _ fact1362 Shared03.fact926 («conditional_rule.sum-t0» (X := (sp82)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1585 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic29 _ _ _ fact1437 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1586 : ¬(T1Space (sp29)) :=
  propLogic31 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1587 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic31 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1588 : ¬(T2Space (sp29)) :=
  propLogic31 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1589 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic31 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1590 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic31 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1591 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic31 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1592 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic29 _ _ _ fact1444 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1593 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic70 _ _ _ fact1445 Shared03.fact715 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1594 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic29 _ _ _ fact1446 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1595 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic29 _ _ _ fact1447 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1596 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic70 _ _ _ fact1448 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1597 : ¬(CompactSpace (sp29)) :=
  propLogic29 _ _ _ fact1449 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1598 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic29 _ _ _ fact1450 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1599 : ¬(PrespectralSpace (sp29)) :=
  propLogic29 _ _ _ fact1451 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic29 _ _ _ fact1452 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1601 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic29 _ _ _ fact1453 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic31 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1603 : ¬(Finite (sp29)) :=
  propLogic31 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1604 : ¬(Countable (sp29)) :=
  propLogic29 _ _ _ fact1456 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1605 : FirstCountableTopology (sp29) :=
  propLogic70 _ _ _ fact1457 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1606 : ¬(SecondCountableTopology (sp29)) :=
  propLogic29 _ _ _ fact1458 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1607 : BaireSpace (sp29) :=
  propLogic70 _ _ _ fact1459 Shared03.fact697 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1608 : T0Space (sp29) :=
  propLogic70 _ _ _ fact1460 Shared03.fact717 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1609 : ¬(TopologyByExample.TDSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1741 («conditional_rule.sum-t-d» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1610 : ¬(T1Space (sp77)) :=
  propLogic31 _ _ _ Shared02.fact1387 («conditional_rule.sum-t1» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1611 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1331 («conditional_rule.sum-kc-space» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1612 : ¬(T2Space (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1338 («conditional_rule.sum-t2» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1613 : ¬(TopologyByExample.DSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact895 («conditional_rule.sum-d-space» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1614 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact933 («conditional_rule.sum-well-filtered» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1615 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact923 («conditional_rule.sum-sober» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1616 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1726 («conditional_rule.sum-alexandrov» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1617 : TopologyByExample.ScottTopologySpace (sp77) :=
  propLogic70 _ _ _ fact1323 Shared03.fact907 («conditional_rule.sum-scott» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1618 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1729 («conditional_rule.sum-b-space» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1619 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic29 _ _ _ fact1325 («conditional_rule.sum-c-space» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1620 : TopologyByExample.CoreCompactSpace (sp77) :=
  propLogic70 _ _ _ fact1326 Shared03.fact1738 («conditional_rule.sum-core-compact» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1621 : ¬(CompactSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1733 («conditional_rule.sum-compact» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1622 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic29 _ _ _ fact1328 («conditional_rule.sum-locally-compact» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1623 : ¬(PrespectralSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1728 («conditional_rule.sum-compact-open-basis» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1624 : ¬(TopologyByExample.CoherentSpace (sp77)) :=
  propLogic29 _ _ _ fact1330 («conditional_rule.sum-coherent» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1625 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1333 («conditional_rule.sum-noetherian» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1626 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1339 («conditional_rule.sum-zero-dimensional» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1627 : ¬(Finite (sp77)) :=
  propLogic31 _ _ _ Shared01.fact1327 («conditional_rule.sum-finite» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1628 : ¬(Countable (sp77)) :=
  propLogic31 _ _ _ Shared03.fact1725 («conditional_rule.sum-countable» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1629 : FirstCountableTopology (sp77) :=
  propLogic70 _ _ _ fact1335 Shared03.fact899 («conditional_rule.sum-first-countable» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1630 : SecondCountableTopology (sp77) :=
  propLogic70 _ _ _ fact1336 Shared03.fact898 («conditional_rule.sum-second-countable» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1631 : ¬(BaireSpace (sp77)) :=
  propLogic31 _ _ _ Shared03.fact922 («conditional_rule.sum-baire» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1632 : T0Space (sp77) :=
  propLogic70 _ _ _ fact1338 Shared03.fact926 («conditional_rule.sum-t0» (X := (sp85)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact1633 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic29 _ _ _ fact1413 («conditional_rule.sum-t-d» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1634 : ¬(T1Space (sp53)) :=
  propLogic31 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1635 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1636 : ¬(T2Space (sp53)) :=
  propLogic31 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1637 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1638 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1639 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1640 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic29 _ _ _ fact1420 («conditional_rule.sum-alexandrov» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1641 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic70 _ _ _ fact1421 Shared03.fact715 («conditional_rule.sum-scott» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1642 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic29 _ _ _ fact1422 («conditional_rule.sum-b-space» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1643 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic29 _ _ _ fact1423 («conditional_rule.sum-c-space» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1644 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic70 _ _ _ fact1424 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1645 : ¬(CompactSpace (sp53)) :=
  propLogic29 _ _ _ fact1425 («conditional_rule.sum-compact» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1646 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic29 _ _ _ fact1426 («conditional_rule.sum-locally-compact» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1647 : ¬(PrespectralSpace (sp53)) :=
  propLogic29 _ _ _ fact1427 («conditional_rule.sum-compact-open-basis» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1648 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic29 _ _ _ fact1428 («conditional_rule.sum-coherent» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1649 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic29 _ _ _ fact1429 («conditional_rule.sum-noetherian» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1650 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic31 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1651 : ¬(Finite (sp53)) :=
  propLogic31 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1652 : ¬(Countable (sp53)) :=
  propLogic29 _ _ _ fact1432 («conditional_rule.sum-countable» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1653 : FirstCountableTopology (sp53) :=
  propLogic70 _ _ _ fact1433 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1654 : SecondCountableTopology (sp53) :=
  propLogic70 _ _ _ fact1434 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1655 : BaireSpace (sp53) :=
  propLogic70 _ _ _ fact1435 Shared03.fact697 («conditional_rule.sum-baire» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1656 : T0Space (sp53) :=
  propLogic70 _ _ _ fact1436 Shared03.fact717 («conditional_rule.sum-t0» (X := (sp78)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1657 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic69 _ _ _ fact1290 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1658 : ¬(T1Space (sp6)) :=
  propLogic69 _ _ _ fact1297 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1659 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic69 _ _ _ fact1301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1660 : ¬(T2Space (sp6)) :=
  propLogic69 _ _ _ fact1299 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1661 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic68 _ _ _ Shared01.fact781 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1662 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic69 _ _ _ fact1303 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1663 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic69 _ _ _ fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1664 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic69 _ _ _ fact1289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1665 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic71 _ _ _ Shared01.fact794 fact1284 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1666 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic69 _ _ _ fact1305 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1667 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic69 _ _ _ fact1304 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1668 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic71 _ _ _ Shared01.fact778 fact1302 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1669 : CompactSpace (sp6) :=
  propLogic71 _ _ _ Shared01.fact768 fact1294 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1670 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic69 _ _ _ fact1288 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1671 : ¬(PrespectralSpace (sp6)) :=
  propLogic69 _ _ _ fact1306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1672 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic69 _ _ _ fact1307 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1673 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic69 _ _ _ fact1310 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1674 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic69 _ _ _ fact1312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1675 : ¬(Finite (sp6)) :=
  propLogic69 _ _ _ fact1313 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1676 : ¬(Countable (sp6)) :=
  propLogic69 _ _ _ fact1309 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1677 : ¬(FirstCountableTopology (sp6)) :=
  propLogic68 _ _ _ Shared01.fact785 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1678 : ¬(SecondCountableTopology (sp6)) :=
  propLogic68 _ _ _ Shared01.fact798 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1679 : ¬(BaireSpace (sp6)) :=
  propLogic69 _ _ _ fact1314 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1680 : T0Space (sp6) :=
  propLogic71 _ _ _ Shared01.fact803 fact1308 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) (Y := (TopologyByExample.ChenDcpo)))
private theorem fact1681 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1682 : ¬(T1Space (sp1)) :=
  propLogic31 _ _ _ fact1390 («conditional_rule.sum-t1» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1683 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic31 _ _ _ fact1391 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1684 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ fact1392 («conditional_rule.sum-t2» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1685 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1605 («conditional_rule.sum-d-space» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1686 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1687 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ _ fact1395 («conditional_rule.sum-sober» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1688 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic31 _ _ _ fact1396 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1689 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact1611 fact1397 («conditional_rule.sum-scott» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1690 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ _ fact1398 («conditional_rule.sum-b-space» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1691 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic31 _ _ _ fact1399 («conditional_rule.sum-c-space» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1692 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact1604 fact1400 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1693 : CompactSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact1599 fact1401 («conditional_rule.sum-compact» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1694 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic31 _ _ _ fact1402 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1695 : ¬(PrespectralSpace (sp1)) :=
  propLogic31 _ _ _ fact1403 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1696 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ _ fact1404 («conditional_rule.sum-coherent» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1697 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ _ fact1405 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1698 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic31 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1699 : ¬(Finite (sp1)) :=
  propLogic31 _ _ _ fact1407 («conditional_rule.sum-finite» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1700 : ¬(Countable (sp1)) :=
  propLogic31 _ _ _ fact1408 («conditional_rule.sum-countable» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1701 : ¬(FirstCountableTopology (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1608 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1702 : ¬(SecondCountableTopology (sp1)) :=
  propLogic29 _ _ _ Shared03.fact1614 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1703 : BaireSpace (sp1) :=
  propLogic70 _ _ _ Shared03.fact1595 fact1411 («conditional_rule.sum-baire» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1704 : T0Space (sp1) :=
  propLogic70 _ _ _ Shared03.fact1617 fact1412 («conditional_rule.sum-t0» (X := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) (Y := (sp81)))
private theorem fact1705 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic68 _ _ _ fact1363 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1706 : ¬(T1Space (sp42)) :=
  propLogic69 _ _ _ Shared03.fact745 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1707 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic69 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1708 : ¬(T2Space (sp42)) :=
  propLogic69 _ _ _ Shared03.fact746 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1709 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic69 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1710 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic69 _ _ _ Shared03.fact748 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1711 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic69 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1712 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic68 _ _ _ fact1372 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1713 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic71 _ _ _ fact1373 Shared03.fact740 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1714 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic68 _ _ _ fact1374 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1715 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic68 _ _ _ fact1375 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1716 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic71 _ _ _ fact1376 Shared03.fact733 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1717 : CompactSpace (sp42) :=
  propLogic71 _ _ _ fact1377 Shared03.fact730 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1718 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic68 _ _ _ fact1378 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1719 : ¬(PrespectralSpace (sp42)) :=
  propLogic68 _ _ _ fact1379 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1720 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic68 _ _ _ fact1380 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1721 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic68 _ _ _ fact1381 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1722 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic69 _ _ _ Shared03.fact749 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1723 : ¬(Finite (sp42)) :=
  propLogic69 _ _ _ Shared03.fact736 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1724 : ¬(Countable (sp42)) :=
  propLogic68 _ _ _ fact1384 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1725 : FirstCountableTopology (sp42) :=
  propLogic71 _ _ _ fact1385 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1726 : ¬(SecondCountableTopology (sp42)) :=
  propLogic68 _ _ _ fact1386 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1727 : ¬(BaireSpace (sp42)) :=
  propLogic69 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1728 : T0Space (sp42) :=
  propLogic71 _ _ _ fact1388 Shared03.fact743 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1729 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic68 _ _ _ fact1461 («conditional_rule.sum-t-d» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1730 : ¬(T1Space (sp11)) :=
  propLogic69 _ _ _ Shared03.fact721 («conditional_rule.sum-t1» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1731 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact714 («conditional_rule.sum-kc-space» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1732 : ¬(T2Space (sp11)) :=
  propLogic69 _ _ _ Shared03.fact722 («conditional_rule.sum-t2» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1733 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1734 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact718 («conditional_rule.sum-well-filtered» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1735 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact719 («conditional_rule.sum-sober» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1736 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic68 _ _ _ fact1470 («conditional_rule.sum-alexandrov» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1737 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic71 _ _ _ fact1471 Shared03.fact715 («conditional_rule.sum-scott» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1738 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic68 _ _ _ fact1472 («conditional_rule.sum-b-space» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1739 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic68 _ _ _ fact1473 («conditional_rule.sum-c-space» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1740 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic71 _ _ _ fact1474 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1741 : CompactSpace (sp11) :=
  propLogic71 _ _ _ fact1475 Shared03.fact701 («conditional_rule.sum-compact» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1742 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic68 _ _ _ fact1476 («conditional_rule.sum-locally-compact» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1743 : ¬(PrespectralSpace (sp11)) :=
  propLogic68 _ _ _ fact1477 («conditional_rule.sum-compact-open-basis» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1744 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic68 _ _ _ fact1478 («conditional_rule.sum-coherent» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1745 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic68 _ _ _ fact1479 («conditional_rule.sum-noetherian» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1746 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic69 _ _ _ Shared03.fact723 («conditional_rule.sum-zero-dimensional» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1747 : ¬(Finite (sp11)) :=
  propLogic69 _ _ _ Shared03.fact712 («conditional_rule.sum-finite» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1748 : ¬(Countable (sp11)) :=
  propLogic68 _ _ _ fact1482 («conditional_rule.sum-countable» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1749 : FirstCountableTopology (sp11) :=
  propLogic71 _ _ _ fact1483 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1750 : ¬(SecondCountableTopology (sp11)) :=
  propLogic68 _ _ _ fact1484 («conditional_rule.sum-second-countable» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1751 : BaireSpace (sp11) :=
  propLogic71 _ _ _ fact1485 Shared03.fact697 («conditional_rule.sum-baire» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1752 : T0Space (sp11) :=
  propLogic71 _ _ _ fact1486 Shared03.fact717 («conditional_rule.sum-t0» (X := (sp43)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1753 : ¬(TopologyByExample.TDSpace (sp80)) :=
  propLogic29 _ _ _ fact1290 («conditional_rule.sum-t-d» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1754 : ¬(T1Space (sp80)) :=
  propLogic29 _ _ _ fact1297 («conditional_rule.sum-t1» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1755 : ¬(TopologyByExample.KCSpace (sp80)) :=
  propLogic29 _ _ _ fact1301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1756 : ¬(T2Space (sp80)) :=
  propLogic29 _ _ _ fact1299 («conditional_rule.sum-t2» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1757 : ¬(TopologyByExample.DSpace (sp80)) :=
  propLogic31 _ _ _ Shared03.fact735 («conditional_rule.sum-d-space» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1758 : ¬(TopologyByExample.WellFilteredSpace (sp80)) :=
  propLogic29 _ _ _ fact1303 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1759 : ¬(TopologyByExample.SoberSpace (sp80)) :=
  propLogic29 _ _ _ fact1287 («conditional_rule.sum-sober» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1760 : ¬(AlexandrovDiscrete (sp80)) :=
  propLogic29 _ _ _ fact1289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1761 : TopologyByExample.ScottTopologySpace (sp80) :=
  propLogic70 _ _ _ fact1284 Shared03.fact740 («conditional_rule.sum-scott» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1762 : ¬(TopologyByExample.BSpace (sp80)) :=
  propLogic29 _ _ _ fact1305 («conditional_rule.sum-b-space» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1763 : ¬(TopologyByExample.CSpace (sp80)) :=
  propLogic29 _ _ _ fact1304 («conditional_rule.sum-c-space» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1764 : TopologyByExample.CoreCompactSpace (sp80) :=
  propLogic70 _ _ _ fact1302 Shared03.fact733 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1765 : CompactSpace (sp80) :=
  propLogic70 _ _ _ fact1294 Shared03.fact730 («conditional_rule.sum-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1766 : ¬(LocallyCompactSpace (sp80)) :=
  propLogic29 _ _ _ fact1288 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1767 : ¬(PrespectralSpace (sp80)) :=
  propLogic29 _ _ _ fact1306 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1768 : ¬(TopologyByExample.CoherentSpace (sp80)) :=
  propLogic29 _ _ _ fact1307 («conditional_rule.sum-coherent» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1769 : ¬(TopologicalSpace.NoetherianSpace (sp80)) :=
  propLogic29 _ _ _ fact1310 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1770 : ¬(ZeroDimensionalSpace (sp80)) :=
  propLogic29 _ _ _ fact1312 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1771 : ¬(Finite (sp80)) :=
  propLogic29 _ _ _ fact1313 («conditional_rule.sum-finite» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1772 : ¬(Countable (sp80)) :=
  propLogic29 _ _ _ fact1309 («conditional_rule.sum-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1773 : FirstCountableTopology (sp80) :=
  propLogic70 _ _ _ fact1298 Shared03.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1774 : SecondCountableTopology (sp80) :=
  propLogic70 _ _ _ fact1285 Shared03.fact741 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1775 : ¬(BaireSpace (sp80)) :=
  propLogic29 _ _ _ fact1314 («conditional_rule.sum-baire» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1776 : T0Space (sp80) :=
  propLogic70 _ _ _ fact1308 Shared03.fact743 («conditional_rule.sum-t0» (X := (TopologyByExample.ChenDcpo)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1777 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic29 _ _ _ fact1389 («conditional_rule.sum-t-d» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1778 : ¬(T1Space (sp55)) :=
  propLogic29 _ _ _ fact1390 («conditional_rule.sum-t1» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1779 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic29 _ _ _ fact1391 («conditional_rule.sum-kc-space» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1780 : ¬(T2Space (sp55)) :=
  propLogic29 _ _ _ fact1392 («conditional_rule.sum-t2» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1781 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic31 _ _ _ Shared03.fact711 («conditional_rule.sum-d-space» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1782 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic29 _ _ _ fact1394 («conditional_rule.sum-well-filtered» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1783 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic29 _ _ _ fact1395 («conditional_rule.sum-sober» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1784 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic29 _ _ _ fact1396 («conditional_rule.sum-alexandrov» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1785 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic70 _ _ _ fact1397 Shared03.fact715 («conditional_rule.sum-scott» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1786 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic29 _ _ _ fact1398 («conditional_rule.sum-b-space» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1787 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic29 _ _ _ fact1399 («conditional_rule.sum-c-space» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1788 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic70 _ _ _ fact1400 Shared03.fact709 («conditional_rule.sum-core-compact» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1789 : CompactSpace (sp55) :=
  propLogic70 _ _ _ fact1401 Shared03.fact701 («conditional_rule.sum-compact» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1790 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic29 _ _ _ fact1402 («conditional_rule.sum-locally-compact» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1791 : ¬(PrespectralSpace (sp55)) :=
  propLogic29 _ _ _ fact1403 («conditional_rule.sum-compact-open-basis» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1792 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic29 _ _ _ fact1404 («conditional_rule.sum-coherent» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1793 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic29 _ _ _ fact1405 («conditional_rule.sum-noetherian» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1794 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic29 _ _ _ fact1406 («conditional_rule.sum-zero-dimensional» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1795 : ¬(Finite (sp55)) :=
  propLogic29 _ _ _ fact1407 («conditional_rule.sum-finite» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1796 : ¬(Countable (sp55)) :=
  propLogic29 _ _ _ fact1408 («conditional_rule.sum-countable» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1797 : FirstCountableTopology (sp55) :=
  propLogic70 _ _ _ fact1409 Shared03.fact713 («conditional_rule.sum-first-countable» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1798 : SecondCountableTopology (sp55) :=
  propLogic70 _ _ _ fact1410 Shared03.fact716 («conditional_rule.sum-second-countable» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1799 : BaireSpace (sp55) :=
  propLogic70 _ _ _ fact1411 Shared03.fact697 («conditional_rule.sum-baire» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1800 : T0Space (sp55) :=
  propLogic70 _ _ _ fact1412 Shared03.fact717 («conditional_rule.sum-t0» (X := (sp81)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1801 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic31 _ _ _ Shared03.fact1660 («conditional_rule.sum-t-d» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1802 : ¬(T1Space (sp57)) :=
  propLogic31 _ _ _ Shared01.fact728 («conditional_rule.sum-t1» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1803 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic31 _ _ _ Shared01.fact724 («conditional_rule.sum-kc-space» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1804 : ¬(T2Space (sp57)) :=
  propLogic31 _ _ _ Shared01.fact729 («conditional_rule.sum-t2» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1805 : TopologyByExample.DSpace (sp57) :=
  propLogic70 _ _ _ fact1343 Shared03.fact1639 («conditional_rule.sum-d-space» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1806 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic29 _ _ _ fact1344 («conditional_rule.sum-well-filtered» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1807 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic29 _ _ _ fact1345 («conditional_rule.sum-sober» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1808 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ _ Shared03.fact1634 («conditional_rule.sum-alexandrov» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1809 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic70 _ _ _ fact1347 Shared03.fact1657 («conditional_rule.sum-scott» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1810 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic29 _ _ _ fact1348 («conditional_rule.sum-b-space» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1811 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic29 _ _ _ fact1349 («conditional_rule.sum-c-space» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1812 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic70 _ _ _ fact1350 Shared03.fact1651 («conditional_rule.sum-core-compact» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1813 : ¬(CompactSpace (sp57)) :=
  propLogic29 _ _ _ fact1351 («conditional_rule.sum-compact» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1814 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic29 _ _ _ fact1352 («conditional_rule.sum-locally-compact» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1815 : ¬(PrespectralSpace (sp57)) :=
  propLogic29 _ _ _ fact1353 («conditional_rule.sum-compact-open-basis» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1816 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic29 _ _ _ fact1354 («conditional_rule.sum-coherent» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1817 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic29 _ _ _ fact1355 («conditional_rule.sum-noetherian» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1818 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic31 _ _ _ Shared01.fact731 («conditional_rule.sum-zero-dimensional» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1819 : ¬(Finite (sp57)) :=
  propLogic31 _ _ _ Shared01.fact723 («conditional_rule.sum-finite» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1820 : ¬(Countable (sp57)) :=
  propLogic31 _ _ _ Shared01.fact720 («conditional_rule.sum-countable» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1821 : ¬(FirstCountableTopology (sp57)) :=
  propLogic31 _ _ _ Shared03.fact1633 («conditional_rule.sum-first-countable» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1822 : ¬(SecondCountableTopology (sp57)) :=
  propLogic31 _ _ _ Shared01.fact726 («conditional_rule.sum-second-countable» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1823 : ¬(BaireSpace (sp57)) :=
  propLogic29 _ _ _ fact1361 («conditional_rule.sum-baire» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1824 : T0Space (sp57) :=
  propLogic70 _ _ _ fact1362 Shared03.fact1662 («conditional_rule.sum-t0» (X := (sp82)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1825 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic31 _ _ _ Shared03.fact1660 («conditional_rule.sum-t-d» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1826 : ¬(T1Space (sp27)) :=
  propLogic31 _ _ _ Shared01.fact728 («conditional_rule.sum-t1» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1827 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact724 («conditional_rule.sum-kc-space» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1828 : ¬(T2Space (sp27)) :=
  propLogic31 _ _ _ Shared01.fact729 («conditional_rule.sum-t2» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1829 : TopologyByExample.DSpace (sp27) :=
  propLogic70 _ _ _ fact1441 Shared03.fact1639 («conditional_rule.sum-d-space» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1830 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ _ fact1442 («conditional_rule.sum-well-filtered» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1831 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ _ fact1443 («conditional_rule.sum-sober» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1832 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic31 _ _ _ Shared03.fact1634 («conditional_rule.sum-alexandrov» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1833 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic70 _ _ _ fact1445 Shared03.fact1657 («conditional_rule.sum-scott» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1834 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ _ fact1446 («conditional_rule.sum-b-space» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1835 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ _ fact1447 («conditional_rule.sum-c-space» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1836 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic70 _ _ _ fact1448 Shared03.fact1651 («conditional_rule.sum-core-compact» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1837 : ¬(CompactSpace (sp27)) :=
  propLogic29 _ _ _ fact1449 («conditional_rule.sum-compact» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1838 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic29 _ _ _ fact1450 («conditional_rule.sum-locally-compact» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1839 : ¬(PrespectralSpace (sp27)) :=
  propLogic29 _ _ _ fact1451 («conditional_rule.sum-compact-open-basis» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1840 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic29 _ _ _ fact1452 («conditional_rule.sum-coherent» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1841 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic29 _ _ _ fact1453 («conditional_rule.sum-noetherian» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1842 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic31 _ _ _ Shared01.fact731 («conditional_rule.sum-zero-dimensional» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1843 : ¬(Finite (sp27)) :=
  propLogic31 _ _ _ Shared01.fact723 («conditional_rule.sum-finite» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1844 : ¬(Countable (sp27)) :=
  propLogic31 _ _ _ Shared01.fact720 («conditional_rule.sum-countable» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1845 : ¬(FirstCountableTopology (sp27)) :=
  propLogic31 _ _ _ Shared03.fact1633 («conditional_rule.sum-first-countable» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1846 : ¬(SecondCountableTopology (sp27)) :=
  propLogic31 _ _ _ Shared01.fact726 («conditional_rule.sum-second-countable» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1847 : BaireSpace (sp27) :=
  propLogic70 _ _ _ fact1459 Shared03.fact1642 («conditional_rule.sum-baire» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1848 : T0Space (sp27) :=
  propLogic70 _ _ _ fact1460 Shared03.fact1662 («conditional_rule.sum-t0» (X := (sp64)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1849 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic69 _ _ _ Shared03.fact1660 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1850 : ¬(T1Space (sp28)) :=
  propLogic69 _ _ _ Shared01.fact728 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1851 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic69 _ _ _ Shared01.fact724 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1852 : ¬(T2Space (sp28)) :=
  propLogic69 _ _ _ Shared01.fact729 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1853 : TopologyByExample.DSpace (sp28) :=
  propLogic71 _ _ _ fact1369 Shared03.fact1639 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1854 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic68 _ _ _ fact1370 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1855 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic68 _ _ _ fact1371 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1856 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic69 _ _ _ Shared03.fact1634 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1857 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic71 _ _ _ fact1373 Shared03.fact1657 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1858 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic68 _ _ _ fact1374 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1859 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic68 _ _ _ fact1375 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1860 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic71 _ _ _ fact1376 Shared03.fact1651 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1861 : CompactSpace (sp28) :=
  propLogic71 _ _ _ fact1377 Shared01.fact716 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1862 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic68 _ _ _ fact1378 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1863 : ¬(PrespectralSpace (sp28)) :=
  propLogic68 _ _ _ fact1379 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1864 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic68 _ _ _ fact1380 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1865 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic68 _ _ _ fact1381 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1866 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic69 _ _ _ Shared01.fact731 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1867 : ¬(Finite (sp28)) :=
  propLogic69 _ _ _ Shared01.fact723 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1868 : ¬(Countable (sp28)) :=
  propLogic69 _ _ _ Shared01.fact720 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1869 : ¬(FirstCountableTopology (sp28)) :=
  propLogic69 _ _ _ Shared03.fact1633 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1870 : ¬(SecondCountableTopology (sp28)) :=
  propLogic69 _ _ _ Shared01.fact726 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1871 : ¬(BaireSpace (sp28)) :=
  propLogic68 _ _ _ fact1387 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1872 : T0Space (sp28) :=
  propLogic71 _ _ _ fact1388 Shared03.fact1662 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1873 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic69 _ _ _ Shared03.fact1660 («conditional_rule.sum-t-d» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1874 : ¬(T1Space (sp8)) :=
  propLogic69 _ _ _ Shared01.fact728 («conditional_rule.sum-t1» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1875 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact724 («conditional_rule.sum-kc-space» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1876 : ¬(T2Space (sp8)) :=
  propLogic69 _ _ _ Shared01.fact729 («conditional_rule.sum-t2» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1877 : TopologyByExample.DSpace (sp8) :=
  propLogic71 _ _ _ fact1467 Shared03.fact1639 («conditional_rule.sum-d-space» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1878 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic68 _ _ _ fact1468 («conditional_rule.sum-well-filtered» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1879 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic68 _ _ _ fact1469 («conditional_rule.sum-sober» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1880 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic69 _ _ _ Shared03.fact1634 («conditional_rule.sum-alexandrov» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1881 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic71 _ _ _ fact1471 Shared03.fact1657 («conditional_rule.sum-scott» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1882 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic68 _ _ _ fact1472 («conditional_rule.sum-b-space» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1883 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic68 _ _ _ fact1473 («conditional_rule.sum-c-space» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1884 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic71 _ _ _ fact1474 Shared03.fact1651 («conditional_rule.sum-core-compact» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1885 : CompactSpace (sp8) :=
  propLogic71 _ _ _ fact1475 Shared01.fact716 («conditional_rule.sum-compact» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1886 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic68 _ _ _ fact1476 («conditional_rule.sum-locally-compact» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1887 : ¬(PrespectralSpace (sp8)) :=
  propLogic68 _ _ _ fact1477 («conditional_rule.sum-compact-open-basis» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1888 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic68 _ _ _ fact1478 («conditional_rule.sum-coherent» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1889 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic68 _ _ _ fact1479 («conditional_rule.sum-noetherian» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1890 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic69 _ _ _ Shared01.fact731 («conditional_rule.sum-zero-dimensional» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1891 : ¬(Finite (sp8)) :=
  propLogic69 _ _ _ Shared01.fact723 («conditional_rule.sum-finite» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1892 : ¬(Countable (sp8)) :=
  propLogic69 _ _ _ Shared01.fact720 («conditional_rule.sum-countable» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1893 : ¬(FirstCountableTopology (sp8)) :=
  propLogic69 _ _ _ Shared03.fact1633 («conditional_rule.sum-first-countable» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1894 : ¬(SecondCountableTopology (sp8)) :=
  propLogic69 _ _ _ Shared01.fact726 («conditional_rule.sum-second-countable» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1895 : BaireSpace (sp8) :=
  propLogic71 _ _ _ fact1485 Shared03.fact1642 («conditional_rule.sum-baire» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1896 : T0Space (sp8) :=
  propLogic71 _ _ _ fact1486 Shared03.fact1662 («conditional_rule.sum-t0» (X := (sp43)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
-- 00000000000111110001000: sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness200 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact257, fact0, fact1, fact2, Shared03.fact226, Shared03.fact267, Shared03.fact253, Shared03.fact180, Shared03.fact245, Shared03.fact185, Shared03.fact189, Shared03.fact215, Shared03.fact202, Shared03.fact239, fact3, Shared03.fact196, Shared03.fact242, fact4, Shared03.fact230, Shared03.fact223, Shared03.fact233, Shared03.fact249, fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises200 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (587776 : Nat).testBit i.val) :=
  Core.mk_realises 587776 (dec_false Shared03.fact257) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false Shared03.fact226) (dec_false Shared03.fact267) (dec_false Shared03.fact253) (dec_false Shared03.fact180) (dec_false Shared03.fact245) (dec_false Shared03.fact185) (dec_false Shared03.fact189) (dec_true Shared03.fact215) (dec_true Shared03.fact202) (dec_true Shared03.fact239) (dec_true fact3) (dec_true Shared03.fact196) (dec_false Shared03.fact242) (dec_false fact4) (dec_false Shared03.fact230) (dec_true Shared03.fact223) (dec_false Shared03.fact233) (dec_false Shared03.fact249) (dec_false fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow200 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (587776 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared03.fact263, realises200⟩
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
-- 00000000011101100000100: sum(nat-top-scott, sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness249 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact30, fact31, fact32, fact33, fact35, fact37, fact39, fact40, fact42, fact44, fact46, fact48, fact50, fact52, fact54, fact56, fact58, fact59, fact60, fact62, fact64, fact66, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises249 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  Core.mk_realises 1076736 (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact40) (dec_false fact42) (dec_true fact44) (dec_true fact46) (dec_true fact48) (dec_false fact50) (dec_true fact52) (dec_true fact54) (dec_false fact56) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact62) (dec_true fact64) (dec_false fact66) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow249 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact70, realises249⟩
-- 10000001011101100000100: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness250 : (TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact71, fact72, fact73, fact74, fact34, fact36, fact38, fact75, fact41, fact43, fact45, fact47, fact49, fact51, fact53, fact55, fact57, fact76, fact77, fact61, fact63, fact65, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises250 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  Core.mk_realises 1076865 (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_true fact75) (dec_false fact41) (dec_true fact43) (dec_true fact45) (dec_true fact47) (dec_false fact49) (dec_true fact51) (dec_true fact53) (dec_false fact55) (dec_false fact57) (dec_false fact76) (dec_false fact77) (dec_false fact61) (dec_true fact63) (dec_false fact65) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow250 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1076865 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact69, realises250⟩
-- 00000000011111100000100: sum(product(poset-two-zeros, nat-top-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness259 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises259 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  Core.mk_realises 1080832 (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow259 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080832 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact101, realises259⟩
-- 10000001011111100000100: sum(poset-two-zeros, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness260 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises260 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  Core.mk_realises 1080961 (dec_true fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_true fact111) (dec_true fact112) (dec_true fact113) (dec_true fact114) (dec_true fact115) (dec_true fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow260 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1080961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact125, realises260⟩
-- 00000000001101010000100: sum(real-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness285 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises285 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  Core.mk_realises 1092608 (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_true fact137) (dec_false fact138) (dec_true fact139) (dec_false fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow285 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1092608 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact149, realises285⟩
-- 00000000001111010000100: open-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness293 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) := ⟨fact150, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises293 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  Core.mk_realises 1096704 (dec_false fact150) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_true fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow293 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1096704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact175, realises293⟩
-- 00000000011101110000100: sum(nat-top-scott, sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness301 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact176, fact177, fact178, fact179, fact181, fact183, fact185, fact186, fact188, fact190, fact192, fact194, fact196, fact198, fact200, fact202, fact204, fact205, fact206, fact208, fact210, fact212, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises301 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  Core.mk_realises 1109504 (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact181) (dec_false fact183) (dec_false fact185) (dec_false fact186) (dec_false fact188) (dec_true fact190) (dec_true fact192) (dec_true fact194) (dec_false fact196) (dec_true fact198) (dec_true fact200) (dec_true fact202) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact208) (dec_true fact210) (dec_false fact212) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow301 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact216, realises301⟩
-- 10000001011101110000100: sum(discrete-reals, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness302 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact217, fact218, fact219, fact220, fact180, fact182, fact184, fact221, fact187, fact189, fact191, fact193, fact195, fact197, fact199, fact201, fact203, fact222, fact223, fact207, fact209, fact211, fact213⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises302 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  Core.mk_realises 1109633 (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_true fact221) (dec_false fact187) (dec_true fact189) (dec_true fact191) (dec_true fact193) (dec_false fact195) (dec_true fact197) (dec_true fact199) (dec_true fact201) (dec_false fact203) (dec_false fact222) (dec_false fact223) (dec_false fact207) (dec_true fact209) (dec_false fact211) (dec_false fact213)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow302 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1109633 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact215, realises302⟩
-- 00000000011111111000100: sum(nat-top-scott, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness318 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises318 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  Core.mk_realises 1179136 (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_true fact234) (dec_true fact235) (dec_true fact236) (dec_true fact237) (dec_true fact238) (dec_true fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow318 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact247, realises318⟩
-- 10000001011111111000100: product(closed-ray-omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness319 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact946, Shared00.fact949, Shared00.fact938, Shared00.fact951, Shared00.fact929, Shared00.fact952, Shared00.fact944, Shared00.fact906, Shared00.fact940, Shared00.fact909, Shared00.fact914, Shared00.fact924, Shared00.fact919, Shared00.fact939, Shared00.fact921, Shared00.fact917, Shared00.fact916, Shared00.fact958, Shared00.fact932, Shared00.fact927, Shared00.fact934, Shared00.fact942, Shared00.fact911⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises319 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  Core.mk_realises 1179265 (dec_true Shared00.fact946) (dec_false Shared00.fact949) (dec_false Shared00.fact938) (dec_false Shared00.fact951) (dec_false Shared00.fact929) (dec_false Shared00.fact952) (dec_false Shared00.fact944) (dec_true Shared00.fact906) (dec_false Shared00.fact940) (dec_true Shared00.fact909) (dec_true Shared00.fact914) (dec_true Shared00.fact924) (dec_true Shared00.fact919) (dec_true Shared00.fact939) (dec_true Shared00.fact921) (dec_true Shared00.fact917) (dec_true Shared00.fact916) (dec_false Shared00.fact958) (dec_false Shared00.fact932) (dec_false Shared00.fact927) (dec_true Shared00.fact934) (dec_false Shared00.fact942) (dec_false Shared00.fact911)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow319 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact947, realises319⟩
-- 00000000001101000000110: sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness345 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact267, fact268, fact270, fact271, fact272, fact273, fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises345 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  Core.mk_realises 3156992 (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact267) (dec_false fact268) (dec_false fact270) (dec_false fact271) (dec_true fact272) (dec_true fact273) (dec_false fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow345 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact275, realises345⟩
-- 00000000001111000000110: open-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness353 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact276, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises353 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  Core.mk_realises 3161088 (dec_false fact276) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_true fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_true fact298) (dec_false fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow353 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact300, realises353⟩
-- 00000000000111100000110: sum(nat-top-scott, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness363 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises363 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  Core.mk_realises 3176448 (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow363 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact324, realises363⟩
-- 10000000000111100000110: product(cantor-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness364 : (TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact963, Shared01.fact966, Shared01.fact956, Shared01.fact968, Shared01.fact951, Shared01.fact969, Shared01.fact962, Shared01.fact940, Shared01.fact960, Shared01.fact941, Shared01.fact943, Shared01.fact948, Shared01.fact945, Shared01.fact957, Shared01.fact947, Shared01.fact944, Shared01.fact959, Shared01.fact970, Shared01.fact953, Shared01.fact950, Shared01.fact954, Shared01.fact961, Shared01.fact942⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises364 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  Core.mk_realises 3176449 (dec_true Shared01.fact963) (dec_false Shared01.fact966) (dec_false Shared01.fact956) (dec_false Shared01.fact968) (dec_false Shared01.fact951) (dec_false Shared01.fact969) (dec_false Shared01.fact962) (dec_false Shared01.fact940) (dec_false Shared01.fact960) (dec_false Shared01.fact941) (dec_false Shared01.fact943) (dec_true Shared01.fact948) (dec_true Shared01.fact945) (dec_true Shared01.fact957) (dec_true Shared01.fact947) (dec_false Shared01.fact944) (dec_false Shared01.fact959) (dec_false Shared01.fact970) (dec_false Shared01.fact953) (dec_false Shared01.fact950) (dec_true Shared01.fact954) (dec_true Shared01.fact961) (dec_false Shared01.fact942)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow364 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176449 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact964, realises364⟩
-- 00001000000111100000110: sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness365 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises365 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  Core.mk_realises 3176464 (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_true fact337) (dec_true fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow365 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176464 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact348, realises365⟩
-- 00000000011101100001110: sum(sum(nat-top-scott, khalimsky-line), sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness440 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact369, fact370, fact371, fact372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises440 : Core.studyRow (((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  Core.mk_realises 3698176 (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_false fact372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow440 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698176 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact373, realises440⟩
-- 10000001011101100001110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness441 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises441 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  Core.mk_realises 3698305 (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact384) (dec_false fact385) (dec_true fact386) (dec_true fact387) (dec_true fact388) (dec_false fact389) (dec_true fact390) (dec_true fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_true fact397) (dec_true fact398) (dec_false fact399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow441 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3698305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact400, realises441⟩
-- 00000000011111100001110: sum(nat-top-scott, sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness450 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact418, fact419, fact420, fact421, fact422, fact423, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises450 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  Core.mk_realises 3702272 (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_true fact414) (dec_true fact415) (dec_false fact416) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_true fact422) (dec_true fact423) (dec_false fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow450 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact425, realises450⟩
-- 10000001011111100001110: sum(nat-upper-alexandrov, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness451 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact374, fact426, fact427, fact428, Shared01.fact1699, Shared01.fact1715, Shared01.fact1711, fact383, Shared01.fact1708, Shared01.fact1680, Shared01.fact1684, Shared01.fact1698, Shared01.fact1690, Shared01.fact1705, Shared01.fact1694, Shared01.fact1687, fact417, fact429, fact430, fact368, Shared01.fact1703, Shared01.fact1710, Shared01.fact1681⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises451 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  Core.mk_realises 3702401 (dec_true fact374) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false Shared01.fact1699) (dec_false Shared01.fact1715) (dec_false Shared01.fact1711) (dec_true fact383) (dec_false Shared01.fact1708) (dec_true Shared01.fact1680) (dec_true Shared01.fact1684) (dec_true Shared01.fact1698) (dec_true Shared01.fact1690) (dec_true Shared01.fact1705) (dec_true Shared01.fact1694) (dec_false Shared01.fact1687) (dec_false fact417) (dec_false fact429) (dec_false fact430) (dec_true fact368) (dec_true Shared01.fact1703) (dec_true Shared01.fact1710) (dec_false Shared01.fact1681)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow451 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702401 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared01.fact1714, realises451⟩
-- 00000000000111110001110: sum(closed-ray-bounded-rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness478 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises478 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  Core.mk_realises 3733504 (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_true fact443) (dec_true fact444) (dec_true fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow478 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733504 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact454, realises478⟩
-- 10000000000111110001110: sum(cofinite-naturals, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness479 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises479 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  Core.mk_realises 3733505 (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_true fact467) (dec_true fact468) (dec_true fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact474) (dec_true fact475) (dec_true fact476) (dec_false fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow479 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733505 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact478, realises479⟩
-- 00000000011111110001110: sum(nat-top-scott, sum(nat-upper-alexandrov, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness484 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) := ⟨fact479, fact480, fact481, fact482, fact484, fact486, fact488, fact489, fact491, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact507, fact508, fact509, fact511, fact513, fact515, fact517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises484 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  Core.mk_realises 3735040 (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact489) (dec_false fact491) (dec_true fact493) (dec_true fact495) (dec_true fact497) (dec_true fact499) (dec_true fact501) (dec_true fact503) (dec_true fact505) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact511) (dec_true fact513) (dec_true fact515) (dec_false fact517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow484 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact519, realises484⟩
-- 10000001011111110001110: sum(nat-upper-alexandrov, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness485 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact520, fact521, fact522, fact523, fact483, fact485, fact487, fact524, fact490, fact492, fact494, fact496, fact498, fact500, fact502, fact504, fact506, fact525, fact526, fact510, fact512, fact514, fact516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises485 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  Core.mk_realises 3735169 (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_true fact524) (dec_false fact490) (dec_true fact492) (dec_true fact494) (dec_true fact496) (dec_true fact498) (dec_true fact500) (dec_true fact502) (dec_true fact504) (dec_false fact506) (dec_false fact525) (dec_false fact526) (dec_true fact510) (dec_true fact512) (dec_true fact514) (dec_false fact516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow485 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735169 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact518, realises485⟩
-- 00000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, product(almost-disjoint-noetherian-nat, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness732 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared03.fact258, Shared03.fact265, Shared03.fact237, Shared03.fact266, Shared03.fact227, Shared03.fact268, Shared03.fact254, Shared03.fact181, Shared03.fact246, Shared03.fact186, Shared03.fact190, Shared03.fact216, Shared03.fact203, Shared03.fact240, fact527, Shared03.fact197, Shared03.fact243, Shared03.fact269, Shared03.fact231, Shared03.fact224, Shared03.fact234, Shared03.fact250, Shared03.fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises732 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  Core.mk_realises 4782080 (dec_false Shared03.fact258) (dec_false Shared03.fact265) (dec_false Shared03.fact237) (dec_false Shared03.fact266) (dec_false Shared03.fact227) (dec_false Shared03.fact268) (dec_false Shared03.fact254) (dec_false Shared03.fact181) (dec_false Shared03.fact246) (dec_false Shared03.fact186) (dec_false Shared03.fact190) (dec_true Shared03.fact216) (dec_true Shared03.fact203) (dec_true Shared03.fact240) (dec_true fact527) (dec_true Shared03.fact197) (dec_false Shared03.fact243) (dec_false Shared03.fact269) (dec_false Shared03.fact231) (dec_true Shared03.fact224) (dec_false Shared03.fact234) (dec_false Shared03.fact250) (dec_true Shared03.fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow732 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782080 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared03.fact264, realises732⟩
-- 10000000000111110001001: closed-extension(sum(closed-ray-bounded-rationals, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness733 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact528, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises733 : Core.studyRow (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  Core.mk_realises 4782081 (dec_true fact528) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_true fact540) (dec_true fact541) (dec_true fact542) (dec_true fact543) (dec_true fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow733 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4782081 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact552, realises733⟩
-- 00000000001101000000101: closed-extension(sum(real-scott, product(closed-ray-omega-one, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness765 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact553, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises765 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  Core.mk_realises 5254144 (dec_false fact553) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_true fact565) (dec_false fact566) (dec_true fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_false fact575) (dec_true fact576)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow765 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact577, realises765⟩
-- 00000000011101100000101: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness789 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises789 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  Core.mk_realises 5271040 (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_true fact588) (dec_true fact589) (dec_false fact590) (dec_true fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_false fact599) (dec_true fact600)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow789 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271040 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact601, realises789⟩
-- 10000001011101100000101: sum(discrete-reals, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness790 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact611, fact612, fact614, fact615, fact616, fact617, fact618, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises790 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  Core.mk_realises 5271169 (dec_true fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_true fact611) (dec_false fact612) (dec_true fact614) (dec_true fact615) (dec_true fact616) (dec_false fact617) (dec_true fact618) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_false fact627) (dec_true fact628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow790 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5271169 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact629, realises790⟩
-- 00000000000111100000101: sum(nat-top-scott, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness795 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises795 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  Core.mk_realises 5273600 (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_true fact652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow795 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact653, realises795⟩
-- 10000000000111100000101: product(closed-ray-omega-one, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness796 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact1163, Shared02.fact1166, Shared02.fact1154, Shared02.fact1168, Shared02.fact1147, Shared02.fact1169, Shared02.fact1161, Shared02.fact1128, Shared02.fact1159, Shared02.fact1131, Shared02.fact1137, Shared02.fact1144, Shared02.fact1141, Shared02.fact1155, Shared02.fact1142, Shared02.fact1139, Shared02.fact1157, Shared02.fact1170, Shared02.fact1149, Shared02.fact1146, Shared02.fact1152, Shared02.fact1160, Shared02.fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises796 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  Core.mk_realises 5273601 (dec_true Shared02.fact1163) (dec_false Shared02.fact1166) (dec_false Shared02.fact1154) (dec_false Shared02.fact1168) (dec_false Shared02.fact1147) (dec_false Shared02.fact1169) (dec_false Shared02.fact1161) (dec_false Shared02.fact1128) (dec_false Shared02.fact1159) (dec_false Shared02.fact1131) (dec_false Shared02.fact1137) (dec_true Shared02.fact1144) (dec_true Shared02.fact1141) (dec_true Shared02.fact1155) (dec_true Shared02.fact1142) (dec_false Shared02.fact1139) (dec_false Shared02.fact1157) (dec_false Shared02.fact1170) (dec_false Shared02.fact1149) (dec_false Shared02.fact1146) (dec_true Shared02.fact1152) (dec_false Shared02.fact1160) (dec_true Shared02.fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow796 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5273601 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact1165, realises796⟩
-- 00000000011111100000101: sum(nat-top-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness804 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises804 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  Core.mk_realises 5275136 (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_true fact666) (dec_true fact667) (dec_true fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_true fact674) (dec_false fact675) (dec_true fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow804 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact677, realises804⟩
-- 10000001011111100000101: product(closed-ray-omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness805 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact602, Shared01.fact1021, Shared01.fact1010, Shared01.fact1023, Shared01.fact1000, Shared01.fact1024, Shared01.fact1018, fact610, Shared01.fact1014, fact613, Shared01.fact986, Shared01.fact995, Shared01.fact991, Shared01.fact1011, fact619, Shared01.fact988, Shared01.fact1013, Shared01.fact1030, Shared01.fact1003, Shared01.fact998, Shared01.fact1006, Shared01.fact1016, Shared01.fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises805 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  Core.mk_realises 5275265 (dec_true fact602) (dec_false Shared01.fact1021) (dec_false Shared01.fact1010) (dec_false Shared01.fact1023) (dec_false Shared01.fact1000) (dec_false Shared01.fact1024) (dec_false Shared01.fact1018) (dec_true fact610) (dec_false Shared01.fact1014) (dec_true fact613) (dec_true Shared01.fact986) (dec_true Shared01.fact995) (dec_true Shared01.fact991) (dec_true Shared01.fact1011) (dec_true fact619) (dec_false Shared01.fact988) (dec_false Shared01.fact1013) (dec_false Shared01.fact1030) (dec_false Shared01.fact1003) (dec_false Shared01.fact998) (dec_true Shared01.fact1006) (dec_false Shared01.fact1016) (dec_true Shared01.fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow805 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275265 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact1019, realises805⟩
-- 00000000001101010000101: closed-extension(sum(real-scott, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness834 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises834 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  Core.mk_realises 5286912 (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_true fact691) (dec_false fact692) (dec_true fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_true fact700)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow834 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact701, realises834⟩
-- 00000000011101110000101: sum(discrete-reals, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness857 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises857 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  Core.mk_realises 5303808 (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_true fact715) (dec_true fact716) (dec_true fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_true fact724)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow857 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303808 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact725, realises857⟩
-- 10000001011101110000101: sum(discrete-reals, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness858 : (TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises858 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  Core.mk_realises 5303937 (dec_true fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_false fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_false fact747) (dec_true fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow858 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5303937 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact749, realises858⟩
-- 00000000011111111000101: product(closed-ray-omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness880 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared03.fact1099, Shared03.fact1102, Shared03.fact1092, Shared03.fact1104, Shared03.fact1083, Shared03.fact1105, Shared03.fact1098, Shared03.fact1059, Shared03.fact1094, Shared03.fact1062, Shared03.fact1068, Shared03.fact1078, Shared03.fact1073, Shared03.fact1093, Shared03.fact1075, Shared03.fact1071, Shared03.fact1070, Shared03.fact1111, Shared03.fact1086, Shared03.fact1081, Shared03.fact1088, Shared03.fact1096, Shared03.fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises880 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  Core.mk_realises 5373440 (dec_false Shared03.fact1099) (dec_false Shared03.fact1102) (dec_false Shared03.fact1092) (dec_false Shared03.fact1104) (dec_false Shared03.fact1083) (dec_false Shared03.fact1105) (dec_false Shared03.fact1098) (dec_false Shared03.fact1059) (dec_false Shared03.fact1094) (dec_true Shared03.fact1062) (dec_true Shared03.fact1068) (dec_true Shared03.fact1078) (dec_true Shared03.fact1073) (dec_true Shared03.fact1093) (dec_true Shared03.fact1075) (dec_true Shared03.fact1071) (dec_true Shared03.fact1070) (dec_false Shared03.fact1111) (dec_false Shared03.fact1086) (dec_false Shared03.fact1081) (dec_true Shared03.fact1088) (dec_false Shared03.fact1096) (dec_true Shared03.fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow880 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373440 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared03.fact1100, realises880⟩
-- 10000001011111111000101: closed-ray-omega-one
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness881 : (TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := ⟨Shared02.fact516, Shared03.fact1101, Shared03.fact1091, Shared03.fact1103, Shared03.fact1082, Shared03.fact1090, Shared03.fact1097, Shared03.fact1060, Shared03.fact1084, Shared03.fact1061, Shared03.fact1067, Shared03.fact1077, Shared03.fact1072, Shared03.fact1076, Shared03.fact1074, Shared02.fact496, Shared03.fact1069, Shared03.fact1110, Shared03.fact1085, Shared03.fact1080, Shared03.fact1087, Shared03.fact1095, Shared03.fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises881 : Core.studyRow (Topology.WithUpperSet TopologyByExample.OmegaOne) = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  Core.mk_realises 5373569 (dec_true Shared02.fact516) (dec_false Shared03.fact1101) (dec_false Shared03.fact1091) (dec_false Shared03.fact1103) (dec_false Shared03.fact1082) (dec_false Shared03.fact1090) (dec_false Shared03.fact1097) (dec_true Shared03.fact1060) (dec_false Shared03.fact1084) (dec_true Shared03.fact1061) (dec_true Shared03.fact1067) (dec_true Shared03.fact1077) (dec_true Shared03.fact1072) (dec_true Shared03.fact1076) (dec_true Shared03.fact1074) (dec_true Shared02.fact496) (dec_true Shared03.fact1069) (dec_false Shared03.fact1110) (dec_false Shared03.fact1085) (dec_false Shared03.fact1080) (dec_true Shared03.fact1087) (dec_false Shared03.fact1095) (dec_true Shared03.fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow881 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373569 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet TopologyByExample.OmegaOne), inferInstance, Shared03.fact1089, realises881⟩
-- 00000000001101000000111: closed-extension(sum(real-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness912 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises912 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  Core.mk_realises 7351296 (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow912 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact773, realises912⟩
-- 00000000001111000000111: sum(unit-interval-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness924 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises924 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  Core.mk_realises 7355392 (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact785) (dec_true fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow924 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact797, realises924⟩
-- 00001000000111100000111: closed-extension(sum(nat-top-scott, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness941 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact798, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises941 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  Core.mk_realises 7370768 (dec_false fact798) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow941 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370768 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact823, realises941⟩
-- 00001110000111100000111: product(cantor-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness943 : (¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared01.fact937, fact825, fact826, fact827, Shared01.fact927, Shared01.fact939, Shared01.fact936, Shared01.fact909, Shared01.fact935, Shared01.fact912, Shared01.fact920, Shared01.fact926, Shared01.fact923, Shared01.fact933, Shared01.fact925, Shared01.fact921, fact828, fact829, fact830, fact831, Shared01.fact932, fact832, Shared01.fact919⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises943 : Core.studyRow ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  Core.mk_realises 7370864 (dec_false Shared01.fact937) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true Shared01.fact927) (dec_true Shared01.fact939) (dec_true Shared01.fact936) (dec_false Shared01.fact909) (dec_false Shared01.fact935) (dec_false Shared01.fact912) (dec_false Shared01.fact920) (dec_true Shared01.fact926) (dec_true Shared01.fact923) (dec_true Shared01.fact933) (dec_true Shared01.fact925) (dec_false Shared01.fact921) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true Shared01.fact932) (dec_true fact832) (dec_true Shared01.fact919)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow943 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370864 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared01.fact938, realises943⟩
-- 11111110000111010000111: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness984 : (TopologyByExample.TDSpace Circle) ∧ (T1Space Circle) ∧ (TopologyByExample.KCSpace Circle) ∧ (T2Space Circle) ∧ (TopologyByExample.DSpace Circle) ∧ (TopologyByExample.WellFilteredSpace Circle) ∧ (TopologyByExample.SoberSpace Circle) ∧ (¬(AlexandrovDiscrete Circle)) ∧ (¬(TopologyByExample.ScottTopologySpace Circle)) ∧ (¬(TopologyByExample.BSpace Circle)) ∧ (¬(TopologyByExample.CSpace Circle)) ∧ (TopologyByExample.CoreCompactSpace Circle) ∧ (CompactSpace Circle) ∧ (LocallyCompactSpace Circle) ∧ (¬(PrespectralSpace Circle)) ∧ (TopologyByExample.CoherentSpace Circle) ∧ (¬(TopologicalSpace.NoetherianSpace Circle)) ∧ (¬(ZeroDimensionalSpace Circle)) ∧ (¬(Finite Circle)) ∧ (¬(Countable Circle)) ∧ (FirstCountableTopology Circle) ∧ (SecondCountableTopology Circle) ∧ (BaireSpace Circle) := ⟨Shared03.fact112, Shared03.fact100, Shared03.fact104, Shared03.fact99, Shared03.fact119, Shared03.fact128, Shared03.fact127, Shared03.fact103, Shared03.fact126, Shared03.fact108, Shared03.fact113, Shared03.fact116, Shared03.fact105, Shared03.fact115, Shared03.fact107, fact833, Shared03.fact125, Shared03.fact106, Shared03.fact120, Shared03.fact118, Shared03.fact121, Shared03.fact124, Shared03.fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises984 : Core.studyRow (Circle) = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  Core.mk_realises 7387263 (dec_true Shared03.fact112) (dec_true Shared03.fact100) (dec_true Shared03.fact104) (dec_true Shared03.fact99) (dec_true Shared03.fact119) (dec_true Shared03.fact128) (dec_true Shared03.fact127) (dec_false Shared03.fact103) (dec_false Shared03.fact126) (dec_false Shared03.fact108) (dec_false Shared03.fact113) (dec_true Shared03.fact116) (dec_true Shared03.fact105) (dec_true Shared03.fact115) (dec_false Shared03.fact107) (dec_true fact833) (dec_false Shared03.fact125) (dec_false Shared03.fact106) (dec_false Shared03.fact120) (dec_false Shared03.fact118) (dec_true Shared03.fact121) (dec_true Shared03.fact124) (dec_true Shared03.fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow984 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387263 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared03.fact123, realises984⟩
-- 00000000011101100001111: sum(nat-top-scott, sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1037 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact834, fact835, fact836, fact837, fact839, fact841, fact843, fact844, fact846, fact848, fact850, fact852, fact854, fact856, fact858, fact860, fact862, fact863, fact864, fact866, fact868, fact870, fact872⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1037 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  Core.mk_realises 7892480 (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact839) (dec_false fact841) (dec_false fact843) (dec_false fact844) (dec_false fact846) (dec_true fact848) (dec_true fact850) (dec_true fact852) (dec_false fact854) (dec_true fact856) (dec_true fact858) (dec_false fact860) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact866) (dec_true fact868) (dec_true fact870) (dec_true fact872)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1037 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact874, realises1037⟩
-- 10000001011101100001111: sum(khalimsky-line, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1038 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact875, fact876, fact877, fact878, fact838, fact840, fact842, fact879, fact845, fact847, fact849, fact851, fact853, fact855, fact857, fact859, fact861, fact880, fact881, fact865, fact867, fact869, fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1038 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  Core.mk_realises 7892609 (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact838) (dec_false fact840) (dec_false fact842) (dec_true fact879) (dec_false fact845) (dec_true fact847) (dec_true fact849) (dec_true fact851) (dec_false fact853) (dec_true fact855) (dec_true fact857) (dec_false fact859) (dec_false fact861) (dec_false fact880) (dec_false fact881) (dec_true fact865) (dec_true fact867) (dec_true fact869) (dec_true fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1038 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact873, realises1038⟩
-- 00000000011111100001111: sum(nat-top-scott, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1052 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1052 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  Core.mk_realises 7896576 (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_true fact893) (dec_true fact894) (dec_true fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_true fact902) (dec_true fact903) (dec_true fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1052 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact905, realises1052⟩
-- 10000001011111100001111: product(closed-ray-bounded-rationals, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1053 : (TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨Shared03.fact1043, Shared03.fact1046, Shared03.fact1035, Shared03.fact1048, Shared03.fact1030, Shared03.fact1049, Shared03.fact1040, fact382, Shared03.fact1037, Shared03.fact1007, Shared03.fact1018, Shared03.fact1027, Shared03.fact1022, Shared03.fact1036, Shared03.fact1025, Shared03.fact1020, fact266, Shared03.fact1056, fact269, Shared03.fact1029, Shared03.fact1033, Shared03.fact1039, Shared03.fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1053 : Core.studyRow ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  Core.mk_realises 7896705 (dec_true Shared03.fact1043) (dec_false Shared03.fact1046) (dec_false Shared03.fact1035) (dec_false Shared03.fact1048) (dec_false Shared03.fact1030) (dec_false Shared03.fact1049) (dec_false Shared03.fact1040) (dec_true fact382) (dec_false Shared03.fact1037) (dec_true Shared03.fact1007) (dec_true Shared03.fact1018) (dec_true Shared03.fact1027) (dec_true Shared03.fact1022) (dec_true Shared03.fact1036) (dec_true Shared03.fact1025) (dec_false Shared03.fact1020) (dec_false fact266) (dec_false Shared03.fact1056) (dec_false fact269) (dec_true Shared03.fact1029) (dec_true Shared03.fact1033) (dec_true Shared03.fact1039) (dec_true Shared03.fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1053 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896705 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact1044, realises1053⟩
-- 10000000000111110001111: closed-extension(sum(cofinite-naturals, closed-ray-bounded-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1086 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) := ⟨fact906, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1086 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  Core.mk_realises 7927809 (dec_true fact906) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_true fact920) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1086 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))), inferInstance, fact931, realises1086⟩
-- 00000000011111110001111: sum(nat-top-scott, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1093 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1093 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  Core.mk_realises 7929344 (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941) (dec_true fact942) (dec_true fact943) (dec_true fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_true fact952) (dec_true fact953) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1093 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact955, realises1093⟩
-- 10000001011111110001111: closed-ray-bounded-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1094 : (TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ∧ (BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := ⟨Shared03.fact1041, Shared03.fact1045, Shared03.fact1034, Shared03.fact1047, Shared03.fact225, Shared03.fact251, Shared03.fact252, Shared03.fact204, Shared03.fact244, Shared03.fact1004, Shared03.fact1016, Shared03.fact206, Shared03.fact198, Shared03.fact205, Shared03.fact1023, Shared03.fact191, Shared03.fact241, Shared03.fact1055, Shared03.fact229, Shared03.fact219, Shared03.fact1031, Shared03.fact218, Shared03.fact1008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1094 : Core.studyRow (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  Core.mk_realises 7929473 (dec_true Shared03.fact1041) (dec_false Shared03.fact1045) (dec_false Shared03.fact1034) (dec_false Shared03.fact1047) (dec_false Shared03.fact225) (dec_false Shared03.fact251) (dec_false Shared03.fact252) (dec_true Shared03.fact204) (dec_false Shared03.fact244) (dec_true Shared03.fact1004) (dec_true Shared03.fact1016) (dec_true Shared03.fact206) (dec_true Shared03.fact198) (dec_true Shared03.fact205) (dec_true Shared03.fact1023) (dec_true Shared03.fact191) (dec_false Shared03.fact241) (dec_false Shared03.fact1055) (dec_false Shared03.fact229) (dec_true Shared03.fact219) (dec_true Shared03.fact1031) (dec_true Shared03.fact218) (dec_true Shared03.fact1008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1094 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929473 : Nat).testBit i.val) :=
  ⟨(Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)), inferInstance, Shared03.fact217, realises1094⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact965, fact967, fact969, fact971, fact973, fact975, fact977, fact979, fact981, fact983, fact984, fact985, fact987, fact989, fact991, fact992⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact965) (dec_false fact967) (dec_false fact969) (dec_true fact971) (dec_true fact973) (dec_true fact975) (dec_true fact977) (dec_false fact979) (dec_true fact981) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_true fact987) (dec_true fact989) (dec_true fact991) (dec_false fact992)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact994, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1006) (dec_true fact1007) (dec_true fact1008) (dec_true fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_true fact1018)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1019, realises1134⟩
-- 00000000001101000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1148 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1148 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  Core.mk_realises 3681280 (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1043, realises1148⟩
-- 00000000001101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1149 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1149 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  Core.mk_realises 7875584 (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063) (dec_true fact1064) (dec_true fact1065) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1067, realises1149⟩
-- 00000000001101010001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1150 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1150 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  Core.mk_realises 3714048 (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_true fact1089) (dec_false fact1090)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1091, realises1150⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_true fact1112) (dec_true fact1113) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1115, realises1151⟩
-- 00000000001111000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1152 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1152 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  Core.mk_realises 3685376 (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_true fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_true fact1136) (dec_true fact1137) (dec_false fact1138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1139, realises1152⟩
-- 00000000001111000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1153 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1153 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  Core.mk_realises 7879680 (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_true fact1159) (dec_true fact1160) (dec_true fact1161) (dec_true fact1162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1163, realises1153⟩
-- 11101100000010010000000: sum(van-douwen-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1209 : (TopologyByExample.TDSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(T2Space ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (CompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(BaireSpace ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) := ⟨fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1209 : Core.studyRow ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)) = (fun i ↦ (36919 : Nat).testBit i.val) :=
  Core.mk_realises 36919 (dec_true fact1164) (dec_true fact1165) (dec_true fact1166) (dec_false fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1209 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36919 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)), inferInstance, fact1187, realises1209⟩
-- 11001000000110000000000: sum(cofinite-point-countable-branch-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1227 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) ∧ (¬(BaireSpace ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)))) := ⟨fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1227 : Core.studyRow ((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)) = (fun i ↦ (6163 : Nat).testBit i.val) :=
  Core.mk_realises 6163 (dec_true fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6163 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point) ⊕ (Circle)), inferInstance, fact1211, realises1227⟩
-- 11001000000110000000001: sum(cofinite-point-duplicate-countable-branch-space, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1228 : (TopologyByExample.TDSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (T1Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)))) ∧ (BaireSpace ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1228 : Core.studyRow ((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)) = (fun i ↦ (4200467 : Nat).testBit i.val) :=
  Core.mk_realises 4200467 (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200467 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) ⊕ (Circle)), inferInstance, fact1235, realises1228⟩
-- 10001000000110000000110: sum(open-extension(coded-cylinder-space), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1305 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) := ⟨fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1305 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)) = (fun i ↦ (3151889 : Nat).testBit i.val) :=
  Core.mk_realises 3151889 (dec_true fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_true fact1257) (dec_false fact1258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3151889 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)), inferInstance, fact1259, realises1305⟩
-- 10001000000110000000111: sum(open-extension(duplicate-coded-cylinder-space), circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1306 : (TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle))) := ⟨fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1306 : Core.studyRow ((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)) = (fun i ↦ (7346193 : Nat).testBit i.val) :=
  Core.mk_realises 7346193 (dec_true fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346193 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) ⊕ (Circle)), inferInstance, fact1283, realises1306⟩
-- 00001000100110000000110: chen-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1315 : (¬(TopologyByExample.TDSpace TopologyByExample.ChenDcpo)) ∧ (¬(T1Space TopologyByExample.ChenDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.ChenDcpo)) ∧ (¬(T2Space TopologyByExample.ChenDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.ChenDcpo) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.ChenDcpo)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.ChenDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.ChenDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.ChenDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ChenDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ChenDcpo)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ChenDcpo) ∧ (CompactSpace TopologyByExample.ChenDcpo) ∧ (¬(LocallyCompactSpace TopologyByExample.ChenDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.ChenDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.ChenDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ChenDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.ChenDcpo)) ∧ (¬(Finite TopologyByExample.ChenDcpo)) ∧ (¬(Countable TopologyByExample.ChenDcpo)) ∧ (FirstCountableTopology TopologyByExample.ChenDcpo) ∧ (SecondCountableTopology TopologyByExample.ChenDcpo) ∧ (¬(BaireSpace TopologyByExample.ChenDcpo)) := ⟨fact1290, fact1297, fact1301, fact1299, fact1286, fact1303, fact1287, fact1289, fact1284, fact1305, fact1304, fact1302, fact1294, fact1288, fact1306, fact1307, fact1310, fact1312, fact1313, fact1309, fact1298, fact1285, fact1314⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1315 : Core.studyRow (TopologyByExample.ChenDcpo) = (fun i ↦ (3152144 : Nat).testBit i.val) :=
  Core.mk_realises 3152144 (dec_false fact1290) (dec_false fact1297) (dec_false fact1301) (dec_false fact1299) (dec_true fact1286) (dec_false fact1303) (dec_false fact1287) (dec_false fact1289) (dec_true fact1284) (dec_false fact1305) (dec_false fact1304) (dec_true fact1302) (dec_true fact1294) (dec_false fact1288) (dec_false fact1306) (dec_false fact1307) (dec_false fact1310) (dec_false fact1312) (dec_false fact1313) (dec_false fact1309) (dec_true fact1298) (dec_true fact1285) (dec_false fact1314)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3152144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ChenDcpo), inferInstance, fact1308, realises1315⟩
-- 00001000100100000000110: sum(chen-dcpo, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1348 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (¬(Countable ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.ChenDcpo) ⊕ (ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ChenDcpo) ⊕ (ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.ChenDcpo) ⊕ (ℕ)))) := ⟨fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1348 : Core.studyRow ((TopologyByExample.ChenDcpo) ⊕ (ℕ)) = (fun i ↦ (3148048 : Nat).testBit i.val) :=
  Core.mk_realises 3148048 (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_true fact1335) (dec_true fact1336) (dec_false fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3148048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ChenDcpo) ⊕ (ℕ)), inferInstance, fact1338, realises1348⟩
-- 00001000100100000000100: sum(chen-dcpo, discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(BaireSpace ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1349 : Core.studyRow ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (1050896 : Nat).testBit i.val) :=
  Core.mk_realises 1050896 (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_false fact1360) (dec_false fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1362, realises1349⟩
-- 00001000100110000000100: open-extension(sum(chen-dcpo, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1350 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))))) := ⟨fact1363, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1350 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (1054992 : Nat).testBit i.val) :=
  Core.mk_realises 1054992 (dec_false fact1363) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1350 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1388, realises1350⟩
-- 00001000100110000000111: closed-extension(chen-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1351 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) := ⟨fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1351 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) = (fun i ↦ (7346448 : Nat).testBit i.val) :=
  Core.mk_realises 7346448 (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_true fact1410) (dec_true fact1411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1351 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346448 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)), inferInstance, fact1412, realises1351⟩
-- 00001000100100000000111: sum(closed-extension(chen-dcpo), discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1352 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ))) := ⟨fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1352 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) = (fun i ↦ (7342352 : Nat).testBit i.val) :=
  Core.mk_realises 7342352 (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1352 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)), inferInstance, fact1436, realises1352⟩
-- 00001000100100000000101: sum(closed-extension(chen-dcpo), discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1353 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) := ⟨fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1353 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) = (fun i ↦ (5245200 : Nat).testBit i.val) :=
  Core.mk_realises 5245200 (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1353 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5245200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)), inferInstance, fact1460, realises1353⟩
-- 00001000100110000000101: open-extension(sum(closed-extension(chen-dcpo), discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)))) := ⟨fact1461, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) = (fun i ↦ (5249296 : Nat).testBit i.val) :=
  Core.mk_realises 5249296 (dec_false fact1461) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_true fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))), inferInstance, fact1486, realises1354⟩
-- 11101100000010010000001: alexandroff-duplicate(sum(van-douwen-space, circle))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1359 : (TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (T1Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(T2Space (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (CompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(Finite (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(Countable (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))))) ∧ (BaireSpace (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle)))) := ⟨fact1488, fact1487, fact1489, fact1490, fact1491, fact1492, fact1493, fact1495, fact1496, fact1498, fact1500, fact1501, fact1502, fact1499, fact1497, fact1503, fact1504, fact1507, fact1508, fact1509, fact1494, fact1510, fact1511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1359 : Core.studyRow (TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))) = (fun i ↦ (4231223 : Nat).testBit i.val) :=
  Core.mk_realises 4231223 (dec_true fact1488) (dec_true fact1487) (dec_true fact1489) (dec_false fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1495) (dec_false fact1496) (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1499) (dec_false fact1497) (dec_true fact1503) (dec_false fact1504) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1494) (dec_false fact1510) (dec_true fact1511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1359 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231223 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.AlexandroffDuplicate ((TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) ⊕ (Circle))), inferInstance, fact1512, realises1359⟩
-- 00000000100100000000000: sum(sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott)), chen-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1369 : (¬(TopologyByExample.TDSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(T1Space (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(T2Space (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo))) ∧ (¬(CompactSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(PrespectralSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(Finite (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(Countable (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(BaireSpace (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)))) := ⟨fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1369 : Core.studyRow (((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)) = (fun i ↦ (2304 : Nat).testBit i.val) :=
  Core.mk_realises 2304 (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1369 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2304 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ⊕ (TopologyByExample.ChenDcpo)), inferInstance, fact1536, realises1369⟩
-- 00000000100100000000001: sum(sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))), closed-extension(chen-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1370 : (¬(TopologyByExample.TDSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(T1Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.KCSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(T2Space ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.DSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.SoberSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(AlexandrovDiscrete ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (TopologyByExample.ScottTopologySpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.BSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.CSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (TopologyByExample.CoreCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(CompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(LocallyCompactSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(PrespectralSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(ZeroDimensionalSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(Finite ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(Countable ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(FirstCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(SecondCountableTopology ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (BaireSpace ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) := ⟨fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1370 : Core.studyRow ((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) = (fun i ↦ (4196608 : Nat).testBit i.val) :=
  Core.mk_realises 4196608 (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_true fact1559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196608 : Nat).testBit i.val) :=
  ⟨((((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))), inferInstance, fact1560, realises1370⟩
-- 00000000100100000000100: sum(sum(chen-dcpo, discrete-reals), real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1371 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1371 : Core.studyRow (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1050880 : Nat).testBit i.val) :=
  Core.mk_realises 1050880 (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1570) (dec_false fact1571) (dec_true fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1050880 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact1584, realises1371⟩
-- 00000000100100000000101: sum(sum(closed-extension(chen-dcpo), discrete-reals), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1372 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1372 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5245184 : Nat).testBit i.val) :=
  Core.mk_realises 5245184 (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_true fact1607)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5245184 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1608, realises1372⟩
-- 00000000100100000000110: sum(sum(chen-dcpo, discrete-naturals), real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1373 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1373 : Core.studyRow (((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3148032 : Nat).testBit i.val) :=
  Core.mk_realises 3148032 (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true fact1629) (dec_true fact1630) (dec_false fact1631)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3148032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ChenDcpo) ⊕ (ℕ)) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact1632, realises1373⟩
-- 00000000100100000000111: sum(sum(closed-extension(chen-dcpo), discrete-naturals), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1374 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1374 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7342336 : Nat).testBit i.val) :=
  Core.mk_realises 7342336 (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7342336 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (ℕ)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1656, realises1374⟩
-- 00000000100110000000000: sum(open-extension(sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott))), chen-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1379 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)))) := ⟨fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1379 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)) = (fun i ↦ (6400 : Nat).testBit i.val) :=
  Core.mk_realises 6400 (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_true fact1668) (dec_true fact1669) (dec_false fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_false fact1679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ⊕ (TopologyByExample.ChenDcpo)), inferInstance, fact1680, realises1379⟩
-- 00000000100110000000001: sum(sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))), closed-extension(chen-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1380 : (¬(TopologyByExample.TDSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(T1Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(T2Space (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (CompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(PrespectralSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(Finite (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(Countable (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))))) ∧ (BaireSpace (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)))) := ⟨fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1380 : Core.studyRow (((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))) = (fun i ↦ (4200704 : Nat).testBit i.val) :=
  Core.mk_realises 4200704 (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_true fact1692) (dec_true fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_true fact1703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200704 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo))), inferInstance, fact1704, realises1380⟩
-- 00000000100110000000100: sum(open-extension(sum(chen-dcpo, discrete-reals)), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1381 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1381 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1054976 : Nat).testBit i.val) :=
  Core.mk_realises 1054976 (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_false fact1714) (dec_false fact1715) (dec_true fact1716) (dec_true fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_true fact1725) (dec_false fact1726) (dec_false fact1727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1054976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1728, realises1381⟩
-- 00000000100110000000101: sum(open-extension(sum(closed-extension(chen-dcpo), discrete-reals)), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1382 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1382 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (5249280 : Nat).testBit i.val) :=
  Core.mk_realises 5249280 (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_false fact1738) (dec_false fact1739) (dec_true fact1740) (dec_true fact1741) (dec_false fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true fact1749) (dec_false fact1750) (dec_true fact1751)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5249280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1752, realises1382⟩
-- 00000000100110000000110: sum(chen-dcpo, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1383 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1383 : Core.studyRow ((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3152128 : Nat).testBit i.val) :=
  Core.mk_realises 3152128 (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761) (dec_false fact1762) (dec_false fact1763) (dec_true fact1764) (dec_true fact1765) (dec_false fact1766) (dec_false fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true fact1773) (dec_true fact1774) (dec_false fact1775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3152128 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ChenDcpo) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1776, realises1383⟩
-- 00000000100110000000111: sum(closed-extension(chen-dcpo), nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1384 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1384 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7346432 : Nat).testBit i.val) :=
  Core.mk_realises 7346432 (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1786) (dec_false fact1787) (dec_true fact1788) (dec_true fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_true fact1797) (dec_true fact1798) (dec_true fact1799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1384 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7346432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1800, realises1384⟩
-- 00001000100100000000000: sum(sum(chen-dcpo, discrete-reals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1396 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1396 : Core.studyRow (((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (2320 : Nat).testBit i.val) :=
  Core.mk_realises 2320 (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_true fact1809) (dec_false fact1810) (dec_false fact1811) (dec_true fact1812) (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1396 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2320 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1824, realises1396⟩
-- 00001000100100000000001: sum(sum(closed-extension(chen-dcpo), discrete-reals), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1397 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1397 : Core.studyRow (((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4196624 : Nat).testBit i.val) :=
  Core.mk_realises 4196624 (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_false fact1830) (dec_false fact1831) (dec_false fact1832) (dec_true fact1833) (dec_false fact1834) (dec_false fact1835) (dec_true fact1836) (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_true fact1847)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1397 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ)) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1848, realises1397⟩
-- 00001000100110000000000: sum(open-extension(sum(chen-dcpo, discrete-reals)), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1398 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1398 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (6416 : Nat).testBit i.val) :=
  Core.mk_realises 6416 (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_true fact1853) (dec_false fact1854) (dec_false fact1855) (dec_false fact1856) (dec_true fact1857) (dec_false fact1858) (dec_false fact1859) (dec_true fact1860) (dec_true fact1861) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_false fact1871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1398 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (6416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.ChenDcpo) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1872, realises1398⟩
-- 00001000100110000000001: sum(open-extension(sum(closed-extension(chen-dcpo), discrete-reals)), omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1399 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883, fact1884, fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1399 : Core.studyRow ((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4200720 : Nat).testBit i.val) :=
  Core.mk_realises 4200720 (dec_false fact1873) (dec_false fact1874) (dec_false fact1875) (dec_false fact1876) (dec_true fact1877) (dec_false fact1878) (dec_false fact1879) (dec_false fact1880) (dec_true fact1881) (dec_false fact1882) (dec_false fact1883) (dec_true fact1884) (dec_true fact1885) (dec_false fact1886) (dec_false fact1887) (dec_false fact1888) (dec_false fact1889) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_false fact1893) (dec_false fact1894) (dec_true fact1895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1399 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4200720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ((TopologyByExample.ClosedExtension (TopologyByExample.ChenDcpo)) ⊕ (WithDiscreteTopology ℝ))) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1896, realises1399⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
