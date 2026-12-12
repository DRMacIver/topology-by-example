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
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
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
private noncomputable abbrev sp0 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp1 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp4 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp5 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp6 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp21 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp24 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp34 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp35 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp38 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp41 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp43 := (ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp45 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp46 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp47 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp49 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp51 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp52 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp54 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp56 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp58 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp59 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp60 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp62 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp65 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp66 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp67 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp68 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp69 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp70 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp71 := (TopologyByExample.Telophase) × (ℚ)
private noncomputable abbrev sp72 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp73 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp74 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp44) :=
  propLogic30 _ _ _ Shared03.fact1085 Shared02.fact1427 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp44)) :=
  propLogic28 _ _ _ Shared02.fact1435 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact964 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp44)) :=
  propLogic28 _ _ _ Shared00.fact983 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp44) :=
  propLogic30 _ _ _ Shared03.fact1078 Shared02.fact1424 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact984 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact970 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ _ Shared00.fact944 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact968 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact945 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact947 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp44)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp44)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact949 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact967 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact987 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp44)) :=
  propLogic28 _ _ _ Shared00.fact961 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : Countable (sp44) :=
  propLogic30 _ _ _ Shared03.fact887 Shared00.fact958 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp44)) :=
  propLogic28 _ _ _ Shared00.fact962 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp44)) :=
  propLogic28 _ _ _ Shared00.fact969 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp44)) :=
  propLogic28 _ _ _ Shared00.fact946 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp44) :=
  propLogic30 _ _ _ Shared03.fact923 Shared02.fact1429 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp43) :=
  propLogic30 _ _ _ Shared03.fact1085 Shared01.fact734 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(T1Space (sp43)) :=
  propLogic28 _ _ _ Shared01.fact735 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic28 _ _ _ Shared01.fact732 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(T2Space (sp43)) :=
  propLogic28 _ _ _ Shared01.fact738 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact191 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact236 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact221 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ _ Shared03.fact152 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact213 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact155 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact159 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(CompactSpace (sp43)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp43)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic30 _ _ _ Shared01.fact1062 Shared01.fact726 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic26 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic28 _ _ _ Shared01.fact741 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(Finite (sp43)) :=
  propLogic28 _ _ _ Shared03.fact195 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : Countable (sp43) :=
  propLogic30 _ _ _ Shared03.fact887 Shared03.fact187 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp43)) :=
  propLogic28 _ _ _ Shared03.fact198 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp43)) :=
  propLogic28 _ _ _ Shared03.fact216 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(BaireSpace (sp43)) :=
  propLogic28 _ _ _ Shared01.fact723 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : T0Space (sp43) :=
  propLogic30 _ _ _ Shared03.fact923 Shared03.fact231 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp72) :=
  propLogic13 _ _ Shared03.fact1085 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact49 : TopologyByExample.TDSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact265 fact48 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact50 : ¬(T1Space (sp45)) :=
  propLogic27 _ _ _ Shared03.fact266 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact258 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact52 : ¬(T2Space (sp45)) :=
  propLogic27 _ _ _ Shared03.fact267 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact53 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact252 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact257 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact55 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact264 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact56 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic11 _ _ Shared01.fact1054 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact57 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic31 _ _ _ fact56 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact58 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact253 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact59 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic11 _ _ Shared01.fact1056 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ _ fact59 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact61 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic11 _ _ Shared01.fact1055 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ _ fact61 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic11 _ _ Shared03.fact904 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact64 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic31 _ _ _ fact63 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact65 : CompactSpace (sp72) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact66 : CompactSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact246 fact65 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact67 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic11 _ _ Shared03.fact892 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact68 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic31 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact69 : ¬(PrespectralSpace (sp72)) :=
  propLogic11 _ _ Shared01.fact1064 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact70 : ¬(PrespectralSpace (sp45)) :=
  propLogic31 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact71 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic13 _ _ Shared01.fact1062 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact72 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic72 _ _ _ Shared03.fact245 fact71 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic11 _ _ Shared02.fact519 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic27 _ _ _ Shared03.fact268 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact76 : ¬(Finite (sp45)) :=
  propLogic27 _ _ _ Shared03.fact254 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact77 : ¬(Countable (sp45)) :=
  propLogic27 _ _ _ Shared03.fact251 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact78 : FirstCountableTopology (sp72) :=
  propLogic13 _ _ Shared03.fact1140 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact79 : FirstCountableTopology (sp45) :=
  propLogic72 _ _ _ Shared03.fact255 fact78 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact80 : ¬(SecondCountableTopology (sp45)) :=
  propLogic27 _ _ _ Shared03.fact263 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact81 : ¬(BaireSpace (sp72)) :=
  propLogic11 _ _ Shared03.fact893 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact82 : ¬(BaireSpace (sp45)) :=
  propLogic31 _ _ _ fact81 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact83 : T0Space (sp72) :=
  propLogic13 _ _ Shared03.fact923 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact84 : T0Space (sp45) :=
  propLogic72 _ _ _ Shared03.fact256 fact83 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp72)))
private theorem fact85 : TopologyByExample.TDSpace (sp74) :=
  propLogic74 _ _ _ Shared03.fact1085 Shared01.fact433 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact86 : T1Space (sp74) :=
  propLogic74 _ _ _ Shared03.fact908 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact87 : T2Space (sp74) :=
  propLogic74 _ _ _ Shared03.fact890 Shared03.fact945 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact88 : TopologyByExample.KCSpace (sp74) :=
  propLogic5 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp74)))
private theorem fact89 : TopologyByExample.DSpace (sp74) :=
  propLogic74 _ _ _ Shared03.fact1078 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact90 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic74 _ _ _ Shared03.fact1094 Shared03.fact947 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact91 : TopologyByExample.SoberSpace (sp74) :=
  propLogic74 _ _ _ Shared03.fact903 Shared03.fact982 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition92 : Nonempty ℚ := by
  have h186 : Nonempty ℚ := inferInstance
  exact h186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition93 : Nonempty (WithDiscreteTopology ℝ) := by
  have h189 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h189
  have h190 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h189
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h190
  have h188 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h189
    let h_infinite := h190
    exact (inferInstance))
  exact h188
private theorem fact94 : ¬(AlexandrovDiscrete (sp74)) :=
  have _h187 : Nonempty ℚ := condition92
  have _h191 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic88 _ _ _ Shared01.fact1054 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  have _h194 : Nonempty ℚ := condition92
  have _h195 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic143 _ _ _ _ _ Shared01.fact1076 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact96 : ¬(TopologyByExample.BSpace (sp74)) :=
  have _h198 : Nonempty ℚ := condition92
  have _h199 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic88 _ _ _ Shared01.fact1056 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact97 : ¬(TopologyByExample.CSpace (sp74)) :=
  have _h202 : Nonempty ℚ := condition92
  have _h203 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic88 _ _ _ Shared01.fact1055 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact98 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  have _h206 : Nonempty ℚ := condition92
  have _h207 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic88 _ _ _ Shared03.fact904 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact99 : ¬(CompactSpace (sp74)) :=
  have _h210 : Nonempty ℚ := condition92
  have _h211 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic144 _ _ _ Shared03.fact955 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact100 : ¬(LocallyCompactSpace (sp74)) :=
  have _h214 : Nonempty ℚ := condition92
  have _h215 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic145 _ _ _ Shared03.fact892 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact101 : ¬(PrespectralSpace (sp74)) :=
  have _h218 : Nonempty ℚ := condition92
  have _h219 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic88 _ _ _ Shared01.fact1064 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact102 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic5 _ _ fact88 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp74)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  have _h224 : Nonempty ℚ := condition92
  have _h225 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic144 _ _ _ Shared03.fact975 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact104 : ZeroDimensionalSpace (sp74) :=
  propLogic74 _ _ _ Shared01.fact1080 Shared03.fact936 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact105 : ¬(Finite (sp74)) :=
  have _h230 : Nonempty ℚ := condition92
  have _h231 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic144 _ _ _ Shared03.fact954 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact106 : ¬(Countable (sp74)) :=
  have _h234 : Nonempty ℚ := condition92
  have _h235 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic144 _ _ _ Shared03.fact962 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact107 : FirstCountableTopology (sp74) :=
  propLogic74 _ _ _ Shared03.fact1140 Shared03.fact970 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact108 : ¬(SecondCountableTopology (sp74)) :=
  have _h240 : Nonempty ℚ := condition92
  propLogic17 _ _ Shared03.fact979 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact109 : ¬(BaireSpace (sp74)) :=
  have _h243 : Nonempty ℚ := condition92
  have _h244 : Nonempty (WithDiscreteTopology ℝ) := condition93
  propLogic146 _ _ _ _ _ _ _ Shared03.fact893 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact110 : T0Space (sp74) :=
  propLogic74 _ _ _ Shared03.fact923 Shared03.fact984 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact111 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1032 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp50)))
private theorem fact112 : ¬(T1Space (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1035 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp50)))
private theorem fact113 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1025 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact114 : ¬(T2Space (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1037 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp50)))
private theorem fact115 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1020 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1038 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp50)))
private theorem fact117 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1030 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition118 : Nonempty TopologyByExample.RealScottSpace := by
  have h264 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h266 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h266
private theorem fact120 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h265 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h267 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact531 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic28 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp50)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h272 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h273 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic23 _ _ _ _ _ Shared03.fact573 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic28 _ _ _ fact122 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp50)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h278 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h279 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact537 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic28 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h284 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h285 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact536 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic28 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact128 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact129 : ¬(CompactSpace (sp50)) :=
  have _h292 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h293 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic21 _ _ _ Shared03.fact1124 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact130 : ¬(CompactSpace (sp47)) :=
  propLogic28 _ _ _ fact129 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact131 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact132 : ¬(PrespectralSpace (sp50)) :=
  have _h300 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h301 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic21 _ _ _ Shared03.fact1119 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact133 : ¬(PrespectralSpace (sp47)) :=
  propLogic28 _ _ _ fact132 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp50)))
private theorem fact134 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1014 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp50)))
private theorem fact135 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h308 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h309 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact570 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact136 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic28 _ _ _ fact135 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp50)))
private theorem fact137 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h314 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h315 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact529 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic28 _ _ _ fact137 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp50)))
private theorem fact139 : ¬(Finite (sp50)) :=
  have _h320 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h321 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact559 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact140 : ¬(Finite (sp47)) :=
  propLogic28 _ _ _ fact139 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp50)))
private theorem fact141 : ¬(Countable (sp50)) :=
  have _h326 : Nonempty TopologyByExample.RealScottSpace := condition118
  have _h327 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  propLogic16 _ _ _ Shared03.fact552 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact142 : ¬(Countable (sp47)) :=
  propLogic28 _ _ _ fact141 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact143 : FirstCountableTopology (sp47) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared00.fact1023 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact144 : SecondCountableTopology (sp50) :=
  propLogic20 _ _ _ Shared03.fact1116 Shared03.fact564 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact145 : SecondCountableTopology (sp47) :=
  propLogic30 _ _ _ Shared03.fact1141 fact144 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact146 : ¬(BaireSpace (sp47)) :=
  propLogic28 _ _ _ Shared00.fact1013 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp50)))
private theorem fact147 : T0Space (sp47) :=
  propLogic30 _ _ _ Shared03.fact923 Shared00.fact1033 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp50)))
private theorem fact148 : TopologyByExample.TDSpace (sp56) :=
  propLogic30 _ _ _ Shared03.fact1085 Shared00.fact1072 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(T1Space (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1075 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1061 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1077 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1053 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1078 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1070 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1041 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1065 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact157 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1042 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact158 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1046 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact160 : ¬(CompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(PrespectralSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1050 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1047 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1063 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1081 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(Finite (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1055 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact167 : ¬(Countable (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1052 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : FirstCountableTopology (sp56) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared00.fact1059 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact169 : SecondCountableTopology (sp56) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared00.fact1067 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(BaireSpace (sp56)) :=
  propLogic28 _ _ _ Shared00.fact1044 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact171 : T0Space (sp56) :=
  propLogic30 _ _ _ Shared03.fact923 Shared00.fact1073 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact749 («conditional_rule.sum-t-d» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact173 : ¬(T1Space (sp38)) :=
  propLogic16 _ _ _ Shared03.fact751 («conditional_rule.sum-t1» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact175 : ¬(T2Space (sp38)) :=
  propLogic16 _ _ _ Shared03.fact753 («conditional_rule.sum-t2» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact176 : TopologyByExample.DSpace (sp71) :=
  propLogic29 _ _ _ Shared03.fact1018 Shared03.fact1078 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact177 : TopologyByExample.DSpace (sp38) :=
  propLogic73 _ _ _ fact176 Shared03.fact736 («conditional_rule.sum-d-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact178 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact754 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact179 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact180 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic16 _ _ _ Shared03.fact719 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact181 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact746 («conditional_rule.sum-scott» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact183 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact724 («conditional_rule.sum-c-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition184 : Nonempty TopologyByExample.Telophase := by
  have h414 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h414
private theorem fact185 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  have _h415 : Nonempty TopologyByExample.Telophase := condition184
  have _h416 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared03.fact904 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact186 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic21 _ _ _ fact185 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact187 : ¬(CompactSpace (sp71)) :=
  have _h421 : Nonempty TopologyByExample.Telophase := condition184
  have _h422 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared02.fact518 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact188 : ¬(CompactSpace (sp38)) :=
  propLogic21 _ _ _ fact187 («conditional_rule.sum-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : ¬(LocallyCompactSpace (sp71)) :=
  have _h427 : Nonempty TopologyByExample.Telophase := condition184
  have _h428 : Nonempty ℚ := condition92
  propLogic92 _ _ _ Shared03.fact892 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact190 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic21 _ _ _ fact189 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(PrespectralSpace (sp71)) :=
  have _h433 : Nonempty TopologyByExample.Telophase := condition184
  have _h434 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1064 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact192 : ¬(PrespectralSpace (sp38)) :=
  propLogic21 _ _ _ fact191 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(TopologyByExample.CoherentSpace (sp71)) :=
  have _h439 : Nonempty TopologyByExample.Telophase := condition184
  have _h440 : Nonempty ℚ := condition92
  propLogic68 _ _ _ _ _ Shared03.fact1003 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact194 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic21 _ _ _ fact193 («conditional_rule.sum-coherent» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h445 : Nonempty TopologyByExample.Telophase := condition184
  have _h446 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared02.fact519 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact196 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic21 _ _ _ fact195 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact757 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : ¬(Finite (sp38)) :=
  propLogic16 _ _ _ Shared03.fact740 («conditional_rule.sum-finite» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(Countable (sp71)) :=
  have _h455 : Nonempty TopologyByExample.Telophase := condition184
  have _h456 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared03.fact1015 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact200 : ¬(Countable (sp38)) :=
  propLogic21 _ _ _ fact199 («conditional_rule.sum-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact201 : FirstCountableTopology (sp71) :=
  propLogic29 _ _ _ Shared03.fact1050 Shared03.fact1140 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact202 : FirstCountableTopology (sp38) :=
  propLogic73 _ _ _ fact201 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact203 : SecondCountableTopology (sp71) :=
  propLogic29 _ _ _ Shared03.fact1049 Shared03.fact1141 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact204 : SecondCountableTopology (sp38) :=
  propLogic73 _ _ _ fact203 Shared03.fact747 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact205 : ¬(BaireSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact723 («conditional_rule.sum-baire» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact206 : T0Space (sp71) :=
  propLogic29 _ _ _ Shared03.fact1031 Shared03.fact923 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact207 : T0Space (sp38) :=
  propLogic73 _ _ _ fact206 Shared03.fact750 («conditional_rule.sum-t0» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact208 : TopologyByExample.TDSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact1085 Shared03.fact585 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact209 : ¬(T1Space (sp34)) :=
  propLogic16 _ _ _ Shared03.fact590 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact569 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact211 : ¬(T2Space (sp34)) :=
  propLogic16 _ _ _ Shared03.fact591 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact212 : TopologyByExample.DSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact1078 Shared03.fact558 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact213 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact581 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact215 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic16 _ _ _ Shared03.fact535 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact575 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact539 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact548 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic21 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact220 : ¬(CompactSpace (sp34)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact221 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic21 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact222 : ¬(PrespectralSpace (sp34)) :=
  propLogic21 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact223 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact551 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact572 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact594 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact226 : ¬(Finite (sp34)) :=
  propLogic16 _ _ _ Shared03.fact561 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact227 : ¬(Countable (sp34)) :=
  propLogic16 _ _ _ Shared03.fact554 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact228 : FirstCountableTopology (sp34) :=
  propLogic73 _ _ _ Shared03.fact1140 Shared03.fact567 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact229 : SecondCountableTopology (sp34) :=
  propLogic73 _ _ _ Shared03.fact1141 Shared03.fact577 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact230 : ¬(BaireSpace (sp34)) :=
  propLogic16 _ _ _ Shared03.fact546 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact231 : T0Space (sp34) :=
  propLogic73 _ _ _ Shared03.fact923 Shared03.fact589 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact232 : TopologyByExample.TDSpace (sp58) :=
  propLogic30 _ _ _ Shared03.fact1085 Shared03.fact584 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : T1Space (sp58) :=
  propLogic30 _ _ _ Shared03.fact908 Shared02.fact803 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic28 _ _ _ Shared02.fact789 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : ¬(T2Space (sp58)) :=
  propLogic28 _ _ _ Shared02.fact805 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : TopologyByExample.DSpace (sp58) :=
  propLogic30 _ _ _ Shared03.fact1078 Shared03.fact557 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact592 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact580 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic28 _ _ _ Shared03.fact534 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact574 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact538 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact547 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(CompactSpace (sp58)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(PrespectralSpace (sp58)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact247 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact550 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact571 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic28 _ _ _ Shared02.fact807 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact250 : ¬(Finite (sp58)) :=
  propLogic28 _ _ _ Shared03.fact560 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact251 : ¬(Countable (sp58)) :=
  propLogic28 _ _ _ Shared03.fact553 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : FirstCountableTopology (sp58) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared03.fact566 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact253 : SecondCountableTopology (sp58) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared03.fact576 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : ¬(BaireSpace (sp58)) :=
  propLogic28 _ _ _ Shared03.fact545 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : T0Space (sp58) :=
  propLogic30 _ _ _ Shared03.fact923 Shared03.fact588 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact256 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1060 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(T1Space (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1062 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1063 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : TopologyByExample.DSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact1078 Shared03.fact1047 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact1094 Shared03.fact1065 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : TopologyByExample.SoberSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact903 Shared03.fact1059 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1034 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1056 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1036 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1041 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(CompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(PrespectralSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1044 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1042 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1054 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1066 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1048 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(Countable (sp52)) :=
  propLogic28 _ _ _ Shared03.fact1046 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : FirstCountableTopology (sp52) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared03.fact1051 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : SecondCountableTopology (sp52) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared03.fact1057 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : ¬(BaireSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact893 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : T0Space (sp52) :=
  propLogic30 _ _ _ Shared03.fact923 Shared03.fact1061 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : TopologyByExample.TDSpace (sp71) :=
  propLogic29 _ _ _ Shared03.fact1028 Shared03.fact1085 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact281 : T1Space (sp71) :=
  propLogic29 _ _ _ Shared03.fact1017 Shared03.fact908 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp71)) :=
  have _h622 : Nonempty TopologyByExample.Telophase := condition184
  have _h623 : Nonempty ℚ := condition92
  propLogic57 _ _ _ Shared00.fact1553 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact283 : ¬(T2Space (sp71)) :=
  have _h626 : Nonempty TopologyByExample.Telophase := condition184
  have _h627 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared00.fact1555 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact284 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic29 _ _ _ Shared03.fact1064 Shared03.fact1094 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact285 : TopologyByExample.SoberSpace (sp71) :=
  propLogic29 _ _ _ Shared03.fact1058 Shared03.fact903 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact286 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h634 : Nonempty TopologyByExample.Telophase := condition184
  have _h635 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1054 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact287 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h638 : Nonempty TopologyByExample.Telophase := condition184
  have _h639 : Nonempty ℚ := condition92
  propLogic93 _ _ _ _ _ Shared01.fact1076 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact288 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h642 : Nonempty TopologyByExample.Telophase := condition184
  have _h643 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1056 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact289 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h646 : Nonempty TopologyByExample.Telophase := condition184
  have _h647 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1055 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact290 : ¬(ZeroDimensionalSpace (sp71)) :=
  have _h650 : Nonempty TopologyByExample.Telophase := condition184
  have _h651 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared00.fact1557 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact291 : ¬(Finite (sp71)) :=
  have _h654 : Nonempty TopologyByExample.Telophase := condition184
  have _h655 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared02.fact516 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact292 : ¬(BaireSpace (sp71)) :=
  have _h658 : Nonempty TopologyByExample.Telophase := condition184
  have _h659 : Nonempty ℚ := condition92
  propLogic107 _ _ _ _ _ _ _ Shared03.fact893 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact293 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic18 _ _ fact111 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition294 : Nonempty (sp47) := by
  have h665 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h665
  have h664 : Nonempty (sp47) := inferInstance
  exact h664
private theorem fact295 : ¬(T1Space (sp22)) :=
  have _h666 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h669 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact297 : ¬(T2Space (sp22)) :=
  have _h672 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact298 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic18 _ _ fact115 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact299 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic18 _ _ fact116 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic18 _ _ fact117 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic18 _ _ fact121 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact302 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic18 _ _ fact123 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ fact125 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ fact127 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact305 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic18 _ _ fact128 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact306 : CompactSpace (sp22) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact307 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic18 _ _ fact131 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact308 : ¬(PrespectralSpace (sp22)) :=
  propLogic18 _ _ fact133 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact309 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic18 _ _ fact134 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic18 _ _ fact136 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h701 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact312 : ¬(Finite (sp22)) :=
  propLogic18 _ _ fact140 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact313 : ¬(Countable (sp22)) :=
  propLogic18 _ _ fact142 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact314 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact143 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact315 : SecondCountableTopology (sp22) :=
  propLogic6 _ _ fact145 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact316 : ¬(BaireSpace (sp22)) :=
  propLogic18 _ _ fact146 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact317 : T0Space (sp22) :=
  propLogic6 _ _ fact147 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact318 : TopologyByExample.TDSpace (sp33) :=
  propLogic6 _ _ fact148 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty (sp56) := by
  have h719 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h719
  have h718 : Nonempty (sp56) := inferInstance
  exact h718
private theorem fact320 : ¬(T1Space (sp33)) :=
  have _h720 : Nonempty (sp56) := condition319
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact321 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h723 : Nonempty (sp56) := condition319
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact322 : ¬(T2Space (sp33)) :=
  have _h726 : Nonempty (sp56) := condition319
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact323 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic18 _ _ fact152 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact324 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic18 _ _ fact153 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact325 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic18 _ _ fact154 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic18 _ _ fact155 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic18 _ _ fact156 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact328 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic18 _ _ fact157 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact329 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic18 _ _ fact158 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact330 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic18 _ _ fact159 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact331 : CompactSpace (sp33) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact332 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic18 _ _ fact161 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact333 : ¬(PrespectralSpace (sp33)) :=
  propLogic18 _ _ fact162 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact334 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic18 _ _ fact163 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact335 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic18 _ _ fact164 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact336 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h755 : Nonempty (sp56) := condition319
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact337 : ¬(Finite (sp33)) :=
  propLogic18 _ _ fact166 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact338 : ¬(Countable (sp33)) :=
  propLogic18 _ _ fact167 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact339 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ fact168 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact340 : SecondCountableTopology (sp33) :=
  propLogic6 _ _ fact169 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact341 : ¬(BaireSpace (sp33)) :=
  propLogic18 _ _ fact170 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact342 : T0Space (sp33) :=
  propLogic6 _ _ fact171 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact343 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic18 _ _ fact172 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition344 : Nonempty (sp71) := by
  have h774 : Nonempty TopologyByExample.Telophase := condition184
  let : Nonempty TopologyByExample.Telophase := h774
  have h775 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h775
  have h773 : Nonempty (sp71) := inferInstance
  exact h773
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition345 : Nonempty (sp38) := by
  have h776 : Nonempty (sp71) := condition344
  let : Nonempty (sp71) := h776
  have h772 : Nonempty (sp38) := inferInstance
  exact h772
private theorem fact346 : ¬(T1Space (sp15)) :=
  have _h777 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact347 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h780 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact348 : ¬(T2Space (sp15)) :=
  have _h783 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact349 : TopologyByExample.DSpace (sp15) :=
  propLogic6 _ _ fact177 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact350 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic18 _ _ fact178 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact351 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic18 _ _ fact179 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic18 _ _ fact180 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic18 _ _ fact181 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact354 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic18 _ _ fact182 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact355 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic18 _ _ fact183 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact356 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic18 _ _ fact186 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact357 : CompactSpace (sp15) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact358 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic18 _ _ fact190 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact359 : ¬(PrespectralSpace (sp15)) :=
  propLogic18 _ _ fact192 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact360 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic18 _ _ fact194 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact361 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic18 _ _ fact196 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact362 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h812 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact363 : ¬(Finite (sp15)) :=
  propLogic18 _ _ fact198 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact364 : ¬(Countable (sp15)) :=
  propLogic18 _ _ fact200 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact365 : FirstCountableTopology (sp15) :=
  propLogic6 _ _ fact202 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact366 : SecondCountableTopology (sp15) :=
  propLogic6 _ _ fact204 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact367 : ¬(BaireSpace (sp15)) :=
  propLogic18 _ _ fact205 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact368 : T0Space (sp15) :=
  propLogic6 _ _ fact207 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact369 : TopologyByExample.TDSpace (sp61) :=
  propLogic6 _ _ fact280 («conditional_rule.open-extension-t-d» (X := (sp71)))
private theorem fact370 : TopologyByExample.TDSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact582 fact369 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact371 : ¬(T1Space (sp61)) :=
  have _h832 : Nonempty (sp71) := condition344
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact372 : ¬(T1Space (sp41)) :=
  propLogic31 _ _ _ fact371 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact373 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact742 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact374 : ¬(T2Space (sp41)) :=
  propLogic27 _ _ _ Shared03.fact752 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact375 : TopologyByExample.DSpace (sp61) :=
  propLogic6 _ _ fact176 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact376 : TopologyByExample.DSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact555 fact375 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact578 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact378 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact579 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact379 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic27 _ _ _ Shared03.fact718 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact745 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact381 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact721 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact382 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact720 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic18 _ _ fact185 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact384 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic31 _ _ _ fact383 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact385 : CompactSpace (sp61) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact386 : CompactSpace (sp41) :=
  propLogic72 _ _ _ Shared03.fact728 fact385 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact387 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic18 _ _ fact189 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact388 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic31 _ _ _ fact387 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact389 : ¬(PrespectralSpace (sp61)) :=
  propLogic18 _ _ fact191 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact390 : ¬(PrespectralSpace (sp41)) :=
  propLogic31 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact391 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic18 _ _ fact193 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact392 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic31 _ _ _ fact391 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic18 _ _ fact195 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic31 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact756 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact396 : ¬(Finite (sp41)) :=
  propLogic27 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact397 : ¬(Countable (sp61)) :=
  propLogic18 _ _ fact199 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact398 : ¬(Countable (sp41)) :=
  propLogic31 _ _ _ fact397 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact399 : FirstCountableTopology (sp61) :=
  propLogic6 _ _ fact201 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact400 : FirstCountableTopology (sp41) :=
  propLogic72 _ _ _ Shared03.fact563 fact399 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact401 : SecondCountableTopology (sp61) :=
  propLogic6 _ _ fact203 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact402 : SecondCountableTopology (sp41) :=
  propLogic72 _ _ _ Shared03.fact562 fact401 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact403 : ¬(BaireSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact404 : T0Space (sp61) :=
  propLogic6 _ _ fact206 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact405 : T0Space (sp41) :=
  propLogic72 _ _ _ Shared03.fact586 fact404 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp61)))
private theorem fact406 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic18 _ _ fact256 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition407 : Nonempty (sp52) := by
  have h905 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h905
  have h904 : Nonempty (sp52) := inferInstance
  exact h904
private theorem fact408 : ¬(T1Space (sp31)) :=
  have _h906 : Nonempty (sp52) := condition407
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact409 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h909 : Nonempty (sp52) := condition407
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact410 : ¬(T2Space (sp31)) :=
  have _h912 : Nonempty (sp52) := condition407
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact411 : TopologyByExample.DSpace (sp31) :=
  propLogic6 _ _ fact260 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact412 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic6 _ _ fact261 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact413 : TopologyByExample.SoberSpace (sp31) :=
  propLogic6 _ _ fact262 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact414 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic18 _ _ fact263 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact415 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic18 _ _ fact264 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact416 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic18 _ _ fact265 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact417 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic18 _ _ fact266 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact418 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic18 _ _ fact267 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact419 : CompactSpace (sp31) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact420 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic18 _ _ fact269 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact421 : ¬(PrespectralSpace (sp31)) :=
  propLogic18 _ _ fact270 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact422 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic18 _ _ fact271 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact423 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic18 _ _ fact272 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact424 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h941 : Nonempty (sp52) := condition407
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact425 : ¬(Finite (sp31)) :=
  propLogic18 _ _ fact274 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact426 : ¬(Countable (sp31)) :=
  propLogic18 _ _ fact275 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact427 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ fact276 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact428 : SecondCountableTopology (sp31) :=
  propLogic6 _ _ fact277 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact429 : ¬(BaireSpace (sp31)) :=
  propLogic18 _ _ fact278 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact430 : T0Space (sp31) :=
  propLogic6 _ _ fact279 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h956 : Nonempty (sp71) := condition344
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact432 : ¬(T2Space (sp61)) :=
  have _h959 : Nonempty (sp71) := condition344
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact433 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic6 _ _ fact284 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact434 : TopologyByExample.SoberSpace (sp61) :=
  propLogic6 _ _ fact285 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic18 _ _ fact286 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact436 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic18 _ _ fact287 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact437 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic18 _ _ fact288 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact438 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic18 _ _ fact289 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact439 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h974 : Nonempty (sp71) := condition344
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact440 : ¬(Finite (sp61)) :=
  propLogic18 _ _ fact291 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact441 : ¬(BaireSpace (sp61)) :=
  propLogic18 _ _ fact292 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact442 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1135 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact443 : ¬(T1Space (sp60)) :=
  propLogic16 _ _ _ Shared03.fact989 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact445 : ¬(T2Space (sp60)) :=
  propLogic16 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact446 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1127 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact447 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact448 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1134 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact449 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1118 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact450 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact1133 Shared03.fact1301 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1120 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact452 : TopologyByExample.CSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact1122 Shared03.fact950 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact453 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact1126 Shared03.fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact454 : ¬(CompactSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1124 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact455 : LocallyCompactSpace (sp60) :=
  propLogic73 _ _ _ Shared03.fact1125 Shared03.fact175 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact456 : ¬(PrespectralSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1119 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact457 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact162 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact458 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact459 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic16 _ _ _ Shared03.fact997 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact460 : ¬(Finite (sp60)) :=
  propLogic16 _ _ _ Shared01.fact705 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact461 : ¬(Countable (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1117 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact462 : FirstCountableTopology (sp60) :=
  propLogic73 _ _ _ Shared03.fact1129 Shared03.fact969 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact463 : SecondCountableTopology (sp60) :=
  propLogic73 _ _ _ Shared03.fact1116 Shared03.fact1290 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact464 : ¬(BaireSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1121 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact465 : T0Space (sp60) :=
  propLogic73 _ _ _ Shared03.fact1115 Shared03.fact228 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact466 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1032 («conditional_rule.open-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition467 : Nonempty (sp50) := by
  have h1032 : Nonempty TopologyByExample.RealScottSpace := condition118
  let : Nonempty TopologyByExample.RealScottSpace := h1032
  have h1033 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition119
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1033
  have h1031 : Nonempty (sp50) := inferInstance
  exact h1031
private theorem fact468 : ¬(T1Space (sp28)) :=
  have _h1034 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact469 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1037 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact470 : ¬(T2Space (sp28)) :=
  have _h1040 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact471 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1020 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1038 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact473 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1030 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact474 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic18 _ _ fact120 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact475 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic18 _ _ fact122 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact476 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic18 _ _ fact124 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact477 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic18 _ _ fact126 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact478 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic6 _ _ Shared00.fact1018 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact479 : CompactSpace (sp28) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact480 : LocallyCompactSpace (sp28) :=
  propLogic6 _ _ Shared00.fact1026 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact481 : ¬(PrespectralSpace (sp28)) :=
  propLogic18 _ _ fact132 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact482 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1014 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic18 _ _ fact135 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1069 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact485 : ¬(Finite (sp28)) :=
  propLogic18 _ _ fact139 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact486 : ¬(Countable (sp28)) :=
  propLogic18 _ _ fact141 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact487 : FirstCountableTopology (sp28) :=
  propLogic6 _ _ Shared00.fact1023 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact488 : SecondCountableTopology (sp28) :=
  propLogic6 _ _ fact144 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact489 : ¬(BaireSpace (sp28)) :=
  propLogic18 _ _ Shared00.fact1013 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact490 : T0Space (sp28) :=
  propLogic6 _ _ Shared00.fact1033 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact491 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic18 _ _ fact442 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition492 : Nonempty (sp60) := by
  have h1087 : Nonempty TopologyByExample.RealScottSpace := condition118
  let : Nonempty TopologyByExample.RealScottSpace := h1087
  have h1086 : Nonempty (sp60) := inferInstance
  exact h1086
private theorem fact493 : ¬(T1Space (sp36)) :=
  have _h1088 : Nonempty (sp60) := condition492
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1091 : Nonempty (sp60) := condition492
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact495 : ¬(T2Space (sp36)) :=
  have _h1094 : Nonempty (sp60) := condition492
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact496 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic18 _ _ fact446 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact497 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic18 _ _ fact447 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact498 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic18 _ _ fact448 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact499 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic18 _ _ fact449 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact500 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic6 _ _ fact450 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic18 _ _ fact451 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact502 : TopologyByExample.CSpace (sp36) :=
  propLogic6 _ _ fact452 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact503 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic6 _ _ fact453 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact504 : CompactSpace (sp36) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact505 : LocallyCompactSpace (sp36) :=
  propLogic6 _ _ fact455 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact506 : ¬(PrespectralSpace (sp36)) :=
  propLogic18 _ _ fact456 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact507 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic18 _ _ fact457 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic18 _ _ fact458 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1123 : Nonempty (sp60) := condition492
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact510 : ¬(Finite (sp36)) :=
  propLogic18 _ _ fact460 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact511 : ¬(Countable (sp36)) :=
  propLogic18 _ _ fact461 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact512 : FirstCountableTopology (sp36) :=
  propLogic6 _ _ fact462 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact513 : SecondCountableTopology (sp36) :=
  propLogic6 _ _ fact463 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact514 : ¬(BaireSpace (sp36)) :=
  propLogic18 _ _ fact464 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact515 : T0Space (sp36) :=
  propLogic6 _ _ fact465 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact516 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1135 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact517 : ¬(T1Space (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1136 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1131 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact519 : ¬(T2Space (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1137 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact520 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1127 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1130 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1134 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact523 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic21 _ _ _ Shared01.fact1054 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic21 _ _ _ Shared01.fact1076 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic21 _ _ _ Shared01.fact1056 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic21 _ _ _ Shared01.fact1055 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic21 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact528 : ¬(CompactSpace (sp68)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact529 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic21 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact530 : ¬(PrespectralSpace (sp68)) :=
  propLogic21 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic73 _ _ _ Shared01.fact1062 Shared03.fact1123 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic21 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1138 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact534 : ¬(Finite (sp68)) :=
  propLogic21 _ _ _ Shared02.fact516 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact535 : ¬(Countable (sp68)) :=
  propLogic16 _ _ _ Shared03.fact1117 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact536 : FirstCountableTopology (sp68) :=
  propLogic73 _ _ _ Shared03.fact1140 Shared03.fact1129 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact537 : SecondCountableTopology (sp68) :=
  propLogic73 _ _ _ Shared03.fact1141 Shared03.fact1116 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact538 : ¬(BaireSpace (sp68)) :=
  propLogic21 _ _ _ Shared03.fact893 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact539 : T0Space (sp68) :=
  propLogic73 _ _ _ Shared03.fact923 Shared03.fact1115 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact540 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic18 _ _ fact516 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition541 : Nonempty (sp68) := by
  have h1189 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h1189
  have h1188 : Nonempty (sp68) := inferInstance
  exact h1188
private theorem fact542 : ¬(T1Space (sp55)) :=
  have _h1190 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact543 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1193 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact544 : ¬(T2Space (sp55)) :=
  have _h1196 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact545 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic18 _ _ fact520 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact546 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic18 _ _ fact521 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact547 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic18 _ _ fact522 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact548 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic18 _ _ fact523 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact549 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic18 _ _ fact524 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact550 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic18 _ _ fact525 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact551 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic18 _ _ fact526 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact552 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic18 _ _ fact527 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact553 : CompactSpace (sp55) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact554 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic18 _ _ fact529 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact555 : ¬(PrespectralSpace (sp55)) :=
  propLogic18 _ _ fact530 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact556 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic6 _ _ fact531 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic18 _ _ fact532 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact558 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1225 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact559 : ¬(Finite (sp55)) :=
  propLogic18 _ _ fact534 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact560 : ¬(Countable (sp55)) :=
  propLogic18 _ _ fact535 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact561 : FirstCountableTopology (sp55) :=
  propLogic6 _ _ fact536 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact562 : SecondCountableTopology (sp55) :=
  propLogic6 _ _ fact537 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact563 : ¬(BaireSpace (sp55)) :=
  propLogic18 _ _ fact538 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact564 : T0Space (sp55) :=
  propLogic6 _ _ fact539 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact565 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1135 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact566 : ¬(T1Space (sp63)) :=
  have _h1242 : Nonempty TopologyByExample.RealScottSpace := condition118
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1245 : Nonempty TopologyByExample.RealScottSpace := condition118
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact568 : ¬(T2Space (sp63)) :=
  have _h1248 : Nonempty TopologyByExample.RealScottSpace := condition118
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact569 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1127 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact570 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1130 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact571 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1134 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact572 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic11 _ _ Shared03.fact1118 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact573 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic13 _ _ Shared03.fact1133 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact574 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1120 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact575 : TopologyByExample.CSpace (sp63) :=
  propLogic13 _ _ Shared03.fact1122 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact576 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic13 _ _ Shared03.fact1126 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact577 : CompactSpace (sp63) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact578 : LocallyCompactSpace (sp63) :=
  propLogic13 _ _ Shared03.fact1125 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact579 : ¬(PrespectralSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1119 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic13 _ _ Shared03.fact1123 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1132 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact582 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1277 : Nonempty TopologyByExample.RealScottSpace := condition118
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact583 : ¬(Finite (sp63)) :=
  propLogic11 _ _ Shared03.fact1128 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact584 : ¬(Countable (sp63)) :=
  propLogic11 _ _ Shared03.fact1117 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact585 : FirstCountableTopology (sp63) :=
  propLogic13 _ _ Shared03.fact1129 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact586 : SecondCountableTopology (sp63) :=
  propLogic13 _ _ Shared03.fact1116 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact587 : ¬(BaireSpace (sp63)) :=
  propLogic11 _ _ Shared03.fact1121 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact588 : T0Space (sp63) :=
  propLogic13 _ _ Shared03.fact1115 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact589 : T1Space (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact908 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact590 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact591 : T2Space (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact890 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact592 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact593 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact589 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact594 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact1094 («conditional_rule.countable-power-well-filtered» (X := (ℚ)))
private theorem fact595 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact903 («conditional_rule.countable-power-sober» (X := (ℚ)))
private theorem fact596 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact597 : ¬(Subsingleton ℚ) :=
  have _h1310 : Nonempty ℚ := condition92
  propLogic1 _ _ fact596 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact598 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic0 _ _ _ Shared03.fact887 fact597 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact599 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic7 _ _ _ Shared03.fact890 fact598 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact600 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic101 _ _ _ fact599 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact601 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic3 _ _ fact600 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic7 _ _ _ fact590 fact601 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact603 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic147 _ _ _ Shared02.fact518 («conditional_rule.countable-power-compact-open-basis» (X := (ℚ)))
private theorem fact604 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact603 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℕ → ℚ)))
private theorem fact605 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic147 _ _ _ Shared02.fact518 («conditional_rule.countable-power-locally-compact» (X := (ℚ)))
private theorem fact606 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact605 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact607 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic147 _ _ _ Shared02.fact518 («conditional_rule.countable-power-core-compact» (X := (ℚ)))
private theorem fact608 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic11 _ _ Shared02.fact518 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact609 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact592 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact611 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic13 _ _ Shared01.fact1080 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact612 : ¬(Finite (ℕ → ℚ)) :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact613 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic43 _ _ Shared02.fact518 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact614 : ¬(Countable (ℕ → ℚ)) :=
  propLogic3 _ _ fact613 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact615 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact1140 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact616 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact1141 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact617 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic40 _ _ _ _ Shared03.fact887 Shared03.fact908 fact596 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact618 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic10 _ _ fact617 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition619 : Nonempty (ℕ → ℚ) := by
  have h1351 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1351
private theorem fact620 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1352 : Nonempty (ℕ → ℚ) := condition619
  propLogic3 _ _ fact618 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact621 : T0Space (ℕ → ℚ) :=
  propLogic13 _ _ Shared03.fact923 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact622 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1366 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact623 : ¬(T1Space (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1368 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact624 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1360 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact625 : ¬(T2Space (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1369 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact626 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1358 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact627 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1370 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact628 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1365 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact629 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic26 _ _ _ Shared01.fact1054 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact630 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact1076 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact631 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact1056 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact632 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact1055 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact633 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact634 : ¬(CompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact635 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact636 : ¬(PrespectralSpace (sp24)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact637 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1353 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact638 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic26 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic28 _ _ _ Shared02.fact1371 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact640 : ¬(Finite (sp24)) :=
  propLogic26 _ _ _ Shared02.fact516 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact641 : Countable (sp24) :=
  propLogic30 _ _ _ Shared03.fact887 Shared02.fact1357 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact642 : FirstCountableTopology (sp24) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared02.fact1359 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact643 : SecondCountableTopology (sp24) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared02.fact1364 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact644 : ¬(BaireSpace (sp24)) :=
  propLogic26 _ _ _ Shared03.fact893 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact645 : T0Space (sp24) :=
  propLogic30 _ _ _ Shared03.fact923 Shared02.fact1367 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact646 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact749 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(T1Space (sp35)) :=
  propLogic16 _ _ _ Shared03.fact751 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : ¬(T2Space (sp35)) :=
  propLogic16 _ _ _ Shared03.fact753 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : TopologyByExample.DSpace (sp69) :=
  propLogic29 _ _ _ Shared03.fact964 Shared03.fact1078 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact651 : TopologyByExample.DSpace (sp35) :=
  propLogic73 _ _ _ fact650 Shared03.fact736 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact754 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic16 _ _ _ Shared03.fact719 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact746 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact724 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition658 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1430 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1430
private theorem fact659 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  have _h1431 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1432 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared03.fact904 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact660 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic21 _ _ _ fact659 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(CompactSpace (sp69)) :=
  have _h1437 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1438 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared02.fact518 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact662 : ¬(CompactSpace (sp35)) :=
  propLogic21 _ _ _ fact661 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(LocallyCompactSpace (sp69)) :=
  have _h1443 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1444 : Nonempty ℚ := condition92
  propLogic92 _ _ _ Shared03.fact892 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact664 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic21 _ _ _ fact663 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(PrespectralSpace (sp69)) :=
  have _h1449 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1450 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1064 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact666 : ¬(PrespectralSpace (sp35)) :=
  propLogic21 _ _ _ fact665 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  have _h1455 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1456 : Nonempty ℚ := condition92
  propLogic68 _ _ _ _ _ Shared03.fact162 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact668 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic21 _ _ _ fact667 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  have _h1461 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1462 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared03.fact208 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic21 _ _ _ fact669 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact757 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(Finite (sp35)) :=
  propLogic16 _ _ _ Shared03.fact740 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : Countable (sp69) :=
  propLogic29 _ _ _ Shared03.fact184 Shared03.fact887 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact674 : Countable (sp35) :=
  propLogic73 _ _ _ fact673 Shared03.fact735 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact675 : FirstCountableTopology (sp69) :=
  propLogic29 _ _ _ Shared03.fact969 Shared03.fact1140 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact676 : FirstCountableTopology (sp35) :=
  propLogic73 _ _ _ fact675 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : SecondCountableTopology (sp69) :=
  propLogic29 _ _ _ Shared03.fact1290 Shared03.fact1141 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact678 : SecondCountableTopology (sp35) :=
  propLogic73 _ _ _ fact677 Shared03.fact747 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(BaireSpace (sp35)) :=
  propLogic16 _ _ _ Shared03.fact723 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : T0Space (sp69) :=
  propLogic29 _ _ _ Shared03.fact228 Shared03.fact923 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact681 : T0Space (sp35) :=
  propLogic73 _ _ _ fact680 Shared03.fact750 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : TopologyByExample.TDSpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1085 Shared02.fact837 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact683 : ¬(T1Space (sp51)) :=
  propLogic28 _ _ _ Shared02.fact839 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact684 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact830 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact685 : ¬(T2Space (sp51)) :=
  propLogic28 _ _ _ Shared02.fact841 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact686 : TopologyByExample.DSpace (sp51) :=
  propLogic30 _ _ _ Shared03.fact1078 Shared02.fact823 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact842 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact688 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact836 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact689 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic28 _ _ _ Shared02.fact813 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact690 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact834 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact691 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact816 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact692 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact818 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact693 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact694 : ¬(CompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact695 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact696 : ¬(PrespectralSpace (sp51)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact697 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact819 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact832 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact845 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact700 : ¬(Finite (sp51)) :=
  propLogic28 _ _ _ Shared02.fact827 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact701 : Countable (sp51) :=
  propLogic30 _ _ _ Shared03.fact887 Shared02.fact822 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact702 : FirstCountableTopology (sp51) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared02.fact828 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact703 : SecondCountableTopology (sp51) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared02.fact835 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact704 : ¬(BaireSpace (sp51)) :=
  propLogic28 _ _ _ Shared02.fact817 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact705 : T0Space (sp51) :=
  propLogic30 _ _ _ Shared03.fact923 Shared02.fact838 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact706 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact224 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact1000 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact989 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact1002 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : TopologyByExample.DSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact1078 Shared02.fact984 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact1094 Shared02.fact1004 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : TopologyByExample.SoberSpace (sp49) :=
  propLogic30 _ _ _ Shared03.fact903 Shared02.fact996 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic28 _ _ _ Shared02.fact970 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic26 _ _ _ Shared01.fact1076 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic26 _ _ _ Shared01.fact1056 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic26 _ _ _ Shared01.fact1055 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : ¬(CompactSpace (sp49)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact719 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact720 : ¬(PrespectralSpace (sp49)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact721 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact164 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact722 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic28 _ _ _ Shared03.fact209 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact1007 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact724 : ¬(Finite (sp49)) :=
  propLogic28 _ _ _ Shared02.fact986 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact725 : Countable (sp49) :=
  propLogic30 _ _ _ Shared03.fact887 Shared03.fact185 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact726 : FirstCountableTopology (sp49) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared02.fact987 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact727 : SecondCountableTopology (sp49) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared02.fact994 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact728 : ¬(BaireSpace (sp49)) :=
  propLogic26 _ _ _ Shared03.fact893 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact729 : T0Space (sp49) :=
  propLogic30 _ _ _ Shared03.fact923 Shared03.fact229 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact730 : TopologyByExample.TDSpace (sp69) :=
  propLogic29 _ _ _ Shared02.fact1426 Shared03.fact1085 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact731 : ¬(T1Space (sp69)) :=
  have _h1586 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1587 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared03.fact989 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact732 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h1590 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1591 : Nonempty ℚ := condition92
  propLogic57 _ _ _ Shared03.fact972 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact733 : ¬(T2Space (sp69)) :=
  have _h1594 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1595 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared03.fact991 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact734 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic29 _ _ _ Shared03.fact993 Shared03.fact1094 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact735 : TopologyByExample.SoberSpace (sp69) :=
  propLogic29 _ _ _ Shared03.fact981 Shared03.fact903 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact736 : ¬(AlexandrovDiscrete (sp69)) :=
  have _h1602 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1603 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1054 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact737 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  have _h1606 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1607 : Nonempty ℚ := condition92
  propLogic93 _ _ _ _ _ Shared01.fact1076 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact738 : ¬(TopologyByExample.BSpace (sp69)) :=
  have _h1610 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1611 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1056 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact739 : ¬(TopologyByExample.CSpace (sp69)) :=
  have _h1614 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1615 : Nonempty ℚ := condition92
  propLogic31 _ _ _ Shared01.fact1055 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h1618 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1619 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared03.fact997 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact741 : ¬(Finite (sp69)) :=
  have _h1622 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1623 : Nonempty ℚ := condition92
  propLogic27 _ _ _ Shared01.fact705 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact742 : ¬(BaireSpace (sp69)) :=
  have _h1626 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  have _h1627 : Nonempty ℚ := condition92
  propLogic107 _ _ _ _ _ _ _ Shared03.fact893 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact743 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic18 _ _ fact622 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition744 : Nonempty (sp24) := by
  have h1633 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h1633
  have h1632 : Nonempty (sp24) := inferInstance
  exact h1632
private theorem fact745 : ¬(T1Space (sp8)) :=
  have _h1634 : Nonempty (sp24) := condition744
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1637 : Nonempty (sp24) := condition744
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact747 : ¬(T2Space (sp8)) :=
  have _h1640 : Nonempty (sp24) := condition744
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact748 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic18 _ _ fact626 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact749 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic18 _ _ fact627 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact750 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic18 _ _ fact628 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact751 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic18 _ _ fact629 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact752 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic18 _ _ fact630 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic18 _ _ fact631 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic18 _ _ fact632 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact755 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic18 _ _ fact633 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact756 : CompactSpace (sp8) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact757 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic18 _ _ fact635 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact758 : ¬(PrespectralSpace (sp8)) :=
  propLogic18 _ _ fact636 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact759 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic18 _ _ fact637 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic18 _ _ fact638 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact761 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1669 : Nonempty (sp24) := condition744
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact762 : ¬(Finite (sp8)) :=
  propLogic18 _ _ fact640 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact763 : Countable (sp8) :=
  propLogic6 _ _ fact641 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact764 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ fact642 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact765 : SecondCountableTopology (sp8) :=
  propLogic6 _ _ fact643 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact766 : ¬(BaireSpace (sp8)) :=
  propLogic18 _ _ fact644 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact767 : T0Space (sp8) :=
  propLogic6 _ _ fact645 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact768 : TopologyByExample.TDSpace (sp57) :=
  propLogic6 _ _ fact730 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact769 : TopologyByExample.TDSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact626 fact768 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact770 : ¬(T1Space (sp29)) :=
  propLogic27 _ _ _ Shared03.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact1072 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact772 : ¬(T2Space (sp29)) :=
  propLogic27 _ _ _ Shared02.fact1088 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact773 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact190 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact774 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact623 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic18 _ _ fact736 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ _ fact776 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic18 _ _ fact737 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact779 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic31 _ _ _ fact778 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact780 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic18 _ _ fact738 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact781 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic31 _ _ _ fact780 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact782 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic18 _ _ fact739 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic31 _ _ _ fact782 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic18 _ _ fact659 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact785 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic31 _ _ _ fact784 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact786 : CompactSpace (sp57) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact787 : CompactSpace (sp29) :=
  propLogic72 _ _ _ Shared03.fact170 fact786 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact788 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic18 _ _ fact663 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact789 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic31 _ _ _ fact788 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact790 : ¬(PrespectralSpace (sp57)) :=
  propLogic18 _ _ fact665 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact791 : ¬(PrespectralSpace (sp29)) :=
  propLogic31 _ _ _ fact790 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic18 _ _ fact667 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact793 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic31 _ _ _ fact792 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact794 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic18 _ _ fact669 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact795 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ _ fact794 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact796 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic27 _ _ _ Shared02.fact1092 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact797 : ¬(Finite (sp29)) :=
  propLogic27 _ _ _ Shared02.fact1067 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact798 : Countable (sp57) :=
  propLogic6 _ _ fact673 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact799 : Countable (sp29) :=
  propLogic72 _ _ _ Shared03.fact186 fact798 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact800 : FirstCountableTopology (sp57) :=
  propLogic6 _ _ fact675 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact801 : FirstCountableTopology (sp29) :=
  propLogic72 _ _ _ Shared03.fact614 fact800 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact802 : SecondCountableTopology (sp57) :=
  propLogic6 _ _ fact677 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact803 : SecondCountableTopology (sp29) :=
  propLogic72 _ _ _ Shared03.fact621 fact802 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact804 : ¬(BaireSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact599 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact805 : T0Space (sp57) :=
  propLogic6 _ _ fact680 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact806 : T0Space (sp29) :=
  propLogic72 _ _ _ Shared03.fact230 fact805 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp57)))
private theorem fact807 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic18 _ _ fact646 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition808 : Nonempty (sp69) := by
  have h1766 : Nonempty TopologyByExample.PosetTwoZeros := condition658
  let : Nonempty TopologyByExample.PosetTwoZeros := h1766
  have h1767 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h1767
  have h1765 : Nonempty (sp69) := inferInstance
  exact h1765
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition809 : Nonempty (sp35) := by
  have h1768 : Nonempty (sp69) := condition808
  let : Nonempty (sp69) := h1768
  have h1764 : Nonempty (sp35) := inferInstance
  exact h1764
private theorem fact810 : ¬(T1Space (sp11)) :=
  have _h1769 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact811 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h1772 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact812 : ¬(T2Space (sp11)) :=
  have _h1775 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact813 : TopologyByExample.DSpace (sp11) :=
  propLogic6 _ _ fact651 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic18 _ _ fact652 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact815 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic18 _ _ fact653 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact816 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic18 _ _ fact654 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact817 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic18 _ _ fact655 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact818 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic18 _ _ fact656 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact819 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic18 _ _ fact657 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact820 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic18 _ _ fact660 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact821 : CompactSpace (sp11) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact822 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic18 _ _ fact664 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact823 : ¬(PrespectralSpace (sp11)) :=
  propLogic18 _ _ fact666 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact824 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic18 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic18 _ _ fact670 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1804 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact827 : ¬(Finite (sp11)) :=
  propLogic18 _ _ fact672 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact828 : Countable (sp11) :=
  propLogic6 _ _ fact674 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact829 : FirstCountableTopology (sp11) :=
  propLogic6 _ _ fact676 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact830 : SecondCountableTopology (sp11) :=
  propLogic6 _ _ fact678 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact831 : ¬(BaireSpace (sp11)) :=
  propLogic18 _ _ fact679 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact832 : T0Space (sp11) :=
  propLogic6 _ _ fact681 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact833 : TopologyByExample.TDSpace (sp40) :=
  propLogic72 _ _ _ Shared03.fact582 fact768 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact834 : ¬(T1Space (sp57)) :=
  have _h1822 : Nonempty (sp69) := condition808
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact835 : ¬(T1Space (sp40)) :=
  propLogic31 _ _ _ fact834 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact742 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact837 : ¬(T2Space (sp40)) :=
  propLogic27 _ _ _ Shared03.fact752 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact838 : TopologyByExample.DSpace (sp57) :=
  propLogic6 _ _ fact650 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact839 : TopologyByExample.DSpace (sp40) :=
  propLogic72 _ _ _ Shared03.fact555 fact838 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact840 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact578 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact841 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact579 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact842 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic27 _ _ _ Shared03.fact718 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact843 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact745 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact844 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact721 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact845 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact720 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact846 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic31 _ _ _ fact784 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact847 : CompactSpace (sp40) :=
  propLogic72 _ _ _ Shared03.fact728 fact786 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact848 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic31 _ _ _ fact788 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact849 : ¬(PrespectralSpace (sp40)) :=
  propLogic31 _ _ _ fact790 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact850 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic31 _ _ _ fact792 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic31 _ _ _ fact794 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact756 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact853 : ¬(Finite (sp40)) :=
  propLogic27 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact854 : Countable (sp40) :=
  propLogic72 _ _ _ Shared03.fact540 fact798 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact855 : FirstCountableTopology (sp40) :=
  propLogic72 _ _ _ Shared03.fact563 fact800 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact856 : SecondCountableTopology (sp40) :=
  propLogic72 _ _ _ Shared03.fact562 fact802 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact857 : ¬(BaireSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact858 : T0Space (sp40) :=
  propLogic72 _ _ _ Shared03.fact586 fact805 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp57)))
private theorem fact859 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic18 _ _ fact706 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition860 : Nonempty (sp49) := by
  have h1875 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h1875
  have h1874 : Nonempty (sp49) := inferInstance
  exact h1874
private theorem fact861 : ¬(T1Space (sp26)) :=
  have _h1876 : Nonempty (sp49) := condition860
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1879 : Nonempty (sp49) := condition860
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact863 : ¬(T2Space (sp26)) :=
  have _h1882 : Nonempty (sp49) := condition860
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact864 : TopologyByExample.DSpace (sp26) :=
  propLogic6 _ _ fact710 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact865 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic6 _ _ fact711 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact866 : TopologyByExample.SoberSpace (sp26) :=
  propLogic6 _ _ fact712 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic18 _ _ fact713 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic18 _ _ fact714 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic18 _ _ fact715 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic18 _ _ fact716 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact871 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic18 _ _ fact717 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact872 : CompactSpace (sp26) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact873 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic18 _ _ fact719 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact874 : ¬(PrespectralSpace (sp26)) :=
  propLogic18 _ _ fact720 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact875 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic18 _ _ fact721 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic18 _ _ fact722 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1911 : Nonempty (sp49) := condition860
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact878 : ¬(Finite (sp26)) :=
  propLogic18 _ _ fact724 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact879 : Countable (sp26) :=
  propLogic6 _ _ fact725 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact880 : FirstCountableTopology (sp26) :=
  propLogic6 _ _ fact726 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact881 : SecondCountableTopology (sp26) :=
  propLogic6 _ _ fact727 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact882 : ¬(BaireSpace (sp26)) :=
  propLogic18 _ _ fact728 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact883 : T0Space (sp26) :=
  propLogic6 _ _ fact729 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1926 : Nonempty (sp69) := condition808
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact885 : ¬(T2Space (sp57)) :=
  have _h1929 : Nonempty (sp69) := condition808
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact886 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic6 _ _ fact734 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact887 : TopologyByExample.SoberSpace (sp57) :=
  propLogic6 _ _ fact735 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1936 : Nonempty (sp69) := condition808
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact889 : ¬(Finite (sp57)) :=
  propLogic18 _ _ fact741 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact890 : ¬(BaireSpace (sp57)) :=
  propLogic18 _ _ fact742 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact891 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1328 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact892 : ¬(T1Space (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1331 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact893 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1320 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact894 : ¬(T2Space (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1333 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact895 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1315 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact896 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1334 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact897 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1327 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact898 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic26 _ _ _ Shared01.fact1054 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact899 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic26 _ _ _ Shared01.fact1076 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact900 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic26 _ _ _ Shared01.fact1056 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact901 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic26 _ _ _ Shared01.fact1055 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact902 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact903 : ¬(CompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact904 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact905 : ¬(PrespectralSpace (sp48)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact906 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic30 _ _ _ Shared01.fact1062 Shared00.fact1308 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact907 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic26 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact908 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic28 _ _ _ Shared00.fact1337 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact909 : ¬(Finite (sp48)) :=
  propLogic26 _ _ _ Shared02.fact516 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact910 : Countable (sp48) :=
  propLogic30 _ _ _ Shared03.fact887 Shared00.fact1314 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact911 : FirstCountableTopology (sp48) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared00.fact1318 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact912 : SecondCountableTopology (sp48) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared00.fact1326 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact913 : ¬(BaireSpace (sp48)) :=
  propLogic26 _ _ _ Shared03.fact893 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact914 : T0Space (sp48) :=
  propLogic30 _ _ _ Shared03.fact923 Shared00.fact1329 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact915 : TopologyByExample.TDSpace (sp70) :=
  propLogic73 _ _ _ Shared03.fact1085 Shared03.fact626 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact916 : ¬(T1Space (sp70)) :=
  propLogic16 _ _ _ Shared03.fact629 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact917 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact1072 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact918 : ¬(T2Space (sp70)) :=
  propLogic16 _ _ _ Shared02.fact1088 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact919 : ¬(TopologyByExample.DSpace (sp70)) :=
  propLogic16 _ _ _ Shared03.fact190 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact920 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic16 _ _ _ Shared03.fact623 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact921 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic16 _ _ _ Shared03.fact624 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact922 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1054 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact923 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1076 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact924 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1056 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact925 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1055 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact926 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic21 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact927 : ¬(CompactSpace (sp70)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact928 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic21 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact929 : ¬(PrespectralSpace (sp70)) :=
  propLogic21 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact930 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic73 _ _ _ Shared01.fact1062 Shared02.fact1376 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact931 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic21 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact932 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic16 _ _ _ Shared02.fact1092 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact933 : ¬(Finite (sp70)) :=
  propLogic16 _ _ _ Shared02.fact1067 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact934 : Countable (sp70) :=
  propLogic73 _ _ _ Shared03.fact887 Shared03.fact186 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact935 : FirstCountableTopology (sp70) :=
  propLogic73 _ _ _ Shared03.fact1140 Shared03.fact614 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact936 : SecondCountableTopology (sp70) :=
  propLogic73 _ _ _ Shared03.fact1141 Shared03.fact621 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact937 : ¬(BaireSpace (sp70)) :=
  propLogic16 _ _ _ Shared03.fact599 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact938 : T0Space (sp70) :=
  propLogic73 _ _ _ Shared03.fact923 Shared03.fact230 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact939 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact749 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : ¬(T1Space (sp62)) :=
  propLogic28 _ _ _ Shared03.fact751 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : ¬(T2Space (sp62)) :=
  propLogic28 _ _ _ Shared03.fact753 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact943 : TopologyByExample.DSpace (sp62) :=
  propLogic30 _ _ _ Shared03.fact1078 Shared03.fact736 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact754 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic28 _ _ _ Shared03.fact719 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact746 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact724 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic26 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : ¬(CompactSpace (sp62)) :=
  propLogic26 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic26 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact953 : ¬(PrespectralSpace (sp62)) :=
  propLogic26 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact954 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic30 _ _ _ Shared01.fact1062 Shared03.fact727 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic26 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact956 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact757 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact957 : ¬(Finite (sp62)) :=
  propLogic28 _ _ _ Shared03.fact740 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact958 : Countable (sp62) :=
  propLogic30 _ _ _ Shared03.fact887 Shared03.fact735 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact959 : FirstCountableTopology (sp62) :=
  propLogic30 _ _ _ Shared03.fact1140 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact960 : SecondCountableTopology (sp62) :=
  propLogic30 _ _ _ Shared03.fact1141 Shared03.fact747 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact961 : ¬(BaireSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact723 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact962 : T0Space (sp62) :=
  propLogic30 _ _ _ Shared03.fact923 Shared03.fact750 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact963 : TopologyByExample.TDSpace (sp65) :=
  propLogic73 _ _ _ Shared03.fact1085 Shared01.fact564 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact964 : ¬(T1Space (sp65)) :=
  propLogic16 _ _ _ Shared01.fact566 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact965 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact559 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact966 : ¬(T2Space (sp65)) :=
  propLogic16 _ _ _ Shared01.fact567 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact967 : TopologyByExample.DSpace (sp65) :=
  propLogic73 _ _ _ Shared03.fact1078 Shared01.fact556 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact968 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact568 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact969 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact563 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact970 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic16 _ _ _ Shared01.fact548 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact561 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact549 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact551 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact974 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic21 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact975 : ¬(CompactSpace (sp65)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact976 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic21 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact977 : ¬(PrespectralSpace (sp65)) :=
  propLogic21 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact978 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic73 _ _ _ Shared01.fact1062 Shared01.fact552 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic21 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact569 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact981 : ¬(Finite (sp65)) :=
  propLogic16 _ _ _ Shared01.fact557 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact982 : Countable (sp65) :=
  propLogic73 _ _ _ Shared03.fact887 Shared01.fact555 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact983 : FirstCountableTopology (sp65) :=
  propLogic73 _ _ _ Shared03.fact1140 Shared01.fact558 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact984 : SecondCountableTopology (sp65) :=
  propLogic73 _ _ _ Shared03.fact1141 Shared01.fact562 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact985 : ¬(BaireSpace (sp65)) :=
  propLogic16 _ _ _ Shared01.fact550 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact986 : T0Space (sp65) :=
  propLogic73 _ _ _ Shared03.fact923 Shared01.fact565 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact987 : TopologyByExample.TDSpace (sp73) :=
  propLogic73 _ _ _ Shared03.fact1085 Shared03.fact582 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact988 : T1Space (sp73) :=
  propLogic73 _ _ _ Shared03.fact908 Shared03.fact541 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact742 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact990 : ¬(T2Space (sp73)) :=
  propLogic16 _ _ _ Shared03.fact752 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact991 : TopologyByExample.DSpace (sp73) :=
  propLogic73 _ _ _ Shared03.fact1078 Shared03.fact555 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact992 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact578 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact993 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact579 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic16 _ _ _ Shared03.fact718 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact745 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact721 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact720 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact998 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact999 : ¬(CompactSpace (sp73)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1000 : ¬(LocallyCompactSpace (sp73)) :=
  propLogic21 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1001 : ¬(PrespectralSpace (sp73)) :=
  propLogic21 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1002 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic73 _ _ _ Shared01.fact1062 Shared01.fact332 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic21 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact756 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1005 : ¬(Finite (sp73)) :=
  propLogic16 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1006 : Countable (sp73) :=
  propLogic73 _ _ _ Shared03.fact887 Shared03.fact540 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1007 : FirstCountableTopology (sp73) :=
  propLogic73 _ _ _ Shared03.fact1140 Shared03.fact563 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1008 : SecondCountableTopology (sp73) :=
  propLogic73 _ _ _ Shared03.fact1141 Shared03.fact562 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1009 : ¬(BaireSpace (sp73)) :=
  propLogic16 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1010 : T0Space (sp73) :=
  propLogic73 _ _ _ Shared03.fact923 Shared03.fact586 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact1011 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact138 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1012 : ¬(T1Space (sp67)) :=
  propLogic16 _ _ _ Shared03.fact455 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1013 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact453 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1014 : ¬(T2Space (sp67)) :=
  propLogic16 _ _ _ Shared03.fact456 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1015 : TopologyByExample.DSpace (sp67) :=
  propLogic73 _ _ _ Shared03.fact1078 Shared03.fact444 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1016 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic73 _ _ _ Shared03.fact1094 Shared03.fact446 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1017 : TopologyByExample.SoberSpace (sp67) :=
  propLogic73 _ _ _ Shared03.fact903 Shared03.fact445 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1018 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic16 _ _ _ Shared03.fact443 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic21 _ _ _ Shared01.fact1076 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic21 _ _ _ Shared01.fact1056 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic21 _ _ _ Shared01.fact1055 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1022 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic21 _ _ _ Shared03.fact904 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1023 : ¬(CompactSpace (sp67)) :=
  propLogic21 _ _ _ Shared02.fact518 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1024 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic21 _ _ _ Shared03.fact892 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1025 : ¬(PrespectralSpace (sp67)) :=
  propLogic21 _ _ _ Shared01.fact1064 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1026 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic73 _ _ _ Shared01.fact1062 Shared03.fact448 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic21 _ _ _ Shared02.fact519 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact458 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1029 : ¬(Finite (sp67)) :=
  propLogic16 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1030 : Countable (sp67) :=
  propLogic73 _ _ _ Shared03.fact887 Shared03.fact104 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1031 : FirstCountableTopology (sp67) :=
  propLogic73 _ _ _ Shared03.fact1140 Shared03.fact452 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1032 : SecondCountableTopology (sp67) :=
  propLogic73 _ _ _ Shared03.fact1141 Shared03.fact451 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1033 : ¬(BaireSpace (sp67)) :=
  propLogic21 _ _ _ Shared03.fact893 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1034 : T0Space (sp67) :=
  propLogic73 _ _ _ Shared03.fact923 Shared03.fact142 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1035 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic21 _ _ _ Shared03.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1036 : ¬(T1Space (sp27)) :=
  propLogic21 _ _ _ Shared03.fact455 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1037 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic21 _ _ _ Shared03.fact453 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1038 : ¬(T2Space (sp27)) :=
  propLogic21 _ _ _ Shared03.fact456 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1039 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic27 _ _ _ Shared03.fact190 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1040 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic16 _ _ _ fact1039 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1041 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic27 _ _ _ Shared03.fact623 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1042 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic16 _ _ _ fact1041 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1043 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic27 _ _ _ Shared03.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic16 _ _ _ fact1043 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic21 _ _ _ Shared03.fact443 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic11 _ _ Shared01.fact1076 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic31 _ _ _ fact1046 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic16 _ _ _ fact1047 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic31 _ _ _ fact59 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic16 _ _ _ fact1049 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic31 _ _ _ fact61 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1052 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic16 _ _ _ fact1051 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1053 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic31 _ _ _ fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1054 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic16 _ _ _ fact1053 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1055 : CompactSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact170 fact65 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1056 : CompactSpace (sp27) :=
  propLogic73 _ _ _ Shared03.fact87 fact1055 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1057 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic31 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1058 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic16 _ _ _ fact1057 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1059 : ¬(PrespectralSpace (sp59)) :=
  propLogic31 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1060 : ¬(PrespectralSpace (sp27)) :=
  propLogic16 _ _ _ fact1059 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1061 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic72 _ _ _ Shared02.fact1376 fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1062 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic73 _ _ _ Shared03.fact448 fact1061 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1063 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic31 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic16 _ _ _ fact1063 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic21 _ _ _ Shared03.fact458 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1066 : ¬(Finite (sp27)) :=
  propLogic21 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1067 : Countable (sp72) :=
  propLogic13 _ _ Shared03.fact887 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact1068 : Countable (sp59) :=
  propLogic72 _ _ _ Shared03.fact186 fact1067 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1069 : Countable (sp27) :=
  propLogic73 _ _ _ Shared03.fact104 fact1068 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1070 : FirstCountableTopology (sp59) :=
  propLogic72 _ _ _ Shared03.fact614 fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1071 : FirstCountableTopology (sp27) :=
  propLogic73 _ _ _ Shared03.fact452 fact1070 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1072 : SecondCountableTopology (sp72) :=
  propLogic13 _ _ Shared03.fact1141 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact1073 : SecondCountableTopology (sp59) :=
  propLogic72 _ _ _ Shared03.fact621 fact1072 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1074 : SecondCountableTopology (sp27) :=
  propLogic73 _ _ _ Shared03.fact451 fact1073 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1075 : ¬(BaireSpace (sp59)) :=
  propLogic27 _ _ _ Shared03.fact599 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1076 : ¬(BaireSpace (sp27)) :=
  propLogic16 _ _ _ fact1075 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1077 : T0Space (sp59) :=
  propLogic72 _ _ _ Shared03.fact230 fact83 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1078 : T0Space (sp27) :=
  propLogic73 _ _ _ Shared03.fact142 fact1077 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact1079 : TopologyByExample.TDSpace (sp59) :=
  propLogic72 _ _ _ Shared03.fact626 fact48 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1080 : ¬(T1Space (sp59)) :=
  propLogic27 _ _ _ Shared03.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1081 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic27 _ _ _ Shared02.fact1072 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1082 : ¬(T2Space (sp59)) :=
  propLogic27 _ _ _ Shared02.fact1088 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic31 _ _ _ fact56 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic27 _ _ _ Shared02.fact1092 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1085 : ¬(Finite (sp59)) :=
  propLogic27 _ _ _ Shared02.fact1067 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp72)))
private theorem fact1086 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact749 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : ¬(T1Space (sp39)) :=
  propLogic28 _ _ _ Shared03.fact751 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1088 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact743 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1089 : ¬(T2Space (sp39)) :=
  propLogic28 _ _ _ Shared03.fact753 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1090 : TopologyByExample.DSpace (sp72) :=
  propLogic13 _ _ Shared03.fact1078 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact1091 : TopologyByExample.DSpace (sp39) :=
  propLogic30 _ _ _ fact1090 Shared03.fact736 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact754 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1093 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact748 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic28 _ _ _ Shared03.fact719 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact746 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact722 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact724 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1098 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic26 _ _ _ fact63 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1099 : CompactSpace (sp39) :=
  propLogic30 _ _ _ fact65 Shared03.fact729 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1100 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic26 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : ¬(PrespectralSpace (sp39)) :=
  propLogic26 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1102 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic30 _ _ _ fact71 Shared03.fact727 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic26 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact757 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : ¬(Finite (sp39)) :=
  propLogic28 _ _ _ Shared03.fact740 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : Countable (sp39) :=
  propLogic30 _ _ _ fact1067 Shared03.fact735 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : FirstCountableTopology (sp39) :=
  propLogic30 _ _ _ fact78 Shared03.fact741 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : SecondCountableTopology (sp39) :=
  propLogic30 _ _ _ fact1072 Shared03.fact747 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1109 : ¬(BaireSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact723 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1110 : T0Space (sp39) :=
  propLogic30 _ _ _ fact83 Shared03.fact750 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : TopologyByExample.TDSpace (sp66) :=
  propLogic72 _ _ _ Shared03.fact582 fact48 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1112 : ¬(T1Space (sp72)) :=
  have _h2386 : Nonempty ℚ := condition92
  propLogic14 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1113 : ¬(T1Space (sp66)) :=
  propLogic31 _ _ _ fact1112 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact742 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1115 : ¬(T2Space (sp66)) :=
  propLogic27 _ _ _ Shared03.fact752 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1116 : TopologyByExample.DSpace (sp66) :=
  propLogic72 _ _ _ Shared03.fact555 fact1090 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1117 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact578 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1118 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact579 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic27 _ _ _ Shared03.fact718 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1120 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact745 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1121 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact721 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1122 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact720 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1123 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic31 _ _ _ fact63 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1124 : CompactSpace (sp66) :=
  propLogic72 _ _ _ Shared03.fact728 fact65 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1125 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic31 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1126 : ¬(PrespectralSpace (sp66)) :=
  propLogic31 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1127 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic72 _ _ _ Shared01.fact332 fact71 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic31 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact756 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1130 : ¬(Finite (sp66)) :=
  propLogic27 _ _ _ Shared03.fact739 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1131 : Countable (sp66) :=
  propLogic72 _ _ _ Shared03.fact540 fact1067 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1132 : FirstCountableTopology (sp66) :=
  propLogic72 _ _ _ Shared03.fact563 fact78 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1133 : SecondCountableTopology (sp66) :=
  propLogic72 _ _ _ Shared03.fact562 fact1072 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1134 : ¬(BaireSpace (sp66)) :=
  propLogic27 _ _ _ Shared03.fact544 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1135 : T0Space (sp66) :=
  propLogic72 _ _ _ Shared03.fact586 fact83 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp72)))
private theorem fact1136 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic27 _ _ _ Shared03.fact138 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1137 : ¬(T1Space (sp54)) :=
  propLogic27 _ _ _ Shared03.fact455 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1138 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic27 _ _ _ Shared03.fact453 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1139 : ¬(T2Space (sp54)) :=
  propLogic27 _ _ _ Shared03.fact456 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1140 : TopologyByExample.DSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact444 fact1090 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1141 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic13 _ _ Shared03.fact1094 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1142 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact446 fact1141 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1143 : TopologyByExample.SoberSpace (sp72) :=
  propLogic13 _ _ Shared03.fact903 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1144 : TopologyByExample.SoberSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact445 fact1143 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic27 _ _ _ Shared03.fact443 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1146 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic31 _ _ _ fact1046 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ _ fact59 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1148 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ _ fact61 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1149 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic31 _ _ _ fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1150 : CompactSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact87 fact65 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1151 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic31 _ _ _ fact67 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1152 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ _ fact69 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1153 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact448 fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ _ fact73 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic27 _ _ _ Shared03.fact458 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1156 : ¬(Finite (sp54)) :=
  propLogic27 _ _ _ Shared03.fact450 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1157 : Countable (sp54) :=
  propLogic72 _ _ _ Shared03.fact104 fact1067 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1158 : FirstCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared03.fact452 fact78 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1159 : SecondCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared03.fact451 fact1072 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1160 : ¬(BaireSpace (sp54)) :=
  propLogic31 _ _ _ fact81 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1161 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared03.fact142 fact83 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp72)))
private theorem fact1162 : ¬(TopologyByExample.KCSpace (sp72)) :=
  have _h2486 : Nonempty ℚ := condition92
  propLogic14 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1163 : ¬(T2Space (sp72)) :=
  have _h2489 : Nonempty ℚ := condition92
  propLogic14 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp72)) :=
  have _h2492 : Nonempty ℚ := condition92
  propLogic14 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1165 : ¬(Finite (sp72)) :=
  propLogic11 _ _ Shared02.fact516 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1166 : TopologyByExample.TDSpace (sp19) :=
  propLogic6 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1167 : Nonempty (sp44) := by
  have h2500 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h2500
  have h2499 : Nonempty (sp44) := inferInstance
  exact h2499
private theorem fact1168 : ¬(T1Space (sp19)) :=
  have _h2501 : Nonempty (sp44) := condition1167
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2504 : Nonempty (sp44) := condition1167
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1170 : ¬(T2Space (sp19)) :=
  have _h2507 : Nonempty (sp44) := condition1167
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1171 : TopologyByExample.DSpace (sp19) :=
  propLogic6 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic18 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1173 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic18 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic17 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic24 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic18 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic18 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1178 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic18 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1179 : ¬(CompactSpace (sp19)) :=
  propLogic18 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1180 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic18 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1181 : ¬(PrespectralSpace (sp19)) :=
  propLogic18 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic18 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic18 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2536 : Nonempty (sp44) := condition1167
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1185 : ¬(Finite (sp19)) :=
  propLogic18 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1186 : Countable (sp19) :=
  propLogic6 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1187 : ¬(FirstCountableTopology (sp19)) :=
  propLogic18 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1188 : ¬(SecondCountableTopology (sp19)) :=
  propLogic18 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1189 : BaireSpace (sp19) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1190 : T0Space (sp19) :=
  propLogic6 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1191 : TopologyByExample.TDSpace (sp18) :=
  propLogic6 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1192 : Nonempty (sp43) := by
  have h2554 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h2554
  have h2553 : Nonempty (sp43) := inferInstance
  exact h2553
private theorem fact1193 : ¬(T1Space (sp18)) :=
  have _h2555 : Nonempty (sp43) := condition1192
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2558 : Nonempty (sp43) := condition1192
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1195 : ¬(T2Space (sp18)) :=
  have _h2561 : Nonempty (sp43) := condition1192
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1196 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic18 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1197 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic18 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1198 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic18 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1199 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic17 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1200 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic24 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1201 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic18 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1202 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic18 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1203 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic18 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1204 : ¬(CompactSpace (sp18)) :=
  propLogic18 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1205 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic18 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1206 : ¬(PrespectralSpace (sp18)) :=
  propLogic18 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1207 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic6 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic18 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2590 : Nonempty (sp43) := condition1192
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1210 : ¬(Finite (sp18)) :=
  propLogic18 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1211 : Countable (sp18) :=
  propLogic6 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1212 : ¬(FirstCountableTopology (sp18)) :=
  propLogic18 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1213 : ¬(SecondCountableTopology (sp18)) :=
  propLogic18 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1214 : BaireSpace (sp18) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1215 : T0Space (sp18) :=
  propLogic6 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1216 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ fact111 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1217 : ¬(T1Space (sp20)) :=
  have _h2607 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp47)))
private theorem fact1218 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2610 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp47)))
private theorem fact1219 : ¬(T2Space (sp20)) :=
  have _h2613 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp47)))
private theorem fact1220 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic18 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1221 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ fact116 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1222 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ fact117 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1223 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic17 _ _ fact121 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1224 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic24 _ _ _ fact123 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1225 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1226 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact127 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1227 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic18 _ _ fact128 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1228 : ¬(CompactSpace (sp20)) :=
  propLogic18 _ _ fact130 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1229 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic18 _ _ fact131 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1230 : ¬(PrespectralSpace (sp20)) :=
  propLogic18 _ _ fact133 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1231 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ fact134 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1232 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact136 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1233 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2642 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact1234 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact140 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1235 : ¬(Countable (sp20)) :=
  propLogic18 _ _ fact142 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1236 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact143 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1237 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact145 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1238 : BaireSpace (sp20) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1239 : T0Space (sp20) :=
  propLogic6 _ _ fact147 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1240 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic18 _ _ fact172 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1241 : ¬(T1Space (sp13)) :=
  have _h2659 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1242 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2662 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1243 : ¬(T2Space (sp13)) :=
  have _h2665 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1244 : TopologyByExample.DSpace (sp13) :=
  propLogic6 _ _ fact177 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic18 _ _ fact178 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic18 _ _ fact179 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic17 _ _ fact180 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1248 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic24 _ _ _ fact181 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic18 _ _ fact182 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic18 _ _ fact183 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1251 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic18 _ _ fact186 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1252 : ¬(CompactSpace (sp13)) :=
  propLogic18 _ _ fact188 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1253 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic18 _ _ fact190 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1254 : ¬(PrespectralSpace (sp13)) :=
  propLogic18 _ _ fact192 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1255 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic18 _ _ fact194 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1256 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic18 _ _ fact196 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1257 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2694 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1258 : ¬(Finite (sp13)) :=
  propLogic18 _ _ fact198 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1259 : ¬(Countable (sp13)) :=
  propLogic18 _ _ fact200 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1260 : FirstCountableTopology (sp13) :=
  propLogic6 _ _ fact202 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1261 : SecondCountableTopology (sp13) :=
  propLogic6 _ _ fact204 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1262 : BaireSpace (sp13) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1263 : T0Space (sp13) :=
  propLogic6 _ _ fact207 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1264 : TopologyByExample.TDSpace (sp32) :=
  propLogic6 _ _ fact232 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1265 : Nonempty (sp58) := by
  have h2712 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h2712
  have h2711 : Nonempty (sp58) := inferInstance
  exact h2711
private theorem fact1266 : ¬(T1Space (sp32)) :=
  have _h2713 : Nonempty (sp58) := condition1265
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2716 : Nonempty (sp58) := condition1265
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1268 : ¬(T2Space (sp32)) :=
  have _h2719 : Nonempty (sp58) := condition1265
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1269 : TopologyByExample.DSpace (sp32) :=
  propLogic6 _ _ fact236 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic18 _ _ fact237 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic18 _ _ fact238 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic17 _ _ fact239 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1273 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic24 _ _ _ fact240 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic18 _ _ fact241 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic18 _ _ fact242 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1276 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic18 _ _ fact243 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1277 : ¬(CompactSpace (sp32)) :=
  propLogic18 _ _ fact244 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1278 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic18 _ _ fact245 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1279 : ¬(PrespectralSpace (sp32)) :=
  propLogic18 _ _ fact246 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1280 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic18 _ _ fact247 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic18 _ _ fact248 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2748 : Nonempty (sp58) := condition1265
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1283 : ¬(Finite (sp32)) :=
  propLogic18 _ _ fact250 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1284 : ¬(Countable (sp32)) :=
  propLogic18 _ _ fact251 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1285 : FirstCountableTopology (sp32) :=
  propLogic6 _ _ fact252 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1286 : SecondCountableTopology (sp32) :=
  propLogic6 _ _ fact253 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1287 : BaireSpace (sp32) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1288 : T0Space (sp32) :=
  propLogic6 _ _ fact255 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1289 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic11 _ _ fact293 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1290 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic11 _ _ fact298 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1291 : ¬(T1Space (sp7)) :=
  propLogic1 _ _ fact1290 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp7)))
private theorem fact1292 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic11 _ _ fact309 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1293 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic1 _ _ fact1292 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp7)))
private theorem fact1294 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1295 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h2777 : Nonempty (sp47) := condition294
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp47)))
private theorem fact1296 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic10 _ _ fact1295 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1297 : ¬(T2Space (sp7)) :=
  propLogic50 _ _ _ fact1294 fact1296 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic11 _ _ fact299 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic11 _ _ fact300 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic10 _ _ fact301 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic115 _ _ _ fact302 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic11 _ _ fact303 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic11 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1304 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic11 _ _ fact305 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1305 : CompactSpace (sp7) :=
  propLogic13 _ _ fact306 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1306 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic11 _ _ fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1307 : ¬(PrespectralSpace (sp7)) :=
  propLogic11 _ _ fact308 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1308 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic11 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1309 : PreconnectedSpace (sp7) :=
  propLogic5 _ _ fact1294 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp7)))
private theorem fact1310 : ¬(IndiscreteTopology (sp7)) :=
  propLogic3 _ _ fact1308 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp7)))
private theorem fact1311 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic33 _ _ _ fact1309 fact1310 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp7)))
private theorem fact1312 : ¬(Finite (sp7)) :=
  propLogic11 _ _ fact312 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1313 : ¬(Countable (sp7)) :=
  propLogic11 _ _ fact313 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1314 : FirstCountableTopology (sp7) :=
  propLogic13 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1315 : SecondCountableTopology (sp7) :=
  propLogic13 _ _ fact315 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1316 : BaireSpace (sp7) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1317 : T0Space (sp7) :=
  propLogic13 _ _ fact317 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1318 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic11 _ _ fact343 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1319 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1318 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1320 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic11 _ _ fact360 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1321 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1320 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp3)))
private theorem fact1322 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact1323 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h2834 : Nonempty (sp38) := condition345
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1324 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic10 _ _ fact1323 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact1325 : ¬(T2Space (sp3)) :=
  propLogic50 _ _ _ fact1322 fact1324 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1326 : TopologyByExample.DSpace (sp3) :=
  propLogic13 _ _ fact349 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1327 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic11 _ _ fact350 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1328 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic11 _ _ fact351 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1329 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic10 _ _ fact352 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1330 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic115 _ _ _ fact353 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1331 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic11 _ _ fact354 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1332 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic11 _ _ fact355 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1333 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic11 _ _ fact356 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1334 : CompactSpace (sp3) :=
  propLogic13 _ _ fact357 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1335 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic11 _ _ fact358 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1336 : ¬(PrespectralSpace (sp3)) :=
  propLogic11 _ _ fact359 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic11 _ _ fact361 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1338 : PreconnectedSpace (sp3) :=
  propLogic5 _ _ fact1322 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1339 : ¬(IndiscreteTopology (sp3)) :=
  propLogic3 _ _ fact1337 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1340 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic33 _ _ _ fact1338 fact1339 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1341 : ¬(Finite (sp3)) :=
  propLogic11 _ _ fact363 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1342 : ¬(Countable (sp3)) :=
  propLogic11 _ _ fact364 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1343 : FirstCountableTopology (sp3) :=
  propLogic13 _ _ fact365 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1344 : SecondCountableTopology (sp3) :=
  propLogic13 _ _ fact366 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1345 : BaireSpace (sp3) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1346 : T0Space (sp3) :=
  propLogic13 _ _ fact368 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1347 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact370 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1348 : Nonempty (CofiniteTopology ℕ) := by
  have h2885 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2885
  have h2884 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2885
    exact (inferInstance))
  exact h2884
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1349 : Nonempty (sp41) := by
  have h2886 : Nonempty (CofiniteTopology ℕ) := condition1348
  let : Nonempty (CofiniteTopology ℕ) := h2886
  have h2883 : Nonempty (sp41) := inferInstance
  exact h2883
private theorem fact1350 : ¬(T1Space (sp17)) :=
  have _h2887 : Nonempty (sp41) := condition1349
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1351 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2890 : Nonempty (sp41) := condition1349
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1352 : ¬(T2Space (sp17)) :=
  have _h2893 : Nonempty (sp41) := condition1349
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1353 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact376 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1354 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic18 _ _ fact377 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1355 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic18 _ _ fact378 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1356 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic17 _ _ fact379 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic24 _ _ _ fact380 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1358 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic18 _ _ fact381 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1359 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic18 _ _ fact382 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1360 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic18 _ _ fact384 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1361 : CompactSpace (sp17) :=
  propLogic6 _ _ fact386 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1362 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic18 _ _ fact388 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1363 : ¬(PrespectralSpace (sp17)) :=
  propLogic18 _ _ fact390 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1364 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic18 _ _ fact392 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1365 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic18 _ _ fact394 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1366 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2922 : Nonempty (sp41) := condition1349
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1367 : ¬(Finite (sp17)) :=
  propLogic18 _ _ fact396 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1368 : ¬(Countable (sp17)) :=
  propLogic18 _ _ fact398 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1369 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact400 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1370 : SecondCountableTopology (sp17) :=
  propLogic6 _ _ fact402 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1371 : BaireSpace (sp17) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1372 : T0Space (sp17) :=
  propLogic6 _ _ fact405 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1373 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic18 _ _ Shared00.fact1032 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1374 : ¬(T1Space (sp25)) :=
  have _h2939 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1375 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2942 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1376 : ¬(T2Space (sp25)) :=
  have _h2945 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1377 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic18 _ _ Shared00.fact1020 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic18 _ _ Shared00.fact1038 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic18 _ _ Shared00.fact1030 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic17 _ _ fact120 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic24 _ _ _ fact122 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic18 _ _ fact124 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1383 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic18 _ _ fact126 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic6 _ _ Shared00.fact1018 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1385 : ¬(CompactSpace (sp25)) :=
  propLogic18 _ _ fact129 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1386 : LocallyCompactSpace (sp25) :=
  propLogic6 _ _ Shared00.fact1026 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1387 : ¬(PrespectralSpace (sp25)) :=
  propLogic18 _ _ fact132 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1388 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic18 _ _ Shared00.fact1014 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic18 _ _ fact135 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1390 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2974 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1391 : ¬(Finite (sp25)) :=
  propLogic18 _ _ fact139 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1392 : ¬(Countable (sp25)) :=
  propLogic18 _ _ fact141 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1393 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ Shared00.fact1023 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1394 : SecondCountableTopology (sp25) :=
  propLogic6 _ _ fact144 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1395 : BaireSpace (sp25) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1396 : T0Space (sp25) :=
  propLogic6 _ _ Shared00.fact1033 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic11 _ _ fact466 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1398 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic11 _ _ fact471 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1399 : ¬(T1Space (sp9)) :=
  propLogic1 _ _ fact1398 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp9)))
private theorem fact1400 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic11 _ _ fact482 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1400 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1402 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1403 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h3003 : Nonempty (sp50) := condition467
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1404 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic10 _ _ fact1403 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1405 : ¬(T2Space (sp9)) :=
  propLogic50 _ _ _ fact1402 fact1404 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic11 _ _ fact472 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic11 _ _ fact473 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1408 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic10 _ _ fact474 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1409 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic115 _ _ _ fact475 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1410 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic11 _ _ fact476 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1411 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic11 _ _ fact477 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1412 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic13 _ _ fact478 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1413 : CompactSpace (sp9) :=
  propLogic13 _ _ fact479 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1414 : LocallyCompactSpace (sp9) :=
  propLogic13 _ _ fact480 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1415 : ¬(PrespectralSpace (sp9)) :=
  propLogic11 _ _ fact481 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1416 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic11 _ _ fact483 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1417 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic50 _ _ _ fact1414 fact1415 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp9)))
private theorem fact1418 : ¬(Finite (sp9)) :=
  propLogic11 _ _ fact485 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1419 : ¬(Countable (sp9)) :=
  propLogic11 _ _ fact486 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1420 : FirstCountableTopology (sp9) :=
  propLogic13 _ _ fact487 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1421 : SecondCountableTopology (sp9) :=
  propLogic13 _ _ fact488 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1422 : BaireSpace (sp9) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1423 : T0Space (sp9) :=
  propLogic13 _ _ fact490 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1424 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic18 _ _ fact516 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1425 : ¬(T1Space (sp53)) :=
  have _h3046 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1426 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h3049 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1427 : ¬(T2Space (sp53)) :=
  have _h3052 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1428 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic18 _ _ fact520 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1429 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic18 _ _ fact521 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1430 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic18 _ _ fact522 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1431 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic17 _ _ fact523 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1432 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic24 _ _ _ fact524 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1433 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic18 _ _ fact525 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1434 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic18 _ _ fact526 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1435 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic18 _ _ fact527 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1436 : ¬(CompactSpace (sp53)) :=
  propLogic18 _ _ fact528 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1437 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic18 _ _ fact529 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1438 : ¬(PrespectralSpace (sp53)) :=
  propLogic18 _ _ fact530 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1439 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic6 _ _ fact531 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1440 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic18 _ _ fact532 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1441 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h3081 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1442 : ¬(Finite (sp53)) :=
  propLogic18 _ _ fact534 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1443 : ¬(Countable (sp53)) :=
  propLogic18 _ _ fact535 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1444 : FirstCountableTopology (sp53) :=
  propLogic6 _ _ fact536 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1445 : SecondCountableTopology (sp53) :=
  propLogic6 _ _ fact537 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1446 : BaireSpace (sp53) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1447 : T0Space (sp53) :=
  propLogic6 _ _ fact539 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1448 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic11 _ _ fact540 («conditional_rule.closed-extension-t-d» (X := (sp55)))
private theorem fact1449 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic11 _ _ fact545 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1450 : ¬(T1Space (sp30)) :=
  propLogic1 _ _ fact1449 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp30)))
private theorem fact1451 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic11 _ _ fact546 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1452 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic3 _ _ fact1451 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1453 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp55)))
private theorem fact1454 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp55)) :=
  have _h3110 : Nonempty (sp68) := condition541
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1455 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic10 _ _ fact1454 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp55)))
private theorem fact1456 : ¬(T2Space (sp30)) :=
  propLogic50 _ _ _ fact1453 fact1455 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1457 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic11 _ _ fact547 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1458 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic10 _ _ fact548 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1459 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic115 _ _ _ fact549 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1460 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic11 _ _ fact550 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1461 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic11 _ _ fact551 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1462 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic11 _ _ fact552 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1463 : CompactSpace (sp30) :=
  propLogic13 _ _ fact553 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1464 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic11 _ _ fact554 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1465 : ¬(PrespectralSpace (sp30)) :=
  propLogic11 _ _ fact555 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1466 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic13 _ _ fact556 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1467 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic11 _ _ fact557 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1468 : PreconnectedSpace (sp30) :=
  propLogic5 _ _ fact1453 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp30)))
private theorem fact1469 : ¬(IndiscreteTopology (sp30)) :=
  propLogic3 _ _ fact1467 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp30)))
private theorem fact1470 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic33 _ _ _ fact1468 fact1469 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp30)))
private theorem fact1471 : ¬(Finite (sp30)) :=
  propLogic11 _ _ fact559 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1472 : ¬(Countable (sp30)) :=
  propLogic11 _ _ fact560 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1473 : FirstCountableTopology (sp30) :=
  propLogic13 _ _ fact561 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1474 : SecondCountableTopology (sp30) :=
  propLogic13 _ _ fact562 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1475 : BaireSpace (sp30) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1476 : T0Space (sp30) :=
  propLogic13 _ _ fact564 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1477 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic18 _ _ fact646 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1478 : ¬(T1Space (sp10)) :=
  have _h3157 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h3160 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1480 : ¬(T2Space (sp10)) :=
  have _h3163 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1481 : TopologyByExample.DSpace (sp10) :=
  propLogic6 _ _ fact651 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1482 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic18 _ _ fact652 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1483 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic18 _ _ fact653 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic17 _ _ fact654 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic24 _ _ _ fact655 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic18 _ _ fact656 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic18 _ _ fact657 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1488 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic18 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1489 : ¬(CompactSpace (sp10)) :=
  propLogic18 _ _ fact662 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1490 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic18 _ _ fact664 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1491 : ¬(PrespectralSpace (sp10)) :=
  propLogic18 _ _ fact666 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1492 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic18 _ _ fact668 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic18 _ _ fact670 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h3192 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1495 : ¬(Finite (sp10)) :=
  propLogic18 _ _ fact672 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1496 : Countable (sp10) :=
  propLogic6 _ _ fact674 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1497 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact676 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1498 : SecondCountableTopology (sp10) :=
  propLogic6 _ _ fact678 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1499 : BaireSpace (sp10) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1500 : T0Space (sp10) :=
  propLogic6 _ _ fact681 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1501 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic11 _ _ fact807 («conditional_rule.closed-extension-t-d» (X := (sp11)))
private theorem fact1502 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1501 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1503 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic11 _ _ fact824 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1503 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1505 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (sp11)))
private theorem fact1506 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h3219 : Nonempty (sp35) := condition809
  propLogic14 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1507 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic10 _ _ fact1506 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp11)))
private theorem fact1508 : ¬(T2Space (sp2)) :=
  propLogic50 _ _ _ fact1505 fact1507 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1509 : TopologyByExample.DSpace (sp2) :=
  propLogic13 _ _ fact813 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1510 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic11 _ _ fact814 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1511 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic11 _ _ fact815 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic10 _ _ fact816 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1513 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic115 _ _ _ fact817 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1514 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic11 _ _ fact818 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1515 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic11 _ _ fact819 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1516 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic11 _ _ fact820 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1517 : CompactSpace (sp2) :=
  propLogic13 _ _ fact821 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1518 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic11 _ _ fact822 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1519 : ¬(PrespectralSpace (sp2)) :=
  propLogic11 _ _ fact823 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1520 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic11 _ _ fact825 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1521 : PreconnectedSpace (sp2) :=
  propLogic5 _ _ fact1505 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1522 : ¬(IndiscreteTopology (sp2)) :=
  propLogic3 _ _ fact1520 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1523 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic33 _ _ _ fact1521 fact1522 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1524 : ¬(Finite (sp2)) :=
  propLogic11 _ _ fact827 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1525 : Countable (sp2) :=
  propLogic13 _ _ fact828 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1526 : FirstCountableTopology (sp2) :=
  propLogic13 _ _ fact829 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1527 : SecondCountableTopology (sp2) :=
  propLogic13 _ _ fact830 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1528 : BaireSpace (sp2) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1529 : T0Space (sp2) :=
  propLogic13 _ _ fact832 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1530 : TopologyByExample.TDSpace (sp16) :=
  propLogic6 _ _ fact833 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1531 : Nonempty (sp40) := by
  have h3269 : Nonempty (CofiniteTopology ℕ) := condition1348
  let : Nonempty (CofiniteTopology ℕ) := h3269
  have h3268 : Nonempty (sp40) := inferInstance
  exact h3268
private theorem fact1532 : ¬(T1Space (sp16)) :=
  have _h3270 : Nonempty (sp40) := condition1531
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1533 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3273 : Nonempty (sp40) := condition1531
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1534 : ¬(T2Space (sp16)) :=
  have _h3276 : Nonempty (sp40) := condition1531
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1535 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact839 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1536 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic18 _ _ fact840 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1537 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic18 _ _ fact841 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1538 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic17 _ _ fact842 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1539 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic24 _ _ _ fact843 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1540 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ fact844 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1541 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic18 _ _ fact845 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1542 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic18 _ _ fact846 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1543 : CompactSpace (sp16) :=
  propLogic6 _ _ fact847 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1544 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic18 _ _ fact848 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1545 : ¬(PrespectralSpace (sp16)) :=
  propLogic18 _ _ fact849 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1546 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic18 _ _ fact850 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1547 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic18 _ _ fact851 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1548 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3305 : Nonempty (sp40) := condition1531
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1549 : ¬(Finite (sp16)) :=
  propLogic18 _ _ fact853 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1550 : Countable (sp16) :=
  propLogic6 _ _ fact854 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1551 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact855 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1552 : SecondCountableTopology (sp16) :=
  propLogic6 _ _ fact856 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1553 : BaireSpace (sp16) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1554 : T0Space (sp16) :=
  propLogic6 _ _ fact858 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1555 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic18 _ _ fact939 («conditional_rule.closed-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1556 : Nonempty (sp62) := by
  have h3323 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h3323
  have h3322 : Nonempty (sp62) := inferInstance
  exact h3322
private theorem fact1557 : ¬(T1Space (sp37)) :=
  have _h3324 : Nonempty (sp62) := condition1556
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1558 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3327 : Nonempty (sp62) := condition1556
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1559 : ¬(T2Space (sp37)) :=
  have _h3330 : Nonempty (sp62) := condition1556
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1560 : TopologyByExample.DSpace (sp37) :=
  propLogic6 _ _ fact943 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1561 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic18 _ _ fact944 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1562 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic18 _ _ fact945 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1563 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic17 _ _ fact946 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1564 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic24 _ _ _ fact947 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1565 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic18 _ _ fact948 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1566 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic18 _ _ fact949 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1567 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic18 _ _ fact950 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1568 : ¬(CompactSpace (sp37)) :=
  propLogic18 _ _ fact951 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1569 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic18 _ _ fact952 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1570 : ¬(PrespectralSpace (sp37)) :=
  propLogic18 _ _ fact953 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1571 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic6 _ _ fact954 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1572 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic18 _ _ fact955 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1573 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3359 : Nonempty (sp62) := condition1556
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1574 : ¬(Finite (sp37)) :=
  propLogic18 _ _ fact957 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1575 : Countable (sp37) :=
  propLogic6 _ _ fact958 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1576 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ fact959 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1577 : SecondCountableTopology (sp37) :=
  propLogic6 _ _ fact960 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1578 : BaireSpace (sp37) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1579 : T0Space (sp37) :=
  propLogic6 _ _ fact962 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1580 : TopologyByExample.TDSpace (sp64) :=
  propLogic6 _ _ fact987 («conditional_rule.closed-extension-t-d» (X := (sp73)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1581 : Nonempty (sp73) := by
  have h3377 : Nonempty ℚ := condition92
  let : Nonempty ℚ := h3377
  have h3376 : Nonempty (sp73) := inferInstance
  exact h3376
private theorem fact1582 : ¬(T1Space (sp64)) :=
  have _h3378 : Nonempty (sp73) := condition1581
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp73)))
private theorem fact1583 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3381 : Nonempty (sp73) := condition1581
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp73)))
private theorem fact1584 : ¬(T2Space (sp64)) :=
  have _h3384 : Nonempty (sp73) := condition1581
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp73)))
private theorem fact1585 : TopologyByExample.DSpace (sp64) :=
  propLogic6 _ _ fact991 («conditional_rule.closed-extension-d-space» (X := (sp73)))
private theorem fact1586 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic18 _ _ fact992 («conditional_rule.closed-extension-well-filtered» (X := (sp73)))
private theorem fact1587 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic18 _ _ fact993 («conditional_rule.closed-extension-sober» (X := (sp73)))
private theorem fact1588 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic17 _ _ fact994 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp73)))
private theorem fact1589 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic24 _ _ _ fact995 («conditional_rule.closed-extension-scott» (X := (sp73)))
private theorem fact1590 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic18 _ _ fact996 («conditional_rule.closed-extension-b-space» (X := (sp73)))
private theorem fact1591 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic18 _ _ fact997 («conditional_rule.closed-extension-c-space» (X := (sp73)))
private theorem fact1592 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic18 _ _ fact998 («conditional_rule.closed-extension-core-compact» (X := (sp73)))
private theorem fact1593 : ¬(CompactSpace (sp64)) :=
  propLogic18 _ _ fact999 («conditional_rule.closed-extension-compact» (X := (sp73)))
private theorem fact1594 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic18 _ _ fact1000 («conditional_rule.closed-extension-locally-compact» (X := (sp73)))
private theorem fact1595 : ¬(PrespectralSpace (sp64)) :=
  propLogic18 _ _ fact1001 («conditional_rule.closed-extension-compact-open-basis» (X := (sp73)))
private theorem fact1596 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic6 _ _ fact1002 («conditional_rule.closed-extension-coherent» (X := (sp73)))
private theorem fact1597 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic18 _ _ fact1003 («conditional_rule.closed-extension-noetherian» (X := (sp73)))
private theorem fact1598 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3413 : Nonempty (sp73) := condition1581
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact1599 : ¬(Finite (sp64)) :=
  propLogic18 _ _ fact1005 («conditional_rule.closed-extension-finite» (X := (sp73)))
private theorem fact1600 : Countable (sp64) :=
  propLogic6 _ _ fact1006 («conditional_rule.closed-extension-countable» (X := (sp73)))
private theorem fact1601 : FirstCountableTopology (sp64) :=
  propLogic6 _ _ fact1007 («conditional_rule.closed-extension-first-countable» (X := (sp73)))
private theorem fact1602 : SecondCountableTopology (sp64) :=
  propLogic6 _ _ fact1008 («conditional_rule.closed-extension-second-countable» (X := (sp73)))
private theorem fact1603 : BaireSpace (sp64) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp73)))
private theorem fact1604 : T0Space (sp64) :=
  propLogic6 _ _ fact1010 («conditional_rule.closed-extension-t0» (X := (sp73)))
private theorem fact1605 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic18 _ _ fact1086 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1606 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3433 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1607 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3432 : Nonempty (CofiniteTopology ℕ) := condition1348
  let : Nonempty (CofiniteTopology ℕ) := h3432
  have h3434 : Nonempty TopologyByExample.NatTopScottSpace := condition1606
  let : Nonempty TopologyByExample.NatTopScottSpace := h3434
  have h3431 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1608 : Nonempty (sp39) := by
  have h3435 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1607
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3435
  have h3430 : Nonempty (sp39) := inferInstance
  exact h3430
private theorem fact1609 : ¬(T1Space (sp14)) :=
  have _h3436 : Nonempty (sp39) := condition1608
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1610 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3439 : Nonempty (sp39) := condition1608
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1611 : ¬(T2Space (sp14)) :=
  have _h3442 : Nonempty (sp39) := condition1608
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1612 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact1091 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1613 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic18 _ _ fact1092 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1614 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic18 _ _ fact1093 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1615 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic17 _ _ fact1094 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1616 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic24 _ _ _ fact1095 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1617 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic18 _ _ fact1096 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1618 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic18 _ _ fact1097 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1619 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic18 _ _ fact1098 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1620 : CompactSpace (sp14) :=
  propLogic6 _ _ fact1099 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1621 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic18 _ _ fact1100 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1622 : ¬(PrespectralSpace (sp14)) :=
  propLogic18 _ _ fact1101 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1623 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic6 _ _ fact1102 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1624 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic18 _ _ fact1103 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3471 : Nonempty (sp39) := condition1608
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1626 : ¬(Finite (sp14)) :=
  propLogic18 _ _ fact1105 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1627 : Countable (sp14) :=
  propLogic6 _ _ fact1106 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1628 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact1107 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1629 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact1108 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1630 : BaireSpace (sp14) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1631 : T0Space (sp14) :=
  propLogic6 _ _ fact1110 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1632 : TopologyByExample.TDSpace (sp42) :=
  propLogic6 _ _ fact1111 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1633 : Nonempty (sp66) := by
  have h3489 : Nonempty (CofiniteTopology ℕ) := condition1348
  let : Nonempty (CofiniteTopology ℕ) := h3489
  have h3488 : Nonempty (sp66) := inferInstance
  exact h3488
private theorem fact1634 : ¬(T1Space (sp42)) :=
  have _h3490 : Nonempty (sp66) := condition1633
  propLogic14 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1635 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3493 : Nonempty (sp66) := condition1633
  propLogic14 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1636 : ¬(T2Space (sp42)) :=
  have _h3496 : Nonempty (sp66) := condition1633
  propLogic14 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1637 : TopologyByExample.DSpace (sp42) :=
  propLogic6 _ _ fact1116 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1638 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic18 _ _ fact1117 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1639 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic18 _ _ fact1118 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1640 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic17 _ _ fact1119 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1641 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic24 _ _ _ fact1120 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1642 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic18 _ _ fact1121 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1643 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic18 _ _ fact1122 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1644 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic18 _ _ fact1123 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1645 : CompactSpace (sp42) :=
  propLogic6 _ _ fact1124 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1646 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic18 _ _ fact1125 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1647 : ¬(PrespectralSpace (sp42)) :=
  propLogic18 _ _ fact1126 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1648 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic6 _ _ fact1127 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1649 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic18 _ _ fact1128 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1650 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3525 : Nonempty (sp66) := condition1633
  propLogic14 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1651 : ¬(Finite (sp42)) :=
  propLogic18 _ _ fact1130 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1652 : Countable (sp42) :=
  propLogic6 _ _ fact1131 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1653 : FirstCountableTopology (sp42) :=
  propLogic6 _ _ fact1132 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1654 : SecondCountableTopology (sp42) :=
  propLogic6 _ _ fact1133 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1655 : BaireSpace (sp42) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1656 : T0Space (sp42) :=
  propLogic6 _ _ fact1135 («conditional_rule.closed-extension-t0» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1657 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h3541 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h3541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1658 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3544 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3545 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3544
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3545
  have h3543 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3544
    let h_nonempty := h3545
    exact (inferInstance))
  exact h3543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1659 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3542 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3542
  have h3546 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3546
  have h3540 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1660 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3548 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3548
private theorem fact1661 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3547 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic92 _ _ _ Shared02.fact396 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1662 : ¬(T2Space (sp12)) :=
  have _h3552 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3553 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic31 _ _ _ Shared02.fact403 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1663 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3557 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3558 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic70 _ _ _ _ _ Shared03.fact219 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1664 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  have _h3560 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3561 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic32 _ _ _ _ _ fact1663 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1665 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3565 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3566 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic21 _ _ _ Shared03.fact220 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1666 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  have _h3568 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3569 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic27 _ _ _ fact1665 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1667 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3573 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3574 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic21 _ _ _ Shared03.fact65 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1668 : ¬(AlexandrovDiscrete (sp12)) :=
  have _h3576 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3577 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic27 _ _ _ fact1667 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1669 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3581 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3582 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic70 _ _ _ _ _ Shared03.fact212 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1670 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  have _h3584 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3585 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic32 _ _ _ _ _ fact1669 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1671 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3589 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3590 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic21 _ _ _ Shared03.fact72 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1672 : ¬(TopologyByExample.BSpace (sp12)) :=
  have _h3592 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3593 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic27 _ _ _ fact1671 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1673 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3597 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3598 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic21 _ _ _ Shared03.fact71 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1674 : ¬(TopologyByExample.CSpace (sp12)) :=
  have _h3600 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3601 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic27 _ _ _ fact1673 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1675 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic20 _ _ _ Shared03.fact11 Shared03.fact1176 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1676 : LocallyCompactSpace (sp12) :=
  propLogic29 _ _ _ fact1675 Shared03.fact640 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1677 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3609 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3610 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic16 _ _ _ Shared02.fact1468 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1678 : ¬(PrespectralSpace (sp12)) :=
  have _h3612 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3613 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic27 _ _ _ fact1677 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1679 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  have _h3616 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3617 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic56 _ _ _ _ _ Shared03.fact649 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1680 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  have _h3620 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3621 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic31 _ _ _ Shared02.fact397 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1681 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3624 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3625 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic31 _ _ _ Shared02.fact406 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1682 : ¬(Finite (sp12)) :=
  have _h3628 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3629 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic31 _ _ _ Shared02.fact394 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1683 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3633 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic10 _ _ Shared03.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1684 : ¬(FirstCountableTopology (sp12)) :=
  have _h3635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic10 _ _ fact1683 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1685 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3639 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic10 _ _ Shared03.fact130 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1686 : ¬(SecondCountableTopology (sp12)) :=
  have _h3641 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic10 _ _ fact1685 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1687 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3645 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1657
  have _h3646 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1658
  propLogic69 _ _ _ _ _ _ _ Shared03.fact29 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1688 : ¬(BaireSpace (sp12)) :=
  have _h3648 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1659
  have _h3649 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1660
  propLogic59 _ _ _ _ _ _ _ fact1687 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1689 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact1475 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1690 : ¬(T1Space (sp46)) :=
  propLogic16 _ _ _ Shared00.fact1128 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1691 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic21 _ _ _ Shared02.fact16 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1692 : ¬(T2Space (sp46)) :=
  propLogic21 _ _ _ Shared03.fact31 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1693 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact1470 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1694 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic21 _ _ _ Shared03.fact219 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1695 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic21 _ _ _ Shared03.fact220 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1696 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic21 _ _ _ Shared03.fact65 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1697 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic21 _ _ _ Shared03.fact212 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1698 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic21 _ _ _ Shared03.fact72 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1699 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic21 _ _ _ Shared03.fact71 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1700 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic73 _ _ _ Shared03.fact12 Shared03.fact1177 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1701 : CompactSpace (sp46) :=
  propLogic73 _ _ _ Shared03.fact28 Shared03.fact1171 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1702 : LocallyCompactSpace (sp46) :=
  propLogic73 _ _ _ Shared03.fact11 Shared03.fact1176 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1703 : ¬(PrespectralSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact1468 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1704 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic73 _ _ _ Shared02.fact6 Shared01.fact155 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1705 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic16 _ _ _ Shared01.fact178 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1706 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic21 _ _ _ Shared02.fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1707 : ¬(Finite (sp46)) :=
  propLogic21 _ _ _ Shared03.fact194 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1708 : Countable (sp46) :=
  propLogic73 _ _ _ Shared03.fact3 Shared03.fact1183 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1709 : ¬(FirstCountableTopology (sp46)) :=
  propLogic21 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1710 : ¬(SecondCountableTopology (sp46)) :=
  propLogic21 _ _ _ Shared03.fact130 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1711 : ¬(BaireSpace (sp46)) :=
  propLogic21 _ _ _ Shared03.fact29 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1712 : T0Space (sp46) :=
  propLogic73 _ _ _ Shared03.fact25 Shared03.fact1186 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1713 : ¬(T1Space (sp21)) :=
  propLogic31 _ _ _ Shared03.fact629 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1714 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic31 _ _ _ Shared02.fact1072 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1715 : ¬(T2Space (sp21)) :=
  propLogic31 _ _ _ Shared02.fact1088 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1716 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic73 _ _ _ Shared03.fact80 Shared01.fact155 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1717 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic72 _ _ _ fact1716 Shared02.fact1376 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1718 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ _ Shared03.fact124 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1719 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic27 _ _ _ fact1718 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1720 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic31 _ _ _ Shared02.fact1092 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1721 : ¬(Finite (sp21)) :=
  propLogic31 _ _ _ Shared02.fact1067 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1722 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact185 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1723 : ¬(T1Space (sp23)) :=
  propLogic21 _ _ _ Shared01.fact187 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1724 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact176 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1725 : ¬(T2Space (sp23)) :=
  propLogic21 _ _ _ Shared01.fact188 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1726 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact167 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1727 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact189 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1728 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact183 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1729 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic21 _ _ _ Shared01.fact152 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1730 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic16 _ _ _ Shared03.fact127 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1731 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact153 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1732 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ Shared03.fact1175 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1733 : TopologyByExample.CSpace (sp23) :=
  propLogic73 _ _ _ fact1732 Shared03.fact647 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1734 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic73 _ _ _ Shared03.fact1178 Shared03.fact93 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1735 : CompactSpace (sp23) :=
  propLogic73 _ _ _ Shared03.fact1172 Shared03.fact86 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1736 : LocallyCompactSpace (sp23) :=
  propLogic73 _ _ _ Shared01.fact177 Shared03.fact92 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1737 : ¬(PrespectralSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact159 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1738 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic73 _ _ _ Shared01.fact156 Shared03.fact80 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1739 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact179 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1740 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic21 _ _ _ Shared01.fact190 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1741 : ¬(Finite (sp23)) :=
  propLogic21 _ _ _ Shared01.fact171 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1742 : Countable (sp23) :=
  propLogic73 _ _ _ Shared03.fact1184 Shared03.fact103 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1743 : FirstCountableTopology (sp23) :=
  propLogic73 _ _ _ Shared01.fact174 Shared03.fact661 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1744 : SecondCountableTopology (sp23) :=
  propLogic73 _ _ _ Shared01.fact180 Shared03.fact102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1745 : BaireSpace (sp23) :=
  propLogic73 _ _ _ Shared03.fact1168 Shared03.fact639 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1746 : T0Space (sp23) :=
  propLogic73 _ _ _ Shared03.fact1187 Shared03.fact101 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1747 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1470 («conditional_rule.sum-t-d» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1748 : ¬(T1Space (sp0)) :=
  propLogic31 _ _ _ Shared00.fact909 («conditional_rule.sum-t1» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1749 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic31 _ _ _ Shared00.fact893 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1750 : ¬(T2Space (sp0)) :=
  propLogic31 _ _ _ Shared00.fact914 («conditional_rule.sum-t2» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1751 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1459 («conditional_rule.sum-d-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1752 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1473 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1753 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1468 («conditional_rule.sum-sober» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1754 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1445 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1755 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1465 («conditional_rule.sum-scott» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1756 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1447 («conditional_rule.sum-b-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1757 : TopologyByExample.CSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact1450 Shared01.fact1262 («conditional_rule.sum-c-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1758 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact1456 Shared03.fact1311 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1759 : ¬(CompactSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact1309 («conditional_rule.sum-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1760 : LocallyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact1463 Shared03.fact1317 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1761 : ¬(PrespectralSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1454 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1762 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact1307 («conditional_rule.sum-coherent» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1763 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic31 _ _ _ Shared03.fact1319 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1764 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ Shared00.fact917 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1765 : ¬(Finite (sp0)) :=
  propLogic31 _ _ _ Shared00.fact885 («conditional_rule.sum-finite» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1766 : Countable (sp0) :=
  propLogic72 _ _ _ Shared00.fact1458 Shared03.fact1313 («conditional_rule.sum-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1767 : FirstCountableTopology (sp0) :=
  propLogic72 _ _ _ Shared00.fact1461 Shared01.fact1276 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1768 : SecondCountableTopology (sp0) :=
  propLogic72 _ _ _ Shared00.fact1467 Shared01.fact1286 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1769 : ¬(BaireSpace (sp0)) :=
  propLogic27 _ _ _ Shared00.fact1448 («conditional_rule.sum-baire» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1770 : T0Space (sp0) :=
  propLogic72 _ _ _ Shared00.fact1472 Shared03.fact1324 («conditional_rule.sum-t0» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1771 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ _ fact1722 («conditional_rule.sum-t-d» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1772 : ¬(T1Space (sp1)) :=
  propLogic31 _ _ _ Shared00.fact909 («conditional_rule.sum-t1» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1773 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic31 _ _ _ Shared00.fact893 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1774 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ Shared00.fact914 («conditional_rule.sum-t2» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1775 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic27 _ _ _ fact1726 («conditional_rule.sum-d-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1776 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic27 _ _ _ fact1727 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1777 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic27 _ _ _ fact1728 («conditional_rule.sum-sober» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1778 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic27 _ _ _ fact1729 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1779 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic27 _ _ _ fact1730 («conditional_rule.sum-scott» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1780 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic27 _ _ _ fact1731 («conditional_rule.sum-b-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1781 : TopologyByExample.CSpace (sp1) :=
  propLogic72 _ _ _ fact1733 Shared01.fact1262 («conditional_rule.sum-c-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1782 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic72 _ _ _ fact1734 Shared03.fact1311 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1783 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ _ Shared03.fact1309 («conditional_rule.sum-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1784 : LocallyCompactSpace (sp1) :=
  propLogic72 _ _ _ fact1736 Shared03.fact1317 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1785 : ¬(PrespectralSpace (sp1)) :=
  propLogic27 _ _ _ fact1737 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1786 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ _ Shared03.fact1307 («conditional_rule.sum-coherent» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1787 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ _ Shared03.fact1319 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1788 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic31 _ _ _ Shared00.fact917 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1789 : ¬(Finite (sp1)) :=
  propLogic31 _ _ _ Shared00.fact885 («conditional_rule.sum-finite» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1790 : Countable (sp1) :=
  propLogic72 _ _ _ fact1742 Shared03.fact1313 («conditional_rule.sum-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1791 : FirstCountableTopology (sp1) :=
  propLogic72 _ _ _ fact1743 Shared01.fact1276 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1792 : SecondCountableTopology (sp1) :=
  propLogic72 _ _ _ fact1744 Shared01.fact1286 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1793 : BaireSpace (sp1) :=
  propLogic72 _ _ _ fact1745 Shared01.fact1259 («conditional_rule.sum-baire» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1794 : T0Space (sp1) :=
  propLogic72 _ _ _ fact1746 Shared03.fact1324 («conditional_rule.sum-t0» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1795 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1470 («conditional_rule.sum-t-d» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1796 : ¬(T1Space (sp4)) :=
  propLogic31 _ _ _ Shared03.fact336 («conditional_rule.sum-t1» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1797 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact324 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1798 : ¬(T2Space (sp4)) :=
  propLogic31 _ _ _ Shared03.fact337 («conditional_rule.sum-t2» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1799 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1459 («conditional_rule.sum-d-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1800 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1473 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1801 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1468 («conditional_rule.sum-sober» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1802 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1445 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1803 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1465 («conditional_rule.sum-scott» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1804 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1447 («conditional_rule.sum-b-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1805 : TopologyByExample.CSpace (sp4) :=
  propLogic72 _ _ _ Shared00.fact1450 Shared03.fact308 («conditional_rule.sum-c-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1806 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic72 _ _ _ Shared00.fact1456 Shared03.fact316 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1807 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact312 («conditional_rule.sum-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1808 : LocallyCompactSpace (sp4) :=
  propLogic72 _ _ _ Shared00.fact1463 Shared03.fact315 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1809 : ¬(PrespectralSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1454 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1810 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic72 _ _ _ fact1717 Shared03.fact309 («conditional_rule.sum-coherent» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1811 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact325 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1812 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic31 _ _ _ Shared03.fact323 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1813 : ¬(Finite (sp4)) :=
  propLogic31 _ _ _ Shared03.fact319 («conditional_rule.sum-finite» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1814 : Countable (sp4) :=
  propLogic72 _ _ _ Shared00.fact1458 Shared03.fact317 («conditional_rule.sum-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1815 : FirstCountableTopology (sp4) :=
  propLogic72 _ _ _ Shared00.fact1461 Shared03.fact320 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1816 : SecondCountableTopology (sp4) :=
  propLogic72 _ _ _ Shared00.fact1467 Shared03.fact330 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1817 : ¬(BaireSpace (sp4)) :=
  propLogic27 _ _ _ Shared00.fact1448 («conditional_rule.sum-baire» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1818 : T0Space (sp4) :=
  propLogic72 _ _ _ Shared00.fact1472 Shared03.fact331 («conditional_rule.sum-t0» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1819 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic27 _ _ _ fact1722 («conditional_rule.sum-t-d» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1820 : ¬(T1Space (sp5)) :=
  propLogic31 _ _ _ Shared03.fact336 («conditional_rule.sum-t1» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1821 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic31 _ _ _ Shared03.fact324 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1822 : ¬(T2Space (sp5)) :=
  propLogic31 _ _ _ Shared03.fact337 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1823 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic27 _ _ _ fact1726 («conditional_rule.sum-d-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1824 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic27 _ _ _ fact1727 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1825 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic27 _ _ _ fact1728 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1826 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic27 _ _ _ fact1729 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1827 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic27 _ _ _ fact1730 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1828 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic27 _ _ _ fact1731 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1829 : TopologyByExample.CSpace (sp5) :=
  propLogic72 _ _ _ fact1733 Shared03.fact308 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1830 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic72 _ _ _ fact1734 Shared03.fact316 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1831 : ¬(CompactSpace (sp5)) :=
  propLogic31 _ _ _ Shared03.fact312 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1832 : LocallyCompactSpace (sp5) :=
  propLogic72 _ _ _ fact1736 Shared03.fact315 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1833 : ¬(PrespectralSpace (sp5)) :=
  propLogic27 _ _ _ fact1737 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1834 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic72 _ _ _ fact1738 Shared03.fact309 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1835 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ _ Shared03.fact325 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1836 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic31 _ _ _ Shared03.fact323 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1837 : ¬(Finite (sp5)) :=
  propLogic31 _ _ _ Shared03.fact319 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1838 : Countable (sp5) :=
  propLogic72 _ _ _ fact1742 Shared03.fact317 («conditional_rule.sum-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1839 : FirstCountableTopology (sp5) :=
  propLogic72 _ _ _ fact1743 Shared03.fact320 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1840 : SecondCountableTopology (sp5) :=
  propLogic72 _ _ _ fact1744 Shared03.fact330 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1841 : BaireSpace (sp5) :=
  propLogic72 _ _ _ fact1745 Shared03.fact306 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1842 : T0Space (sp5) :=
  propLogic72 _ _ _ fact1746 Shared03.fact331 («conditional_rule.sum-t0» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1843 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic27 _ _ _ fact1722 («conditional_rule.sum-t-d» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1844 : ¬(T1Space (sp6)) :=
  propLogic31 _ _ _ Shared03.fact989 («conditional_rule.sum-t1» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1845 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact972 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1846 : ¬(T2Space (sp6)) :=
  propLogic31 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1847 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic27 _ _ _ fact1726 («conditional_rule.sum-d-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1848 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic27 _ _ _ fact1727 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1849 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic27 _ _ _ fact1728 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1850 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic27 _ _ _ fact1729 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1851 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic27 _ _ _ fact1730 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1852 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic27 _ _ _ fact1731 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1853 : TopologyByExample.CSpace (sp6) :=
  propLogic72 _ _ _ fact1733 Shared03.fact950 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1854 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic72 _ _ _ fact1734 Shared03.fact176 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1855 : CompactSpace (sp6) :=
  propLogic72 _ _ _ fact1735 Shared03.fact167 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1856 : LocallyCompactSpace (sp6) :=
  propLogic72 _ _ _ fact1736 Shared03.fact175 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1857 : ¬(PrespectralSpace (sp6)) :=
  propLogic27 _ _ _ fact1737 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1858 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact162 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1859 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact208 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1860 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic31 _ _ _ Shared03.fact997 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1861 : ¬(Finite (sp6)) :=
  propLogic31 _ _ _ Shared01.fact705 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1862 : Countable (sp6) :=
  propLogic72 _ _ _ fact1742 Shared03.fact184 («conditional_rule.sum-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1863 : FirstCountableTopology (sp6) :=
  propLogic72 _ _ _ fact1743 Shared03.fact969 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1864 : SecondCountableTopology (sp6) :=
  propLogic72 _ _ _ fact1744 Shared03.fact1290 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1865 : BaireSpace (sp6) :=
  propLogic72 _ _ _ fact1745 Shared03.fact940 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1866 : T0Space (sp6) :=
  propLogic72 _ _ _ fact1746 Shared03.fact228 («conditional_rule.sum-t0» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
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
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact57, fact58, fact60, fact62, fact64, fact66, fact68, fact70, fact72, fact74, fact75, fact76, fact77, fact79, fact80, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_false fact60) (dec_false fact62) (dec_false fact64) (dec_true fact66) (dec_false fact68) (dec_false fact70) (dec_true fact72) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_true fact79) (dec_false fact80) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact84, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact85, fact86, fact88, fact87, fact89, fact90, fact91, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact85) (dec_true fact86) (dec_true fact88) (dec_true fact87) (dec_true fact89) (dec_true fact90) (dec_true fact91) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_true fact102) (dec_false fact103) (dec_true fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact110, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact121, fact123, fact125, fact127, fact128, fact130, fact131, fact133, fact134, fact136, fact138, fact140, fact142, fact143, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_false fact128) (dec_false fact130) (dec_false fact131) (dec_false fact133) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_true fact143) (dec_true fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact147, realises323⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_true fact169) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact171, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact172, fact173, fact174, fact175, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact186, fact188, fact190, fact192, fact194, fact196, fact197, fact198, fact200, fact202, fact204, fact205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact200) (dec_true fact202) (dec_true fact204) (dec_false fact205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact207, realises325⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact231, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact252) (dec_true fact253) (dec_false fact254)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact255, realises327⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_true fact276) (dec_true fact277) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact279, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact280, fact281, fact282, fact283, fact176, fact284, fact285, fact286, fact287, fact288, fact289, fact185, fact187, fact189, fact191, fact193, fact195, fact290, fact291, fact199, fact201, fact203, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_true fact176) (dec_true fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact290) (dec_false fact291) (dec_false fact199) (dec_true fact201) (dec_true fact203) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact206, realises330⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact293, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact293) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_true fact315) (dec_false fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact317, realises332⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact318, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact318) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact342, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact343, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact343) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_true fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact368, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact370, fact372, fact373, fact374, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact384, fact386, fact388, fact390, fact392, fact394, fact395, fact396, fact398, fact400, fact402, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact384) (dec_true fact386) (dec_false fact388) (dec_false fact390) (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact398) (dec_true fact400) (dec_true fact402) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact405, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact406, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact406) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact430, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact369, fact371, fact431, fact432, fact375, fact433, fact434, fact435, fact436, fact437, fact438, fact383, fact385, fact387, fact389, fact391, fact393, fact439, fact440, fact397, fact399, fact401, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact369) (dec_false fact371) (dec_false fact431) (dec_false fact432) (dec_true fact375) (dec_true fact433) (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact383) (dec_true fact385) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_false fact393) (dec_false fact439) (dec_false fact440) (dec_false fact397) (dec_true fact399) (dec_true fact401) (dec_false fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact404, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact1032, Shared00.fact1035, Shared00.fact1025, Shared00.fact1037, Shared00.fact1020, Shared00.fact1038, Shared00.fact1030, fact120, fact122, fact124, fact126, Shared00.fact1018, fact129, Shared00.fact1026, fact132, Shared00.fact1014, fact135, fact137, fact139, fact141, Shared00.fact1023, fact144, Shared00.fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared00.fact1032) (dec_false Shared00.fact1035) (dec_false Shared00.fact1025) (dec_false Shared00.fact1037) (dec_false Shared00.fact1020) (dec_false Shared00.fact1038) (dec_false Shared00.fact1030) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_true Shared00.fact1018) (dec_false fact129) (dec_true Shared00.fact1026) (dec_false fact132) (dec_false Shared00.fact1014) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_true Shared00.fact1023) (dec_true fact144) (dec_false Shared00.fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact1033, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_true fact463) (dec_false fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact465, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact466, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact466) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_true fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_true fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact490, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact491, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact491) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_false fact501) (dec_true fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_true fact513) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact515, realises354⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_true fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact539, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact540, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact540) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_true fact561) (dec_true fact562) (dec_false fact563)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact564, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact1135, Shared03.fact1136, Shared03.fact1131, Shared03.fact1137, Shared03.fact1127, Shared03.fact1130, Shared03.fact1134, Shared03.fact1118, Shared03.fact1133, Shared03.fact1120, Shared03.fact1122, Shared03.fact1126, Shared03.fact1124, Shared03.fact1125, Shared03.fact1119, Shared03.fact1123, Shared03.fact1132, Shared03.fact1138, Shared03.fact1128, Shared03.fact1117, Shared03.fact1129, Shared03.fact1116, Shared03.fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact1135) (dec_false Shared03.fact1136) (dec_false Shared03.fact1131) (dec_false Shared03.fact1137) (dec_false Shared03.fact1127) (dec_false Shared03.fact1130) (dec_false Shared03.fact1134) (dec_false Shared03.fact1118) (dec_true Shared03.fact1133) (dec_false Shared03.fact1120) (dec_true Shared03.fact1122) (dec_true Shared03.fact1126) (dec_false Shared03.fact1124) (dec_true Shared03.fact1125) (dec_false Shared03.fact1119) (dec_true Shared03.fact1123) (dec_false Shared03.fact1132) (dec_false Shared03.fact1138) (dec_false Shared03.fact1128) (dec_false Shared03.fact1117) (dec_true Shared03.fact1129) (dec_true Shared03.fact1116) (dec_false Shared03.fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact1115, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_true fact575) (dec_true fact576) (dec_true fact577) (dec_true fact578) (dec_false fact579) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_true fact585) (dec_true fact586) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact588, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact590, fact589, fact592, fact591, fact593, fact594, fact595, fact601, fact602, fact604, fact606, fact607, fact608, fact605, fact603, fact609, fact610, fact611, fact612, fact614, fact615, fact616, fact620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact590) (dec_true fact589) (dec_true fact592) (dec_true fact591) (dec_true fact593) (dec_true fact594) (dec_true fact595) (dec_false fact601) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact605) (dec_false fact603) (dec_true fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact614) (dec_true fact615) (dec_true fact616) (dec_false fact620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact621, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_false fact644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact645, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact646, fact647, fact648, fact649, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact660, fact662, fact664, fact666, fact668, fact670, fact671, fact672, fact674, fact676, fact678, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact660) (dec_false fact662) (dec_false fact664) (dec_false fact666) (dec_false fact668) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact674) (dec_true fact676) (dec_true fact678) (dec_false fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact681, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact705, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact725) (dec_true fact726) (dec_true fact727) (dec_false fact728)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact729, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact730, fact731, fact732, fact733, fact650, fact734, fact735, fact736, fact737, fact738, fact739, fact659, fact661, fact663, fact665, fact667, fact669, fact740, fact741, fact673, fact675, fact677, fact742⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact650) (dec_true fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact659) (dec_false fact661) (dec_false fact663) (dec_false fact665) (dec_false fact667) (dec_false fact669) (dec_false fact740) (dec_false fact741) (dec_true fact673) (dec_true fact675) (dec_true fact677) (dec_false fact742)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact680, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact743, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact743) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact767, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact777, fact779, fact781, fact783, fact785, fact787, fact789, fact791, fact793, fact795, fact796, fact797, fact799, fact801, fact803, fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact777) (dec_false fact779) (dec_false fact781) (dec_false fact783) (dec_false fact785) (dec_true fact787) (dec_false fact789) (dec_false fact791) (dec_false fact793) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact799) (dec_true fact801) (dec_true fact803) (dec_false fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact806, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact807, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact807) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_true fact829) (dec_true fact830) (dec_false fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact832, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact833, fact835, fact836, fact837, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact833) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_false fact857)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact858, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact859, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact859) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_true fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_false fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact883, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact768, fact834, fact884, fact885, fact838, fact886, fact887, fact776, fact778, fact780, fact782, fact784, fact786, fact788, fact790, fact792, fact794, fact888, fact889, fact798, fact800, fact802, fact890⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact768) (dec_false fact834) (dec_false fact884) (dec_false fact885) (dec_true fact838) (dec_true fact886) (dec_true fact887) (dec_false fact776) (dec_false fact778) (dec_false fact780) (dec_false fact782) (dec_false fact784) (dec_true fact786) (dec_false fact788) (dec_false fact790) (dec_false fact792) (dec_false fact794) (dec_false fact888) (dec_false fact889) (dec_true fact798) (dec_true fact800) (dec_true fact802) (dec_false fact890)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact805, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_true fact911) (dec_true fact912) (dec_false fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact914, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_true fact935) (dec_true fact936) (dec_false fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact938, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_true fact959) (dec_true fact960) (dec_false fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact962, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_true fact983) (dec_true fact984) (dec_false fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact986, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_true fact1007) (dec_true fact1008) (dec_false fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact1010, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_true fact1031) (dec_true fact1032) (dec_false fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1034, realises459⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact1035, fact1036, fact1037, fact1038, fact1040, fact1042, fact1044, fact1045, fact1048, fact1050, fact1052, fact1054, fact1056, fact1058, fact1060, fact1062, fact1064, fact1065, fact1066, fact1069, fact1071, fact1074, fact1076⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1040) (dec_false fact1042) (dec_false fact1044) (dec_false fact1045) (dec_false fact1048) (dec_false fact1050) (dec_false fact1052) (dec_false fact1054) (dec_true fact1056) (dec_false fact1058) (dec_false fact1060) (dec_true fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1069) (dec_true fact1071) (dec_true fact1074) (dec_false fact1076)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1078, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1079, fact1080, fact1081, fact1082, fact1039, fact1041, fact1043, fact1083, fact1047, fact1049, fact1051, fact1053, fact1055, fact1057, fact1059, fact1061, fact1063, fact1084, fact1085, fact1068, fact1070, fact1073, fact1075⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1039) (dec_false fact1041) (dec_false fact1043) (dec_false fact1083) (dec_false fact1047) (dec_false fact1049) (dec_false fact1051) (dec_false fact1053) (dec_true fact1055) (dec_false fact1057) (dec_false fact1059) (dec_true fact1061) (dec_false fact1063) (dec_false fact1084) (dec_false fact1085) (dec_true fact1068) (dec_true fact1070) (dec_true fact1073) (dec_false fact1075)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1077, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1086, fact1087, fact1088, fact1089, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_true fact1106) (dec_true fact1107) (dec_true fact1108) (dec_false fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1110, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1111, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1111) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1135, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1136, fact1137, fact1138, fact1139, fact1140, fact1142, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_true fact1142) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_true fact1158) (dec_true fact1159) (dec_false fact1160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1161, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact48, fact1112, fact1162, fact1163, fact1090, fact1141, fact1143, fact56, fact1046, fact59, fact61, fact63, fact65, fact67, fact69, fact71, fact73, fact1164, fact1165, fact1067, fact78, fact1072, fact81⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact48) (dec_false fact1112) (dec_false fact1162) (dec_false fact1163) (dec_true fact1090) (dec_true fact1141) (dec_true fact1143) (dec_false fact56) (dec_false fact1046) (dec_false fact59) (dec_false fact61) (dec_false fact63) (dec_true fact65) (dec_false fact67) (dec_false fact69) (dec_true fact71) (dec_false fact73) (dec_false fact1164) (dec_false fact1165) (dec_true fact1067) (dec_true fact78) (dec_true fact1072) (dec_false fact81)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact83, realises467⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact1166, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact1166) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact1190, realises676⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1191, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1191) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1215, realises704⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1239, realises888⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_true fact1260) (dec_true fact1261) (dec_true fact1262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1263, realises890⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1264, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1264) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1288, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1289, fact1291, fact1293, fact1297, fact1290, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1292, fact1308, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1289) (dec_false fact1291) (dec_false fact1293) (dec_false fact1297) (dec_false fact1290) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1292) (dec_false fact1308) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_true fact1315) (dec_true fact1316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1317, realises896⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1318, fact1319, fact1321, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1320, fact1337, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1318) (dec_false fact1319) (dec_false fact1321) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1320) (dec_false fact1337) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1346, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1347, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1347) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_true fact1370) (dec_true fact1371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1372, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_true fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1396, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1397, fact1399, fact1401, fact1405, fact1398, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1400, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_false fact1405) (dec_false fact1398) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1414) (dec_false fact1415) (dec_false fact1400) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_true fact1421) (dec_true fact1422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1423, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_true fact1445) (dec_true fact1446)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1447, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1448, fact1450, fact1452, fact1456, fact1449, fact1451, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1448) (dec_false fact1450) (dec_false fact1452) (dec_false fact1456) (dec_false fact1449) (dec_false fact1451) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_false fact1464) (dec_false fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1476, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1500, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1501, fact1502, fact1504, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1503, fact1520, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1501) (dec_false fact1502) (dec_false fact1504) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1503) (dec_false fact1520) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_true fact1526) (dec_true fact1527) (dec_true fact1528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1529, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1530, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1530) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_true fact1553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1554, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1555, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1555) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1579, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1580, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1580) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_true fact1600) (dec_true fact1601) (dec_true fact1602) (dec_true fact1603)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1604, realises1061⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1605, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1605) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_true fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1631, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1632, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1632) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_true fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1656, realises1068⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared01.fact984, Shared01.fact987, fact1661, fact1662, Shared01.fact982, fact1664, fact1666, fact1668, fact1670, fact1672, fact1674, Shared01.fact977, Shared01.fact975, fact1676, fact1678, fact1679, fact1680, fact1681, fact1682, Shared01.fact979, fact1684, fact1686, fact1688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false Shared01.fact984) (dec_false Shared01.fact987) (dec_false fact1661) (dec_false fact1662) (dec_false Shared01.fact982) (dec_false fact1664) (dec_false fact1666) (dec_false fact1668) (dec_false fact1670) (dec_false fact1672) (dec_false fact1674) (dec_true Shared01.fact977) (dec_true Shared01.fact975) (dec_true fact1676) (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_true Shared01.fact979) (dec_false fact1684) (dec_false fact1686) (dec_false fact1688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared01.fact986, realises1127⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_false fact1703) (dec_true fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1712, realises1130⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact1470, fact1713, fact1714, fact1715, Shared00.fact1459, Shared00.fact1473, Shared00.fact1468, Shared00.fact1445, Shared00.fact1465, Shared00.fact1447, Shared00.fact1450, Shared00.fact1456, Shared00.fact1452, Shared00.fact1463, Shared00.fact1454, fact1717, fact1719, fact1720, fact1721, Shared00.fact1458, Shared00.fact1461, Shared00.fact1467, Shared00.fact1448⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false Shared00.fact1470) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false Shared00.fact1459) (dec_false Shared00.fact1473) (dec_false Shared00.fact1468) (dec_false Shared00.fact1445) (dec_false Shared00.fact1465) (dec_false Shared00.fact1447) (dec_true Shared00.fact1450) (dec_true Shared00.fact1456) (dec_true Shared00.fact1452) (dec_true Shared00.fact1463) (dec_false Shared00.fact1454) (dec_true fact1717) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true Shared00.fact1458) (dec_true Shared00.fact1461) (dec_true Shared00.fact1467) (dec_false Shared00.fact1448)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact1472, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736) (dec_false fact1737) (dec_true fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1746, realises1134⟩
-- 00000000001101000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1148 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1148 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  Core.mk_realises 3681280 (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_true fact1758) (dec_false fact1759) (dec_true fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_true fact1766) (dec_true fact1767) (dec_true fact1768) (dec_false fact1769)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1770, realises1148⟩
-- 00000000001101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1149 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1149 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  Core.mk_realises 7875584 (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_false fact1774) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_true fact1781) (dec_true fact1782) (dec_false fact1783) (dec_true fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_false fact1789) (dec_true fact1790) (dec_true fact1791) (dec_true fact1792) (dec_true fact1793)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1794, realises1149⟩
-- 00000000001101010001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1150 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1150 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  Core.mk_realises 3714048 (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_false fact1799) (dec_false fact1800) (dec_false fact1801) (dec_false fact1802) (dec_false fact1803) (dec_false fact1804) (dec_true fact1805) (dec_true fact1806) (dec_false fact1807) (dec_true fact1808) (dec_false fact1809) (dec_true fact1810) (dec_false fact1811) (dec_false fact1812) (dec_false fact1813) (dec_true fact1814) (dec_true fact1815) (dec_true fact1816) (dec_false fact1817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1818, realises1150⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835, fact1836, fact1837, fact1838, fact1839, fact1840, fact1841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_false fact1823) (dec_false fact1824) (dec_false fact1825) (dec_false fact1826) (dec_false fact1827) (dec_false fact1828) (dec_true fact1829) (dec_true fact1830) (dec_false fact1831) (dec_true fact1832) (dec_false fact1833) (dec_true fact1834) (dec_false fact1835) (dec_false fact1836) (dec_false fact1837) (dec_true fact1838) (dec_true fact1839) (dec_true fact1840) (dec_true fact1841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1842, realises1151⟩
-- 00000000001111000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1153 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859, fact1860, fact1861, fact1862, fact1863, fact1864, fact1865⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1153 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  Core.mk_realises 7879680 (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_false fact1847) (dec_false fact1848) (dec_false fact1849) (dec_false fact1850) (dec_false fact1851) (dec_false fact1852) (dec_true fact1853) (dec_true fact1854) (dec_true fact1855) (dec_true fact1856) (dec_false fact1857) (dec_false fact1858) (dec_false fact1859) (dec_false fact1860) (dec_false fact1861) (dec_true fact1862) (dec_true fact1863) (dec_true fact1864) (dec_true fact1865)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1866, realises1153⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
