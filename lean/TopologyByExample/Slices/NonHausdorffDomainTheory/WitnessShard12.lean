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
import TopologyByExample.Spaces.ThomasPlank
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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp1 := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp2 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp3 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp6 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp7 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp8 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp11 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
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
private noncomputable abbrev sp29 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp30 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp31 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp34 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp35 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp38 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp43 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp44 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp45 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp46 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp48 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp50 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp52 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp55 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp56 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp57 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp58 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp61 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp62 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp63 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp64 := (ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp65 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp66 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp67 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp68 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp69 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp70 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp71 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact762 Shared01.fact939 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact1 : ¬(T1Space (sp42)) :=
  propLogic51 _ _ _ Shared01.fact945 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact930 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact3 : ¬(T2Space (sp42)) :=
  propLogic51 _ _ _ Shared01.fact948 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact4 : TopologyByExample.DSpace (sp42) :=
  propLogic54 _ _ _ Shared03.fact758 Shared01.fact925 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact949 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact936 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic51 _ _ _ Shared01.fact912 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact934 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact913 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact915 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact12 : ¬(CompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact13 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact14 : ¬(PrespectralSpace (sp42)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact916 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact933 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact952 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact18 : ¬(Finite (sp42)) :=
  propLogic51 _ _ _ Shared01.fact927 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact19 : Countable (sp42) :=
  propLogic54 _ _ _ Shared03.fact740 Shared01.fact923 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact20 : ¬(FirstCountableTopology (sp42)) :=
  propLogic51 _ _ _ Shared01.fact928 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact21 : ¬(SecondCountableTopology (sp42)) :=
  propLogic51 _ _ _ Shared01.fact935 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact22 : ¬(BaireSpace (sp42)) :=
  propLogic51 _ _ _ Shared01.fact914 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact23 : T0Space (sp42) :=
  propLogic54 _ _ _ Shared03.fact765 Shared01.fact940 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact24 : TopologyByExample.TDSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact762 Shared03.fact454 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : ¬(T1Space (sp41)) :=
  propLogic51 _ _ _ Shared03.fact458 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact444 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact27 : ¬(T2Space (sp41)) :=
  propLogic51 _ _ _ Shared03.fact461 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact28 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact438 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact462 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact451 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic51 _ _ _ Shared03.fact420 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact447 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact423 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact426 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(CompactSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic54 _ _ _ Shared03.fact746 Shared03.fact429 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic52 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact465 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(Finite (sp41)) :=
  propLogic51 _ _ _ Shared03.fact440 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact43 : Countable (sp41) :=
  propLogic54 _ _ _ Shared03.fact740 Shared03.fact437 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact44 : ¬(FirstCountableTopology (sp41)) :=
  propLogic51 _ _ _ Shared03.fact441 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact45 : ¬(SecondCountableTopology (sp41)) :=
  propLogic51 _ _ _ Shared03.fact449 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact46 : ¬(BaireSpace (sp41)) :=
  propLogic51 _ _ _ Shared03.fact425 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact47 : T0Space (sp41) :=
  propLogic54 _ _ _ Shared03.fact765 Shared03.fact456 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
private theorem fact48 : TopologyByExample.TDSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact762 Shared00.fact472 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact49 : ¬(T1Space (sp44)) :=
  propLogic29 _ _ _ Shared00.fact474 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact466 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact51 : ¬(T2Space (sp44)) :=
  propLogic29 _ _ _ Shared00.fact475 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact52 : TopologyByExample.DSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact758 Shared00.fact463 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact476 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact470 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic29 _ _ _ Shared00.fact452 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact468 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact453 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact456 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact60 : ¬(CompactSpace (sp44)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact61 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact62 : ¬(PrespectralSpace (sp44)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact63 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic32 _ _ _ Shared03.fact746 Shared00.fact458 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact477 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact66 : ¬(Finite (sp44)) :=
  propLogic29 _ _ _ Shared00.fact464 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact67 : Countable (sp44) :=
  propLogic32 _ _ _ Shared03.fact740 Shared00.fact461 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact68 : ¬(FirstCountableTopology (sp44)) :=
  propLogic29 _ _ _ Shared00.fact465 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact69 : ¬(SecondCountableTopology (sp44)) :=
  propLogic29 _ _ _ Shared00.fact469 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact70 : ¬(BaireSpace (sp44)) :=
  propLogic29 _ _ _ Shared00.fact455 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact71 : T0Space (sp44) :=
  propLogic32 _ _ _ Shared03.fact765 Shared00.fact473 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact72 : T1Space (sp64) :=
  propLogic32 _ _ _ Shared03.fact757 Shared03.fact452 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact73 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact443 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact74 : ¬(T2Space (sp64)) :=
  propLogic29 _ _ _ Shared03.fact460 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact464 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact76 : ¬(BaireSpace (sp64)) :=
  propLogic29 _ _ _ Shared03.fact424 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact77 : TopologyByExample.TDSpace (sp69) :=
  propLogic23 _ _ Shared03.fact762 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact78 : TopologyByExample.TDSpace (sp43) :=
  propLogic53 _ _ _ Shared03.fact123 fact77 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact79 : ¬(T1Space (sp43)) :=
  propLogic28 _ _ _ Shared03.fact124 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact80 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact121 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact81 : ¬(T2Space (sp43)) :=
  propLogic28 _ _ _ Shared03.fact125 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact82 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact115 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact83 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact120 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact122 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact85 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic21 _ _ Shared03.fact735 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact86 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic37 _ _ _ fact85 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact87 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact116 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact88 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact737 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic37 _ _ _ fact88 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact90 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact736 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact91 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic37 _ _ _ fact90 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact92 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact756 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact93 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic37 _ _ _ fact92 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact94 : CompactSpace (sp69) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact95 : CompactSpace (sp43) :=
  propLogic53 _ _ _ Shared03.fact103 fact94 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact96 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact734 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact97 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic37 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact98 : ¬(PrespectralSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact748 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact99 : ¬(PrespectralSpace (sp43)) :=
  propLogic37 _ _ _ fact98 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact100 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic23 _ _ Shared03.fact746 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact101 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic53 _ _ _ Shared03.fact102 fact100 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact761 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic37 _ _ _ fact102 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic28 _ _ _ Shared03.fact126 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact105 : ¬(Finite (sp43)) :=
  propLogic28 _ _ _ Shared03.fact117 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact106 : ¬(Countable (sp43)) :=
  propLogic28 _ _ _ Shared03.fact114 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact107 : FirstCountableTopology (sp69) :=
  propLogic23 _ _ Shared03.fact760 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact108 : FirstCountableTopology (sp43) :=
  propLogic53 _ _ _ Shared03.fact118 fact107 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact109 : ¬(SecondCountableTopology (sp43)) :=
  propLogic28 _ _ _ Shared03.fact109 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact110 : ¬(BaireSpace (sp69)) :=
  propLogic21 _ _ Shared03.fact744 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact111 : ¬(BaireSpace (sp43)) :=
  propLogic37 _ _ _ fact110 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact112 : T0Space (sp69) :=
  propLogic23 _ _ Shared03.fact765 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact113 : T0Space (sp43) :=
  propLogic53 _ _ _ Shared03.fact119 fact112 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp69)))
private theorem fact114 : TopologyByExample.TDSpace (sp71) :=
  propLogic14 _ _ _ Shared03.fact762 Shared02.fact326 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact115 : T1Space (sp71) :=
  propLogic14 _ _ _ Shared03.fact757 Shared03.fact645 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact116 : T2Space (sp71) :=
  propLogic14 _ _ _ Shared03.fact743 Shared03.fact627 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact117 : TopologyByExample.KCSpace (sp71) :=
  propLogic5 _ _ fact116 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp71)))
private theorem fact118 : TopologyByExample.DSpace (sp71) :=
  propLogic14 _ _ _ Shared03.fact758 Shared03.fact646 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact119 : TopologyByExample.SoberSpace (sp71) :=
  propLogic14 _ _ _ Shared03.fact755 Shared03.fact659 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact120 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp71)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty ℚ := by
  have h244 : Nonempty ℚ := inferInstance
  exact h244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty (WithDiscreteTopology ℝ) := by
  have h247 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h247
  have h248 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h247
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h248
  have h246 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h247
    let h_infinite := h248
    exact (inferInstance))
  exact h246
private theorem fact123 : ¬(AlexandrovDiscrete (sp71)) :=
  have _h245 : Nonempty ℚ := condition121
  have _h249 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic75 _ _ _ Shared03.fact735 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact124 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  have _h252 : Nonempty ℚ := condition121
  have _h253 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic129 _ _ _ _ _ Shared03.fact763 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp71)) :=
  have _h256 : Nonempty ℚ := condition121
  have _h257 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic75 _ _ _ Shared03.fact737 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp71)) :=
  have _h260 : Nonempty ℚ := condition121
  have _h261 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic75 _ _ _ Shared03.fact736 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact127 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  have _h264 : Nonempty ℚ := condition121
  have _h265 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic75 _ _ _ Shared03.fact756 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact128 : ¬(CompactSpace (sp71)) :=
  have _h268 : Nonempty ℚ := condition121
  have _h269 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic130 _ _ _ Shared03.fact637 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact129 : ¬(LocallyCompactSpace (sp71)) :=
  have _h272 : Nonempty ℚ := condition121
  have _h273 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic131 _ _ _ Shared03.fact734 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact130 : ¬(PrespectralSpace (sp71)) :=
  have _h276 : Nonempty ℚ := condition121
  have _h277 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic75 _ _ _ Shared03.fact748 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact131 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic5 _ _ fact117 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp71)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  have _h282 : Nonempty ℚ := condition121
  have _h283 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic130 _ _ _ Shared03.fact653 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact133 : ZeroDimensionalSpace (sp71) :=
  propLogic14 _ _ _ Shared03.fact767 Shared03.fact619 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact134 : ¬(Finite (sp71)) :=
  have _h288 : Nonempty ℚ := condition121
  have _h289 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic130 _ _ _ Shared03.fact636 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact135 : ¬(Countable (sp71)) :=
  have _h292 : Nonempty ℚ := condition121
  have _h293 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic130 _ _ _ Shared03.fact643 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact136 : FirstCountableTopology (sp71) :=
  propLogic14 _ _ _ Shared03.fact760 Shared03.fact649 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact137 : ¬(SecondCountableTopology (sp71)) :=
  have _h298 : Nonempty ℚ := condition121
  propLogic30 _ _ Shared03.fact657 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact138 : ¬(BaireSpace (sp71)) :=
  have _h301 : Nonempty ℚ := condition121
  have _h302 : Nonempty (WithDiscreteTopology ℝ) := condition122
  propLogic132 _ _ _ _ _ _ _ Shared03.fact744 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact139 : T0Space (sp71) :=
  propLogic14 _ _ _ Shared03.fact765 Shared03.fact661 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact140 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact687 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp49)))
private theorem fact141 : ¬(T1Space (sp46)) :=
  propLogic51 _ _ _ Shared03.fact690 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp49)))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact680 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp49)))
private theorem fact143 : ¬(T2Space (sp46)) :=
  propLogic51 _ _ _ Shared03.fact691 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp49)))
private theorem fact144 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact676 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp49)))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp49)))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact685 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition147 : Nonempty TopologyByExample.RealScottSpace := by
  have h322 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition148 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h324 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h324
private theorem fact149 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h323 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h325 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact33 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact150 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic51 _ _ _ fact149 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp49)))
private theorem fact151 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h330 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h331 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic71 _ _ _ _ _ Shared03.fact51 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic51 _ _ _ fact151 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp49)))
private theorem fact153 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h336 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h337 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact35 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact154 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic51 _ _ _ fact153 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp49)))
private theorem fact155 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h342 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h343 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact34 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact156 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic51 _ _ _ fact155 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp49)))
private theorem fact157 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp49)))
private theorem fact158 : ¬(CompactSpace (sp49)) :=
  have _h350 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h351 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic34 _ _ _ Shared02.fact1095 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact159 : ¬(CompactSpace (sp46)) :=
  propLogic51 _ _ _ fact158 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp49)))
private theorem fact160 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp49)))
private theorem fact161 : ¬(PrespectralSpace (sp49)) :=
  have _h358 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic34 _ _ _ Shared02.fact1089 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact162 : ¬(PrespectralSpace (sp46)) :=
  propLogic51 _ _ _ fact161 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp49)))
private theorem fact163 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact670 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp49)))
private theorem fact164 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h366 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h367 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact50 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic51 _ _ _ fact164 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp49)))
private theorem fact166 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h372 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h373 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact31 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact167 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic51 _ _ _ fact166 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp49)))
private theorem fact168 : ¬(Finite (sp49)) :=
  have _h378 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h379 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact46 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(Finite (sp46)) :=
  propLogic51 _ _ _ fact168 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp49)))
private theorem fact170 : ¬(Countable (sp49)) :=
  have _h384 : Nonempty TopologyByExample.RealScottSpace := condition147
  have _h385 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  propLogic29 _ _ _ Shared03.fact44 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(Countable (sp46)) :=
  propLogic51 _ _ _ fact170 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp49)))
private theorem fact172 : FirstCountableTopology (sp46) :=
  propLogic54 _ _ _ Shared03.fact760 Shared03.fact679 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp49)))
private theorem fact173 : SecondCountableTopology (sp49) :=
  propLogic10 _ _ _ Shared03.fact677 Shared03.fact47 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact174 : SecondCountableTopology (sp46) :=
  propLogic54 _ _ _ Shared03.fact764 fact173 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp49)))
private theorem fact175 : ¬(BaireSpace (sp46)) :=
  propLogic51 _ _ _ Shared03.fact669 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp49)))
private theorem fact176 : T0Space (sp46) :=
  propLogic54 _ _ _ Shared03.fact765 Shared03.fact688 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp49)))
private theorem fact177 : TopologyByExample.TDSpace (sp34) :=
  propLogic32 _ _ _ Shared03.fact762 Shared03.fact352 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact178 : ¬(T1Space (sp34)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact179 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact339 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact180 : ¬(T2Space (sp34)) :=
  propLogic29 _ _ _ Shared03.fact357 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact181 : TopologyByExample.DSpace (sp34) :=
  propLogic32 _ _ _ Shared03.fact758 Shared03.fact331 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact182 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact359 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact183 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact349 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact184 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic29 _ _ _ Shared03.fact313 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact185 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact343 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact186 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact315 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact187 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact324 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact188 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact189 : ¬(CompactSpace (sp34)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact190 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact191 : ¬(PrespectralSpace (sp34)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact192 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact326 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact193 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact341 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact194 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact360 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact195 : ¬(Finite (sp34)) :=
  propLogic29 _ _ _ Shared03.fact333 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact196 : ¬(Countable (sp34)) :=
  propLogic29 _ _ _ Shared03.fact328 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact197 : FirstCountableTopology (sp34) :=
  propLogic32 _ _ _ Shared03.fact760 Shared03.fact337 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact198 : SecondCountableTopology (sp34) :=
  propLogic32 _ _ _ Shared03.fact764 Shared03.fact345 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact199 : ¬(BaireSpace (sp34)) :=
  propLogic29 _ _ _ Shared03.fact322 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact200 : T0Space (sp34) :=
  propLogic32 _ _ _ Shared03.fact765 Shared03.fact355 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact201 : TopologyByExample.TDSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact762 Shared03.fact351 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : T1Space (sp55) :=
  propLogic54 _ _ _ Shared03.fact757 Shared00.fact693 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic51 _ _ _ Shared00.fact677 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(T2Space (sp55)) :=
  propLogic51 _ _ _ Shared00.fact695 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : TopologyByExample.DSpace (sp55) :=
  propLogic54 _ _ _ Shared03.fact758 Shared03.fact330 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact358 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact348 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic51 _ _ _ Shared03.fact312 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact342 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact314 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact323 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : ¬(CompactSpace (sp55)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(PrespectralSpace (sp55)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact325 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact340 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic51 _ _ _ Shared00.fact697 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(Finite (sp55)) :=
  propLogic51 _ _ _ Shared03.fact332 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(Countable (sp55)) :=
  propLogic51 _ _ _ Shared03.fact327 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : FirstCountableTopology (sp55) :=
  propLogic54 _ _ _ Shared03.fact760 Shared03.fact336 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : SecondCountableTopology (sp55) :=
  propLogic54 _ _ _ Shared03.fact764 Shared03.fact344 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : ¬(BaireSpace (sp55)) :=
  propLogic51 _ _ _ Shared03.fact321 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : T0Space (sp55) :=
  propLogic54 _ _ _ Shared03.fact765 Shared03.fact354 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic31 _ _ fact140 («conditional_rule.open-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition226 : Nonempty (sp46) := by
  have h498 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h498
  have h497 : Nonempty (sp46) := inferInstance
  exact h497
private theorem fact227 : ¬(T1Space (sp22)) :=
  have _h499 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact228 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h502 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact229 : ¬(T2Space (sp22)) :=
  have _h505 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact230 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic31 _ _ fact144 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact231 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic31 _ _ fact145 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact232 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic31 _ _ fact146 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact233 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic31 _ _ fact150 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact234 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic31 _ _ fact152 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact235 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic31 _ _ fact154 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact236 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic31 _ _ fact156 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact237 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic31 _ _ fact157 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact238 : CompactSpace (sp22) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact239 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic31 _ _ fact160 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact240 : ¬(PrespectralSpace (sp22)) :=
  propLogic31 _ _ fact162 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact241 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic31 _ _ fact163 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact242 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic31 _ _ fact165 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact243 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h534 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact244 : ¬(Finite (sp22)) :=
  propLogic31 _ _ fact169 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact245 : ¬(Countable (sp22)) :=
  propLogic31 _ _ fact171 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact246 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact172 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact247 : SecondCountableTopology (sp22) :=
  propLogic6 _ _ fact174 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact248 : ¬(BaireSpace (sp22)) :=
  propLogic31 _ _ fact175 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact249 : T0Space (sp22) :=
  propLogic6 _ _ fact176 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact250 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact686 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact251 : ¬(T1Space (sp57)) :=
  propLogic29 _ _ _ Shared03.fact387 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact252 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic29 _ _ _ Shared03.fact377 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact253 : ¬(T2Space (sp57)) :=
  propLogic29 _ _ _ Shared03.fact388 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact675 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact683 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact256 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact684 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1087 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact258 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact793 Shared03.fact382 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact259 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1090 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact260 : TopologyByExample.CSpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact671 Shared03.fact365 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact261 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact673 Shared03.fact371 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact262 : ¬(CompactSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1095 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact263 : LocallyCompactSpace (sp57) :=
  propLogic32 _ _ _ Shared03.fact672 Shared03.fact370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact264 : ¬(PrespectralSpace (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1089 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact265 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  propLogic29 _ _ _ Shared03.fact366 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact266 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic29 _ _ _ Shared03.fact379 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact267 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic29 _ _ _ Shared03.fact390 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact268 : ¬(Finite (sp57)) :=
  propLogic29 _ _ _ Shared03.fact374 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact269 : ¬(Countable (sp57)) :=
  propLogic34 _ _ _ Shared02.fact1086 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact270 : FirstCountableTopology (sp57) :=
  propLogic32 _ _ _ Shared03.fact678 Shared03.fact375 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact271 : SecondCountableTopology (sp57) :=
  propLogic32 _ _ _ Shared03.fact677 Shared03.fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact272 : ¬(BaireSpace (sp57)) :=
  propLogic34 _ _ _ Shared03.fact667 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact273 : T0Space (sp57) :=
  propLogic32 _ _ _ Shared03.fact682 Shared03.fact385 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact274 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic31 _ _ Shared03.fact687 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition275 : Nonempty (sp49) := by
  have h600 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h600
  have h601 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition148
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h601
  have h599 : Nonempty (sp49) := inferInstance
  exact h599
private theorem fact276 : ¬(T1Space (sp28)) :=
  have _h602 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact277 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h605 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact278 : ¬(T2Space (sp28)) :=
  have _h608 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact279 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic31 _ _ Shared03.fact676 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact280 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic31 _ _ Shared03.fact692 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact281 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic31 _ _ Shared03.fact685 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact282 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic31 _ _ fact149 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact283 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic31 _ _ fact151 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic31 _ _ fact153 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact285 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic31 _ _ fact155 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact286 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic6 _ _ Shared03.fact674 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact287 : CompactSpace (sp28) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact288 : LocallyCompactSpace (sp28) :=
  propLogic6 _ _ Shared03.fact681 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact289 : ¬(PrespectralSpace (sp28)) :=
  propLogic31 _ _ fact161 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic31 _ _ Shared03.fact670 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic31 _ _ fact164 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h637 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact293 : ¬(Finite (sp28)) :=
  propLogic31 _ _ fact168 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact294 : ¬(Countable (sp28)) :=
  propLogic31 _ _ fact170 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact295 : FirstCountableTopology (sp28) :=
  propLogic6 _ _ Shared03.fact679 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact296 : SecondCountableTopology (sp28) :=
  propLogic6 _ _ fact173 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact297 : ¬(BaireSpace (sp28)) :=
  propLogic31 _ _ Shared03.fact669 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact298 : T0Space (sp28) :=
  propLogic6 _ _ Shared03.fact688 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact299 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ fact250 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition300 : Nonempty (sp57) := by
  have h655 : Nonempty TopologyByExample.RealScottSpace := condition147
  let : Nonempty TopologyByExample.RealScottSpace := h655
  have h654 : Nonempty (sp57) := inferInstance
  exact h654
private theorem fact301 : ¬(T1Space (sp36)) :=
  have _h656 : Nonempty (sp57) := condition300
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact302 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h659 : Nonempty (sp57) := condition300
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact303 : ¬(T2Space (sp36)) :=
  have _h662 : Nonempty (sp57) := condition300
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact304 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ fact254 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact305 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ fact255 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact306 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ fact256 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact307 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact308 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic6 _ _ fact258 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact309 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact259 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact310 : TopologyByExample.CSpace (sp36) :=
  propLogic6 _ _ fact260 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact311 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic6 _ _ fact261 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact312 : CompactSpace (sp36) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact313 : LocallyCompactSpace (sp36) :=
  propLogic6 _ _ fact263 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact314 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact264 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact315 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic31 _ _ fact265 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact316 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact266 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact317 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h691 : Nonempty (sp57) := condition300
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact318 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact268 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact319 : ¬(Countable (sp36)) :=
  propLogic31 _ _ fact269 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact320 : FirstCountableTopology (sp36) :=
  propLogic6 _ _ fact270 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact321 : SecondCountableTopology (sp36) :=
  propLogic6 _ _ fact271 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact322 : ¬(BaireSpace (sp36)) :=
  propLogic31 _ _ fact272 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact323 : T0Space (sp36) :=
  propLogic6 _ _ fact273 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact324 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact686 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact325 : ¬(T1Space (sp66)) :=
  propLogic29 _ _ _ Shared03.fact689 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact326 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic29 _ _ _ Shared00.fact1047 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact327 : ¬(T2Space (sp66)) :=
  propLogic29 _ _ _ Shared00.fact1051 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact328 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact675 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact683 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic29 _ _ _ Shared03.fact684 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic34 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact335 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact336 : ¬(CompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact337 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact338 : ¬(PrespectralSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact339 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic32 _ _ _ Shared03.fact746 Shared03.fact769 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic29 _ _ _ Shared00.fact1052 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact342 : ¬(Finite (sp66)) :=
  propLogic34 _ _ _ Shared03.fact759 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact343 : ¬(Countable (sp66)) :=
  propLogic29 _ _ _ Shared02.fact1086 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact344 : FirstCountableTopology (sp66) :=
  propLogic32 _ _ _ Shared03.fact760 Shared03.fact678 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact345 : SecondCountableTopology (sp66) :=
  propLogic32 _ _ _ Shared03.fact764 Shared03.fact677 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact346 : ¬(BaireSpace (sp66)) :=
  propLogic34 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact347 : T0Space (sp66) :=
  propLogic32 _ _ _ Shared03.fact765 Shared03.fact682 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic31 _ _ fact324 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition349 : Nonempty (sp66) := by
  have h757 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h757
  have h756 : Nonempty (sp66) := inferInstance
  exact h756
private theorem fact350 : ¬(T1Space (sp53)) :=
  have _h758 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h761 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact352 : ¬(T2Space (sp53)) :=
  have _h764 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic31 _ _ fact328 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic31 _ _ fact329 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact355 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic31 _ _ fact330 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic31 _ _ fact331 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact357 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic31 _ _ fact332 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact358 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic31 _ _ fact333 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact359 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic31 _ _ fact334 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact360 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic31 _ _ fact335 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact361 : CompactSpace (sp53) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact362 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic31 _ _ fact337 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact363 : ¬(PrespectralSpace (sp53)) :=
  propLogic31 _ _ fact338 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact364 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic6 _ _ fact339 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic31 _ _ fact340 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h793 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact367 : ¬(Finite (sp53)) :=
  propLogic31 _ _ fact342 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact368 : ¬(Countable (sp53)) :=
  propLogic31 _ _ fact343 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact369 : FirstCountableTopology (sp53) :=
  propLogic6 _ _ fact344 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact370 : SecondCountableTopology (sp53) :=
  propLogic6 _ _ fact345 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact371 : ¬(BaireSpace (sp53)) :=
  propLogic31 _ _ fact346 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact372 : T0Space (sp53) :=
  propLogic6 _ _ fact347 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact373 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic21 _ _ Shared03.fact686 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact374 : ¬(T1Space (sp59)) :=
  have _h810 : Nonempty TopologyByExample.RealScottSpace := condition147
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h813 : Nonempty TopologyByExample.RealScottSpace := condition147
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact376 : ¬(T2Space (sp59)) :=
  have _h816 : Nonempty TopologyByExample.RealScottSpace := condition147
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact377 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic21 _ _ Shared03.fact675 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic21 _ _ Shared03.fact683 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact379 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic21 _ _ Shared03.fact684 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic21 _ _ Shared02.fact1087 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact381 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic23 _ _ Shared03.fact793 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic21 _ _ Shared02.fact1090 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact383 : TopologyByExample.CSpace (sp59) :=
  propLogic23 _ _ Shared03.fact671 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact384 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic23 _ _ Shared03.fact673 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact385 : CompactSpace (sp59) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact386 : LocallyCompactSpace (sp59) :=
  propLogic23 _ _ Shared03.fact672 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact387 : ¬(PrespectralSpace (sp59)) :=
  propLogic21 _ _ Shared02.fact1089 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact388 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic23 _ _ Shared03.fact769 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic21 _ _ Shared00.fact1048 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h845 : Nonempty TopologyByExample.RealScottSpace := condition147
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact391 : ¬(Finite (sp59)) :=
  propLogic21 _ _ Shared00.fact1046 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact392 : ¬(Countable (sp59)) :=
  propLogic21 _ _ Shared02.fact1086 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact393 : FirstCountableTopology (sp59) :=
  propLogic23 _ _ Shared03.fact678 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact394 : SecondCountableTopology (sp59) :=
  propLogic23 _ _ Shared03.fact677 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact395 : ¬(BaireSpace (sp59)) :=
  propLogic21 _ _ Shared03.fact667 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact396 : T0Space (sp59) :=
  propLogic23 _ _ Shared03.fact682 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact397 : T1Space (ℕ → ℚ) :=
  propLogic23 _ _ Shared03.fact757 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact398 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact399 : T2Space (ℕ → ℚ) :=
  propLogic23 _ _ Shared03.fact743 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact400 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact399 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact401 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact397 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact402 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact403 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact399 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact404 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact405 : ¬(Subsingleton ℚ) :=
  have _h878 : Nonempty ℚ := condition121
  propLogic1 _ _ fact404 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact406 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic0 _ _ _ Shared03.fact740 fact405 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact407 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic7 _ _ _ Shared03.fact743 fact406 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact408 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic94 _ _ _ fact407 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact409 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact410 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic7 _ _ _ fact398 fact409 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact411 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared03.fact747 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact412 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact413 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact412 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact414 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact413 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic43 _ _ _ fact403 fact412 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact416 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic21 _ _ Shared03.fact747 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact417 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact412 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact418 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic5 _ _ fact400 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact419 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact420 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic23 _ _ Shared03.fact767 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact421 : ¬(Finite (ℕ → ℚ)) :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact422 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared03.fact747 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact423 : ¬(Countable (ℕ → ℚ)) :=
  propLogic3 _ _ fact422 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact424 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic23 _ _ Shared03.fact760 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact425 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic23 _ _ Shared03.fact764 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact426 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic57 _ _ _ _ Shared03.fact740 Shared03.fact757 fact404 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact427 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic20 _ _ fact426 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition428 : Nonempty (ℕ → ℚ) := by
  have h921 : Nonempty (ℕ → ℚ) := inferInstance
  exact h921
private theorem fact429 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h922 : Nonempty (ℕ → ℚ) := condition428
  propLogic3 _ _ fact427 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact430 : T0Space (ℕ → ℚ) :=
  propLogic23 _ _ Shared03.fact765 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact431 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1045 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact432 : ¬(T1Space (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1048 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact433 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1032 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact434 : ¬(T2Space (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1049 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact435 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1026 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact436 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1050 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact437 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1043 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact438 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic52 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact439 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact440 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact441 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact442 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact443 : ¬(CompactSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact444 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact445 : ¬(PrespectralSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact446 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1015 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic51 _ _ _ Shared02.fact1051 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact449 : ¬(Finite (sp24)) :=
  propLogic52 _ _ _ Shared03.fact759 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact450 : Countable (sp24) :=
  propLogic54 _ _ _ Shared03.fact740 Shared02.fact1025 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact451 : FirstCountableTopology (sp24) :=
  propLogic54 _ _ _ Shared03.fact760 Shared02.fact1031 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact452 : SecondCountableTopology (sp24) :=
  propLogic54 _ _ _ Shared03.fact764 Shared02.fact1042 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact453 : ¬(BaireSpace (sp24)) :=
  propLogic52 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact454 : T0Space (sp24) :=
  propLogic54 _ _ _ Shared03.fact765 Shared02.fact1047 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact455 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(T1Space (sp35)) :=
  propLogic29 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(T2Space (sp35)) :=
  propLogic29 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : TopologyByExample.DSpace (sp67) :=
  propLogic9 _ _ _ Shared03.fact373 Shared03.fact758 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact460 : TopologyByExample.DSpace (sp35) :=
  propLogic32 _ _ _ fact459 Shared01.fact795 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact461 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic29 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition467 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1000 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1000
private theorem fact468 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  have _h1001 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1002 : Nonempty ℚ := condition121
  propLogic37 _ _ _ Shared03.fact756 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact469 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic34 _ _ _ fact468 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : ¬(CompactSpace (sp67)) :=
  have _h1007 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1008 : Nonempty ℚ := condition121
  propLogic37 _ _ _ Shared03.fact747 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact471 : ¬(CompactSpace (sp35)) :=
  propLogic34 _ _ _ fact470 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(LocallyCompactSpace (sp67)) :=
  have _h1013 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1014 : Nonempty ℚ := condition121
  propLogic60 _ _ _ Shared03.fact734 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact473 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic34 _ _ _ fact472 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(PrespectralSpace (sp67)) :=
  have _h1019 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1020 : Nonempty ℚ := condition121
  propLogic37 _ _ _ Shared03.fact748 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact475 : ¬(PrespectralSpace (sp35)) :=
  propLogic34 _ _ _ fact474 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.CoherentSpace (sp67)) :=
  have _h1025 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1026 : Nonempty ℚ := condition121
  propLogic69 _ _ _ _ _ Shared03.fact366 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact477 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic34 _ _ _ fact476 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  have _h1031 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1032 : Nonempty ℚ := condition121
  propLogic28 _ _ _ Shared03.fact379 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic34 _ _ _ fact478 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(Finite (sp35)) :=
  propLogic29 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : Countable (sp67) :=
  propLogic9 _ _ _ Shared03.fact372 Shared03.fact740 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact483 : Countable (sp35) :=
  propLogic32 _ _ _ fact482 Shared01.fact793 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : FirstCountableTopology (sp67) :=
  propLogic9 _ _ _ Shared03.fact375 Shared03.fact760 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact485 : FirstCountableTopology (sp35) :=
  propLogic32 _ _ _ fact484 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : SecondCountableTopology (sp67) :=
  propLogic9 _ _ _ Shared03.fact383 Shared03.fact764 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact487 : SecondCountableTopology (sp35) :=
  propLogic32 _ _ _ fact486 Shared01.fact803 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(BaireSpace (sp35)) :=
  propLogic29 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : T0Space (sp67) :=
  propLogic9 _ _ _ Shared03.fact385 Shared03.fact765 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact490 : T0Space (sp35) :=
  propLogic32 _ _ _ fact489 Shared01.fact806 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : TopologyByExample.TDSpace (sp50) :=
  propLogic54 _ _ _ Shared03.fact762 Shared00.fact739 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact492 : ¬(T1Space (sp50)) :=
  propLogic51 _ _ _ Shared00.fact742 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact493 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact728 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : ¬(T2Space (sp50)) :=
  propLogic51 _ _ _ Shared00.fact744 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : TopologyByExample.DSpace (sp50) :=
  propLogic54 _ _ _ Shared03.fact758 Shared00.fact720 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact496 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact745 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact736 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact498 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic51 _ _ _ Shared00.fact703 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact499 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact733 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact500 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact706 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact501 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact708 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact502 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : ¬(CompactSpace (sp50)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact504 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : ¬(PrespectralSpace (sp50)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact710 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact731 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact748 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(Finite (sp50)) :=
  propLogic51 _ _ _ Shared00.fact724 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : Countable (sp50) :=
  propLogic54 _ _ _ Shared03.fact740 Shared00.fact718 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : FirstCountableTopology (sp50) :=
  propLogic54 _ _ _ Shared03.fact760 Shared00.fact726 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : SecondCountableTopology (sp50) :=
  propLogic54 _ _ _ Shared03.fact764 Shared00.fact735 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(BaireSpace (sp50)) :=
  propLogic51 _ _ _ Shared00.fact707 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : T0Space (sp50) :=
  propLogic54 _ _ _ Shared03.fact765 Shared00.fact740 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic51 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(T1Space (sp48)) :=
  propLogic51 _ _ _ Shared00.fact864 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic51 _ _ _ Shared00.fact858 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : ¬(T2Space (sp48)) :=
  propLogic51 _ _ _ Shared00.fact866 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : TopologyByExample.DSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact758 Shared02.fact1037 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact766 Shared00.fact867 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : TopologyByExample.SoberSpace (sp48) :=
  propLogic54 _ _ _ Shared03.fact755 Shared00.fact862 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic51 _ _ _ Shared02.fact1005 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : ¬(CompactSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : ¬(PrespectralSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic51 _ _ _ Shared03.fact909 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic51 _ _ _ Shared03.fact922 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic51 _ _ _ Shared00.fact870 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(Finite (sp48)) :=
  propLogic51 _ _ _ Shared00.fact855 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : Countable (sp48) :=
  propLogic54 _ _ _ Shared03.fact740 Shared03.fact915 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : FirstCountableTopology (sp48) :=
  propLogic54 _ _ _ Shared03.fact760 Shared02.fact1030 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : SecondCountableTopology (sp48) :=
  propLogic54 _ _ _ Shared03.fact764 Shared02.fact1041 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(BaireSpace (sp48)) :=
  propLogic52 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : T0Space (sp48) :=
  propLogic54 _ _ _ Shared03.fact765 Shared03.fact929 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : TopologyByExample.TDSpace (sp67) :=
  propLogic9 _ _ _ Shared03.fact386 Shared03.fact762 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact540 : ¬(T1Space (sp67)) :=
  have _h1156 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1157 : Nonempty ℚ := condition121
  propLogic28 _ _ _ Shared03.fact387 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h1160 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1161 : Nonempty ℚ := condition121
  propLogic56 _ _ _ Shared03.fact377 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact542 : ¬(T2Space (sp67)) :=
  have _h1164 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1165 : Nonempty ℚ := condition121
  propLogic28 _ _ _ Shared03.fact388 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact543 : TopologyByExample.SoberSpace (sp67) :=
  propLogic9 _ _ _ Shared03.fact384 Shared03.fact755 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact544 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic4 _ _ fact543 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp67)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp67)) :=
  have _h1172 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1173 : Nonempty ℚ := condition121
  propLogic37 _ _ _ Shared03.fact735 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  have _h1176 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1177 : Nonempty ℚ := condition121
  propLogic61 _ _ _ _ _ Shared03.fact763 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp67)) :=
  have _h1180 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1181 : Nonempty ℚ := condition121
  propLogic37 _ _ _ Shared03.fact737 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp67)) :=
  have _h1184 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1185 : Nonempty ℚ := condition121
  propLogic37 _ _ _ Shared03.fact736 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact549 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h1188 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1189 : Nonempty ℚ := condition121
  propLogic28 _ _ _ Shared03.fact390 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact550 : ¬(Finite (sp67)) :=
  have _h1192 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1193 : Nonempty ℚ := condition121
  propLogic28 _ _ _ Shared03.fact374 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact551 : ¬(BaireSpace (sp67)) :=
  have _h1196 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  have _h1197 : Nonempty ℚ := condition121
  propLogic64 _ _ _ _ _ _ _ Shared03.fact744 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact552 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic31 _ _ fact431 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition553 : Nonempty (sp24) := by
  have h1203 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h1203
  have h1202 : Nonempty (sp24) := inferInstance
  exact h1202
private theorem fact554 : ¬(T1Space (sp10)) :=
  have _h1204 : Nonempty (sp24) := condition553
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact555 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1207 : Nonempty (sp24) := condition553
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact556 : ¬(T2Space (sp10)) :=
  have _h1210 : Nonempty (sp24) := condition553
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact557 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic31 _ _ fact435 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact558 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic31 _ _ fact436 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact559 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic31 _ _ fact437 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact560 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic31 _ _ fact438 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact561 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic31 _ _ fact439 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact562 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic31 _ _ fact440 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact563 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic31 _ _ fact441 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact564 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic31 _ _ fact442 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact565 : CompactSpace (sp10) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact566 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic31 _ _ fact444 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact567 : ¬(PrespectralSpace (sp10)) :=
  propLogic31 _ _ fact445 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact568 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic31 _ _ fact446 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic31 _ _ fact447 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1239 : Nonempty (sp24) := condition553
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact571 : ¬(Finite (sp10)) :=
  propLogic31 _ _ fact449 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact572 : Countable (sp10) :=
  propLogic6 _ _ fact450 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact573 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact451 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact574 : SecondCountableTopology (sp10) :=
  propLogic6 _ _ fact452 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact575 : ¬(BaireSpace (sp10)) :=
  propLogic31 _ _ fact453 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact576 : T0Space (sp10) :=
  propLogic6 _ _ fact454 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact577 : TopologyByExample.TDSpace (sp54) :=
  propLogic6 _ _ fact539 («conditional_rule.open-extension-t-d» (X := (sp67)))
private theorem fact578 : TopologyByExample.TDSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact251 fact577 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact579 : ¬(T1Space (sp30)) :=
  propLogic28 _ _ _ Shared03.fact457 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact580 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic28 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact581 : ¬(T2Space (sp30)) :=
  propLogic28 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact582 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic28 _ _ _ Shared03.fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact583 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic28 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact584 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic28 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact585 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic31 _ _ fact545 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact586 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic37 _ _ _ fact585 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact587 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic31 _ _ fact546 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact588 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic37 _ _ _ fact587 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact589 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic31 _ _ fact547 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact590 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic37 _ _ _ fact589 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact591 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic31 _ _ fact548 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact592 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic37 _ _ _ fact591 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact593 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic31 _ _ fact468 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact594 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic37 _ _ _ fact593 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact595 : CompactSpace (sp54) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact596 : CompactSpace (sp30) :=
  propLogic53 _ _ _ Shared03.fact225 fact595 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact597 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic31 _ _ fact472 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact598 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic37 _ _ _ fact597 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact599 : ¬(PrespectralSpace (sp54)) :=
  propLogic31 _ _ fact474 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact600 : ¬(PrespectralSpace (sp30)) :=
  propLogic37 _ _ _ fact599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact601 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic31 _ _ fact476 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact602 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic37 _ _ _ fact601 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact603 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic31 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic37 _ _ _ fact603 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic28 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact606 : ¬(Finite (sp30)) :=
  propLogic28 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact607 : Countable (sp54) :=
  propLogic6 _ _ fact482 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact608 : Countable (sp30) :=
  propLogic53 _ _ _ Shared03.fact232 fact607 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact609 : FirstCountableTopology (sp54) :=
  propLogic6 _ _ fact484 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact610 : FirstCountableTopology (sp30) :=
  propLogic53 _ _ _ Shared03.fact238 fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact611 : SecondCountableTopology (sp54) :=
  propLogic6 _ _ fact486 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact612 : SecondCountableTopology (sp30) :=
  propLogic53 _ _ _ Shared03.fact245 fact611 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact613 : ¬(BaireSpace (sp30)) :=
  propLogic28 _ _ _ Shared03.fact587 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact614 : T0Space (sp54) :=
  propLogic6 _ _ fact489 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact615 : T0Space (sp30) :=
  propLogic53 _ _ _ Shared03.fact247 fact614 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact616 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact455 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition617 : Nonempty (sp67) := by
  have h1336 : Nonempty TopologyByExample.PosetTwoZeros := condition467
  let : Nonempty TopologyByExample.PosetTwoZeros := h1336
  have h1337 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h1337
  have h1335 : Nonempty (sp67) := inferInstance
  exact h1335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition618 : Nonempty (sp35) := by
  have h1338 : Nonempty (sp67) := condition617
  let : Nonempty (sp67) := h1338
  have h1334 : Nonempty (sp35) := inferInstance
  exact h1334
private theorem fact619 : ¬(T1Space (sp14)) :=
  have _h1339 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1342 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact621 : ¬(T2Space (sp14)) :=
  have _h1345 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact622 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact460 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact623 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic31 _ _ fact461 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact624 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic31 _ _ fact462 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic31 _ _ fact463 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact626 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic31 _ _ fact464 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact627 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact465 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact628 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact466 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact629 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic31 _ _ fact469 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact630 : CompactSpace (sp14) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact631 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ fact473 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact632 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact475 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact633 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact634 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact479 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact635 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1374 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact636 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact481 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact637 : Countable (sp14) :=
  propLogic6 _ _ fact483 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact638 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact485 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact639 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact487 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact640 : ¬(BaireSpace (sp14)) :=
  propLogic31 _ _ fact488 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact641 : T0Space (sp14) :=
  propLogic6 _ _ fact490 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact642 : TopologyByExample.TDSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact350 fact577 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact643 : ¬(T1Space (sp54)) :=
  have _h1392 : Nonempty (sp67) := condition617
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact644 : ¬(T1Space (sp39)) :=
  propLogic37 _ _ _ fact643 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact646 : ¬(T2Space (sp39)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact647 : TopologyByExample.DSpace (sp54) :=
  propLogic6 _ _ fact459 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact648 : TopologyByExample.DSpace (sp39) :=
  propLogic53 _ _ _ Shared03.fact329 fact647 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact346 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact347 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic28 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact652 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact653 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact654 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic28 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact655 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic37 _ _ _ fact593 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact656 : CompactSpace (sp39) :=
  propLogic53 _ _ _ Shared02.fact694 fact595 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact657 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic37 _ _ _ fact597 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact658 : ¬(PrespectralSpace (sp39)) :=
  propLogic37 _ _ _ fact599 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact659 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic37 _ _ _ fact601 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic37 _ _ _ fact603 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact661 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact662 : ¬(Finite (sp39)) :=
  propLogic28 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact663 : Countable (sp39) :=
  propLogic53 _ _ _ Shared03.fact316 fact607 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact664 : FirstCountableTopology (sp39) :=
  propLogic53 _ _ _ Shared03.fact335 fact609 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact665 : SecondCountableTopology (sp39) :=
  propLogic53 _ _ _ Shared03.fact334 fact611 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact666 : ¬(BaireSpace (sp39)) :=
  propLogic28 _ _ _ Shared03.fact320 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact667 : T0Space (sp39) :=
  propLogic53 _ _ _ Shared03.fact353 fact614 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp54)))
private theorem fact668 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic31 _ _ fact515 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition669 : Nonempty (sp48) := by
  have h1445 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h1445
  have h1444 : Nonempty (sp48) := inferInstance
  exact h1444
private theorem fact670 : ¬(T1Space (sp26)) :=
  have _h1446 : Nonempty (sp48) := condition669
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact671 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1449 : Nonempty (sp48) := condition669
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact672 : ¬(T2Space (sp26)) :=
  have _h1452 : Nonempty (sp48) := condition669
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact673 : TopologyByExample.DSpace (sp26) :=
  propLogic6 _ _ fact519 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact674 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic6 _ _ fact520 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact675 : TopologyByExample.SoberSpace (sp26) :=
  propLogic6 _ _ fact521 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact676 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic31 _ _ fact522 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact677 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic31 _ _ fact523 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact678 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic31 _ _ fact524 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact679 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic31 _ _ fact525 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact680 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic31 _ _ fact526 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact681 : CompactSpace (sp26) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact682 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic31 _ _ fact528 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact683 : ¬(PrespectralSpace (sp26)) :=
  propLogic31 _ _ fact529 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact684 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic31 _ _ fact530 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact685 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic31 _ _ fact531 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact686 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1481 : Nonempty (sp48) := condition669
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact687 : ¬(Finite (sp26)) :=
  propLogic31 _ _ fact533 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact688 : Countable (sp26) :=
  propLogic6 _ _ fact534 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact689 : FirstCountableTopology (sp26) :=
  propLogic6 _ _ fact535 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact690 : SecondCountableTopology (sp26) :=
  propLogic6 _ _ fact536 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact691 : ¬(BaireSpace (sp26)) :=
  propLogic31 _ _ fact537 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact692 : T0Space (sp26) :=
  propLogic6 _ _ fact538 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact693 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1496 : Nonempty (sp67) := condition617
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact694 : ¬(T2Space (sp54)) :=
  have _h1499 : Nonempty (sp67) := condition617
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact695 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic6 _ _ fact544 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact696 : TopologyByExample.SoberSpace (sp54) :=
  propLogic6 _ _ fact543 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact697 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1506 : Nonempty (sp67) := condition617
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact698 : ¬(Finite (sp54)) :=
  propLogic31 _ _ fact550 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact699 : ¬(BaireSpace (sp54)) :=
  propLogic31 _ _ fact551 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact700 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1209 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact701 : ¬(T1Space (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1211 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1203 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact703 : ¬(T2Space (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1212 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact704 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1201 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1213 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1208 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact707 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic52 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact711 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact712 : ¬(CompactSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact713 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact714 : ¬(PrespectralSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact715 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic54 _ _ _ Shared03.fact746 Shared01.fact1196 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic51 _ _ _ Shared01.fact1214 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact718 : ¬(Finite (sp47)) :=
  propLogic52 _ _ _ Shared03.fact759 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact719 : Countable (sp47) :=
  propLogic54 _ _ _ Shared03.fact740 Shared01.fact1200 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact720 : FirstCountableTopology (sp47) :=
  propLogic54 _ _ _ Shared03.fact760 Shared01.fact1202 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact721 : SecondCountableTopology (sp47) :=
  propLogic54 _ _ _ Shared03.fact764 Shared01.fact1207 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact722 : ¬(BaireSpace (sp47)) :=
  propLogic52 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact723 : T0Space (sp47) :=
  propLogic54 _ _ _ Shared03.fact765 Shared01.fact1210 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact724 : TopologyByExample.TDSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact762 Shared03.fact251 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : ¬(T1Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact457 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : ¬(T2Space (sp68)) :=
  propLogic29 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact728 : ¬(TopologyByExample.DSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact234 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact731 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic34 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact732 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact733 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact736 : ¬(CompactSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact738 : ¬(PrespectralSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic32 _ _ _ Shared03.fact746 Shared03.fact223 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(Finite (sp68)) :=
  propLogic29 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : Countable (sp68) :=
  propLogic32 _ _ _ Shared03.fact740 Shared03.fact232 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : FirstCountableTopology (sp68) :=
  propLogic32 _ _ _ Shared03.fact760 Shared03.fact238 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : SecondCountableTopology (sp68) :=
  propLogic32 _ _ _ Shared03.fact764 Shared03.fact245 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(BaireSpace (sp68)) :=
  propLogic29 _ _ _ Shared03.fact587 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : T0Space (sp68) :=
  propLogic32 _ _ _ Shared03.fact765 Shared03.fact247 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(T1Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : ¬(T2Space (sp58)) :=
  propLogic51 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : TopologyByExample.DSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact758 Shared01.fact795 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic51 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact758 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact759 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact760 : ¬(CompactSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact761 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact762 : ¬(PrespectralSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic54 _ _ _ Shared03.fact746 Shared01.fact789 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic52 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : ¬(Finite (sp58)) :=
  propLogic51 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : Countable (sp58) :=
  propLogic54 _ _ _ Shared03.fact740 Shared01.fact793 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : FirstCountableTopology (sp58) :=
  propLogic54 _ _ _ Shared03.fact760 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : SecondCountableTopology (sp58) :=
  propLogic54 _ _ _ Shared03.fact764 Shared01.fact803 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(BaireSpace (sp58)) :=
  propLogic51 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : T0Space (sp58) :=
  propLogic54 _ _ _ Shared03.fact765 Shared01.fact806 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : TopologyByExample.TDSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact762 Shared01.fact444 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact773 : ¬(T1Space (sp61)) :=
  propLogic29 _ _ _ Shared01.fact446 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact774 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact439 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact775 : ¬(T2Space (sp61)) :=
  propLogic29 _ _ _ Shared01.fact447 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact776 : TopologyByExample.DSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact758 Shared01.fact436 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact777 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact448 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact778 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact443 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact779 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic29 _ _ _ Shared01.fact428 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact780 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact441 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact781 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact429 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact782 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact431 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact783 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact784 : ¬(CompactSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact785 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact786 : ¬(PrespectralSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact787 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic32 _ _ _ Shared03.fact746 Shared01.fact432 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact788 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact789 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact449 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : ¬(Finite (sp61)) :=
  propLogic29 _ _ _ Shared01.fact437 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : Countable (sp61) :=
  propLogic32 _ _ _ Shared03.fact740 Shared01.fact435 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : FirstCountableTopology (sp61) :=
  propLogic32 _ _ _ Shared03.fact760 Shared01.fact438 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : SecondCountableTopology (sp61) :=
  propLogic32 _ _ _ Shared03.fact764 Shared01.fact442 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(BaireSpace (sp61)) :=
  propLogic29 _ _ _ Shared01.fact430 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : T0Space (sp61) :=
  propLogic32 _ _ _ Shared03.fact765 Shared01.fact445 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : TopologyByExample.TDSpace (sp70) :=
  propLogic32 _ _ _ Shared03.fact762 Shared03.fact350 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : T1Space (sp70) :=
  propLogic32 _ _ _ Shared03.fact757 Shared03.fact317 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic29 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : ¬(T2Space (sp70)) :=
  propLogic29 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : TopologyByExample.DSpace (sp70) :=
  propLogic32 _ _ _ Shared03.fact758 Shared03.fact329 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic29 _ _ _ Shared03.fact346 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic29 _ _ _ Shared03.fact347 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic29 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic29 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact805 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic29 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact806 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic29 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact807 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact808 : ¬(CompactSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact809 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact810 : ¬(PrespectralSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic32 _ _ _ Shared03.fact746 Shared01.fact133 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic29 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : ¬(Finite (sp70)) :=
  propLogic29 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : Countable (sp70) :=
  propLogic32 _ _ _ Shared03.fact740 Shared03.fact316 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : FirstCountableTopology (sp70) :=
  propLogic32 _ _ _ Shared03.fact760 Shared03.fact335 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : SecondCountableTopology (sp70) :=
  propLogic32 _ _ _ Shared03.fact764 Shared03.fact334 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(BaireSpace (sp70)) :=
  propLogic29 _ _ _ Shared03.fact320 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : T0Space (sp70) :=
  propLogic32 _ _ _ Shared03.fact765 Shared03.fact353 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact821 : ¬(T1Space (sp65)) :=
  propLogic29 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact823 : ¬(T2Space (sp65)) :=
  propLogic29 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact824 : TopologyByExample.DSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact758 Shared03.fact196 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact825 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact766 Shared03.fact198 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact826 : TopologyByExample.SoberSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact755 Shared03.fact197 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact827 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact828 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact763 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact829 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact737 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact830 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact736 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact831 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact756 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact832 : ¬(CompactSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact747 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact833 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact734 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact834 : ¬(PrespectralSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact748 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact835 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic32 _ _ _ Shared03.fact746 Shared03.fact201 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact761 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact838 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact839 : Countable (sp65) :=
  propLogic32 _ _ _ Shared03.fact740 Shared03.fact205 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact840 : FirstCountableTopology (sp65) :=
  propLogic32 _ _ _ Shared03.fact760 Shared03.fact208 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact841 : SecondCountableTopology (sp65) :=
  propLogic32 _ _ _ Shared03.fact764 Shared03.fact207 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact842 : ¬(BaireSpace (sp65)) :=
  propLogic34 _ _ _ Shared03.fact744 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact843 : T0Space (sp65) :=
  propLogic32 _ _ _ Shared03.fact765 Shared03.fact190 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact844 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic34 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact845 : ¬(T1Space (sp27)) :=
  propLogic34 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic34 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact847 : ¬(T2Space (sp27)) :=
  propLogic34 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact848 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact234 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact849 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ _ fact848 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact850 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact851 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ _ fact850 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact852 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact853 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ _ fact852 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic34 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic21 _ _ Shared03.fact763 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact856 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic37 _ _ _ fact855 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact857 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic29 _ _ _ fact856 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact858 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic37 _ _ _ fact88 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact859 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ _ fact858 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact860 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic37 _ _ _ fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ _ fact860 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact862 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic37 _ _ _ fact92 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact863 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic29 _ _ _ fact862 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact864 : CompactSpace (sp56) :=
  propLogic53 _ _ _ Shared03.fact225 fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact865 : CompactSpace (sp27) :=
  propLogic32 _ _ _ Shared03.fact202 fact864 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact866 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic37 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact867 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic29 _ _ _ fact866 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact868 : ¬(PrespectralSpace (sp56)) :=
  propLogic37 _ _ _ fact98 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact869 : ¬(PrespectralSpace (sp27)) :=
  propLogic29 _ _ _ fact868 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact870 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic53 _ _ _ Shared03.fact223 fact100 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact871 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic32 _ _ _ Shared03.fact201 fact870 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact872 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic37 _ _ _ fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact873 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic29 _ _ _ fact872 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact874 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic34 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact875 : ¬(Finite (sp27)) :=
  propLogic34 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact876 : Countable (sp69) :=
  propLogic23 _ _ Shared03.fact740 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact877 : Countable (sp56) :=
  propLogic53 _ _ _ Shared03.fact232 fact876 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact878 : Countable (sp27) :=
  propLogic32 _ _ _ Shared03.fact205 fact877 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact879 : FirstCountableTopology (sp56) :=
  propLogic53 _ _ _ Shared03.fact238 fact107 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact880 : FirstCountableTopology (sp27) :=
  propLogic32 _ _ _ Shared03.fact208 fact879 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact881 : SecondCountableTopology (sp69) :=
  propLogic23 _ _ Shared03.fact764 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact882 : SecondCountableTopology (sp56) :=
  propLogic53 _ _ _ Shared03.fact245 fact881 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact883 : SecondCountableTopology (sp27) :=
  propLogic32 _ _ _ Shared03.fact207 fact882 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact884 : ¬(BaireSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact587 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact885 : ¬(BaireSpace (sp27)) :=
  propLogic29 _ _ _ fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact886 : T0Space (sp56) :=
  propLogic53 _ _ _ Shared03.fact247 fact112 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact887 : T0Space (sp27) :=
  propLogic32 _ _ _ Shared03.fact190 fact886 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact888 : TopologyByExample.TDSpace (sp56) :=
  propLogic53 _ _ _ Shared03.fact251 fact77 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact889 : ¬(T1Space (sp56)) :=
  propLogic28 _ _ _ Shared03.fact457 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact890 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact891 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact892 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic37 _ _ _ fact85 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact893 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact894 : ¬(Finite (sp56)) :=
  propLogic28 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp69)))
private theorem fact895 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact805 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(T1Space (sp38)) :=
  propLogic51 _ _ _ Shared01.fact808 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact800 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : ¬(T2Space (sp38)) :=
  propLogic51 _ _ _ Shared01.fact809 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : TopologyByExample.DSpace (sp69) :=
  propLogic23 _ _ Shared03.fact758 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact900 : TopologyByExample.DSpace (sp38) :=
  propLogic54 _ _ _ fact899 Shared01.fact795 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact810 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact903 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic51 _ _ _ Shared01.fact784 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact904 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact802 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact905 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact785 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact906 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact787 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact907 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic52 _ _ _ fact92 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact908 : CompactSpace (sp38) :=
  propLogic54 _ _ _ fact94 Shared01.fact790 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact909 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic52 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact910 : ¬(PrespectralSpace (sp38)) :=
  propLogic52 _ _ _ fact98 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact911 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic54 _ _ _ fact100 Shared01.fact789 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact912 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic52 _ _ _ fact102 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact913 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact811 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact914 : ¬(Finite (sp38)) :=
  propLogic51 _ _ _ Shared01.fact796 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact915 : Countable (sp38) :=
  propLogic54 _ _ _ fact876 Shared01.fact793 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact916 : FirstCountableTopology (sp38) :=
  propLogic54 _ _ _ fact107 Shared01.fact799 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact917 : SecondCountableTopology (sp38) :=
  propLogic54 _ _ _ fact881 Shared01.fact803 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact918 : ¬(BaireSpace (sp38)) :=
  propLogic51 _ _ _ Shared01.fact786 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact919 : T0Space (sp38) :=
  propLogic54 _ _ _ fact112 Shared01.fact806 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact920 : TopologyByExample.TDSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact350 fact77 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact921 : ¬(T1Space (sp69)) :=
  have _h1956 : Nonempty ℚ := condition121
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact922 : ¬(T1Space (sp63)) :=
  propLogic37 _ _ _ fact921 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact923 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact924 : ¬(T2Space (sp63)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact925 : TopologyByExample.DSpace (sp63) :=
  propLogic53 _ _ _ Shared03.fact329 fact899 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact926 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact346 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact927 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact347 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact928 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic28 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact929 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact932 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic37 _ _ _ fact92 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact933 : CompactSpace (sp63) :=
  propLogic53 _ _ _ Shared02.fact694 fact94 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact934 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic37 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact935 : ¬(PrespectralSpace (sp63)) :=
  propLogic37 _ _ _ fact98 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact936 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic53 _ _ _ Shared01.fact133 fact100 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact937 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic37 _ _ _ fact102 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact938 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact939 : ¬(Finite (sp63)) :=
  propLogic28 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact940 : Countable (sp63) :=
  propLogic53 _ _ _ Shared03.fact316 fact876 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact941 : FirstCountableTopology (sp63) :=
  propLogic53 _ _ _ Shared03.fact335 fact107 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact942 : SecondCountableTopology (sp63) :=
  propLogic53 _ _ _ Shared03.fact334 fact881 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact943 : ¬(BaireSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact320 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact944 : T0Space (sp63) :=
  propLogic53 _ _ _ Shared03.fact353 fact112 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp69)))
private theorem fact945 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact191 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact946 : ¬(T1Space (sp52)) :=
  propLogic28 _ _ _ Shared03.fact211 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact947 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact209 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact948 : ¬(T2Space (sp52)) :=
  propLogic28 _ _ _ Shared03.fact212 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact949 : TopologyByExample.DSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact196 fact899 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact950 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic23 _ _ Shared03.fact766 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact951 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact198 fact950 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact952 : TopologyByExample.SoberSpace (sp69) :=
  propLogic23 _ _ Shared03.fact755 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact953 : TopologyByExample.SoberSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact197 fact952 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact954 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic28 _ _ _ Shared03.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic37 _ _ _ fact855 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact956 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic37 _ _ _ fact88 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact957 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic37 _ _ _ fact90 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact958 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic37 _ _ _ fact92 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact959 : CompactSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact202 fact94 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact960 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic37 _ _ _ fact96 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact961 : ¬(PrespectralSpace (sp52)) :=
  propLogic37 _ _ _ fact98 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact962 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic53 _ _ _ Shared03.fact201 fact100 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact963 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic37 _ _ _ fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact964 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic28 _ _ _ Shared03.fact214 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact965 : ¬(Finite (sp52)) :=
  propLogic28 _ _ _ Shared03.fact206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact966 : Countable (sp52) :=
  propLogic53 _ _ _ Shared03.fact205 fact876 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact967 : FirstCountableTopology (sp52) :=
  propLogic53 _ _ _ Shared03.fact208 fact107 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact968 : SecondCountableTopology (sp52) :=
  propLogic53 _ _ _ Shared03.fact207 fact881 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact969 : ¬(BaireSpace (sp52)) :=
  propLogic37 _ _ _ fact110 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact970 : T0Space (sp52) :=
  propLogic53 _ _ _ Shared03.fact190 fact112 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp69)))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h2056 : Nonempty ℚ := condition121
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact972 : ¬(T2Space (sp69)) :=
  have _h2059 : Nonempty ℚ := condition121
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact973 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h2062 : Nonempty ℚ := condition121
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact974 : ¬(Finite (sp69)) :=
  propLogic21 _ _ Shared03.fact759 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact975 : TopologyByExample.TDSpace (sp19) :=
  propLogic6 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition976 : Nonempty (sp42) := by
  have h2070 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h2070
  have h2069 : Nonempty (sp42) := inferInstance
  exact h2069
private theorem fact977 : ¬(T1Space (sp19)) :=
  have _h2071 : Nonempty (sp42) := condition976
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact978 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2074 : Nonempty (sp42) := condition976
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact979 : ¬(T2Space (sp19)) :=
  have _h2077 : Nonempty (sp42) := condition976
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact980 : TopologyByExample.DSpace (sp19) :=
  propLogic6 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact981 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic31 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact982 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic31 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact983 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic30 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact984 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic35 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact985 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic31 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact986 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic31 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact987 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic31 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact988 : ¬(CompactSpace (sp19)) :=
  propLogic31 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact989 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic31 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact990 : ¬(PrespectralSpace (sp19)) :=
  propLogic31 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact991 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic31 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact992 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact993 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2106 : Nonempty (sp42) := condition976
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact994 : ¬(Finite (sp19)) :=
  propLogic31 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact995 : Countable (sp19) :=
  propLogic6 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact996 : ¬(FirstCountableTopology (sp19)) :=
  propLogic31 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact997 : ¬(SecondCountableTopology (sp19)) :=
  propLogic31 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact998 : BaireSpace (sp19) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact999 : T0Space (sp19) :=
  propLogic6 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1000 : TopologyByExample.TDSpace (sp18) :=
  propLogic6 _ _ fact24 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1001 : Nonempty (sp41) := by
  have h2124 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h2124
  have h2123 : Nonempty (sp41) := inferInstance
  exact h2123
private theorem fact1002 : ¬(T1Space (sp18)) :=
  have _h2125 : Nonempty (sp41) := condition1001
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1003 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2128 : Nonempty (sp41) := condition1001
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1004 : ¬(T2Space (sp18)) :=
  have _h2131 : Nonempty (sp41) := condition1001
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1005 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic31 _ _ fact28 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1006 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact29 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1007 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact30 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1008 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ fact31 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1009 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic35 _ _ _ fact32 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1010 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact33 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1011 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact34 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1012 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic31 _ _ fact35 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1013 : ¬(CompactSpace (sp18)) :=
  propLogic31 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1014 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic31 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1015 : ¬(PrespectralSpace (sp18)) :=
  propLogic31 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1016 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic6 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1018 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2160 : Nonempty (sp41) := condition1001
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1019 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1020 : Countable (sp18) :=
  propLogic6 _ _ fact43 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1021 : ¬(FirstCountableTopology (sp18)) :=
  propLogic31 _ _ fact44 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1022 : ¬(SecondCountableTopology (sp18)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1023 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1024 : T0Space (sp18) :=
  propLogic6 _ _ fact47 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1025 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic31 _ _ fact140 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1026 : ¬(T1Space (sp20)) :=
  have _h2177 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1027 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2180 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1028 : ¬(T2Space (sp20)) :=
  have _h2183 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1029 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic31 _ _ fact144 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1030 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic31 _ _ fact145 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1031 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic31 _ _ fact146 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1032 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic30 _ _ fact150 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1033 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic35 _ _ _ fact152 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1034 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic31 _ _ fact154 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1035 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic31 _ _ fact156 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1036 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic31 _ _ fact157 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1037 : ¬(CompactSpace (sp20)) :=
  propLogic31 _ _ fact159 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1038 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic31 _ _ fact160 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1039 : ¬(PrespectralSpace (sp20)) :=
  propLogic31 _ _ fact162 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1040 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic31 _ _ fact163 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1041 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic31 _ _ fact165 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1042 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2212 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1043 : ¬(Finite (sp20)) :=
  propLogic31 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1044 : ¬(Countable (sp20)) :=
  propLogic31 _ _ fact171 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1045 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact172 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1046 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact174 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1047 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1048 : T0Space (sp20) :=
  propLogic6 _ _ fact176 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1049 : TopologyByExample.TDSpace (sp33) :=
  propLogic6 _ _ fact201 («conditional_rule.closed-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1050 : Nonempty (sp55) := by
  have h2230 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h2230
  have h2229 : Nonempty (sp55) := inferInstance
  exact h2229
private theorem fact1051 : ¬(T1Space (sp33)) :=
  have _h2231 : Nonempty (sp55) := condition1050
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp55)))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2234 : Nonempty (sp55) := condition1050
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp55)))
private theorem fact1053 : ¬(T2Space (sp33)) :=
  have _h2237 : Nonempty (sp55) := condition1050
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp55)))
private theorem fact1054 : TopologyByExample.DSpace (sp33) :=
  propLogic6 _ _ fact205 («conditional_rule.closed-extension-d-space» (X := (sp55)))
private theorem fact1055 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic31 _ _ fact206 («conditional_rule.closed-extension-well-filtered» (X := (sp55)))
private theorem fact1056 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic31 _ _ fact207 («conditional_rule.closed-extension-sober» (X := (sp55)))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic30 _ _ fact208 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp55)))
private theorem fact1058 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic35 _ _ _ fact209 («conditional_rule.closed-extension-scott» (X := (sp55)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic31 _ _ fact210 («conditional_rule.closed-extension-b-space» (X := (sp55)))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic31 _ _ fact211 («conditional_rule.closed-extension-c-space» (X := (sp55)))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic31 _ _ fact212 («conditional_rule.closed-extension-core-compact» (X := (sp55)))
private theorem fact1062 : ¬(CompactSpace (sp33)) :=
  propLogic31 _ _ fact213 («conditional_rule.closed-extension-compact» (X := (sp55)))
private theorem fact1063 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic31 _ _ fact214 («conditional_rule.closed-extension-locally-compact» (X := (sp55)))
private theorem fact1064 : ¬(PrespectralSpace (sp33)) :=
  propLogic31 _ _ fact215 («conditional_rule.closed-extension-compact-open-basis» (X := (sp55)))
private theorem fact1065 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic31 _ _ fact216 («conditional_rule.closed-extension-coherent» (X := (sp55)))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic31 _ _ fact217 («conditional_rule.closed-extension-noetherian» (X := (sp55)))
private theorem fact1067 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2266 : Nonempty (sp55) := condition1050
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1068 : ¬(Finite (sp33)) :=
  propLogic31 _ _ fact219 («conditional_rule.closed-extension-finite» (X := (sp55)))
private theorem fact1069 : ¬(Countable (sp33)) :=
  propLogic31 _ _ fact220 («conditional_rule.closed-extension-countable» (X := (sp55)))
private theorem fact1070 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ fact221 («conditional_rule.closed-extension-first-countable» (X := (sp55)))
private theorem fact1071 : SecondCountableTopology (sp33) :=
  propLogic6 _ _ fact222 («conditional_rule.closed-extension-second-countable» (X := (sp55)))
private theorem fact1072 : BaireSpace (sp33) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp55)))
private theorem fact1073 : T0Space (sp33) :=
  propLogic6 _ _ fact224 («conditional_rule.closed-extension-t0» (X := (sp55)))
private theorem fact1074 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic21 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1075 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic21 _ _ fact230 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1076 : ¬(T1Space (sp9)) :=
  propLogic1 _ _ fact1075 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp9)))
private theorem fact1077 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic21 _ _ fact241 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1077 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1079 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1080 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h2295 : Nonempty (sp46) := condition226
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1081 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic20 _ _ fact1080 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1082 : ¬(T2Space (sp9)) :=
  propLogic27 _ _ _ fact1079 fact1081 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1083 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic21 _ _ fact231 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1084 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic21 _ _ fact232 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1085 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ fact233 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1086 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic97 _ _ _ fact234 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1087 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic21 _ _ fact235 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1088 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic21 _ _ fact236 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1089 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic21 _ _ fact237 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1090 : CompactSpace (sp9) :=
  propLogic23 _ _ fact238 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1091 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic21 _ _ fact239 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1092 : ¬(PrespectralSpace (sp9)) :=
  propLogic21 _ _ fact240 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1093 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic21 _ _ fact242 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1094 : PreconnectedSpace (sp9) :=
  propLogic5 _ _ fact1079 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1095 : ¬(IndiscreteTopology (sp9)) :=
  propLogic3 _ _ fact1093 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp9)))
private theorem fact1096 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic45 _ _ _ fact1094 fact1095 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp9)))
private theorem fact1097 : ¬(Finite (sp9)) :=
  propLogic21 _ _ fact244 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1098 : ¬(Countable (sp9)) :=
  propLogic21 _ _ fact245 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1099 : FirstCountableTopology (sp9) :=
  propLogic23 _ _ fact246 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1100 : SecondCountableTopology (sp9) :=
  propLogic23 _ _ fact247 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1101 : BaireSpace (sp9) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1102 : T0Space (sp9) :=
  propLogic23 _ _ fact249 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1103 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic31 _ _ Shared03.fact687 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1104 : ¬(T1Space (sp25)) :=
  have _h2342 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1105 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2345 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1106 : ¬(T2Space (sp25)) :=
  have _h2348 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1107 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic31 _ _ Shared03.fact676 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1108 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic31 _ _ Shared03.fact692 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1109 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic31 _ _ Shared03.fact685 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1110 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic30 _ _ fact149 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1111 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic35 _ _ _ fact151 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic31 _ _ fact153 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1113 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic31 _ _ fact155 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1114 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic6 _ _ Shared03.fact674 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1115 : ¬(CompactSpace (sp25)) :=
  propLogic31 _ _ fact158 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1116 : LocallyCompactSpace (sp25) :=
  propLogic6 _ _ Shared03.fact681 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1117 : ¬(PrespectralSpace (sp25)) :=
  propLogic31 _ _ fact161 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1118 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic31 _ _ Shared03.fact670 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic31 _ _ fact164 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2377 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1121 : ¬(Finite (sp25)) :=
  propLogic31 _ _ fact168 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1122 : ¬(Countable (sp25)) :=
  propLogic31 _ _ fact170 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1123 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ Shared03.fact679 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1124 : SecondCountableTopology (sp25) :=
  propLogic6 _ _ fact173 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1125 : BaireSpace (sp25) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1126 : T0Space (sp25) :=
  propLogic6 _ _ Shared03.fact688 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic21 _ _ fact274 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1128 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic21 _ _ fact279 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1129 : ¬(T1Space (sp12)) :=
  propLogic1 _ _ fact1128 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp12)))
private theorem fact1130 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic21 _ _ fact290 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic1 _ _ fact1130 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact1132 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp28)))
private theorem fact1133 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp28)) :=
  have _h2406 : Nonempty (sp49) := condition275
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1134 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic20 _ _ fact1133 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp28)))
private theorem fact1135 : ¬(T2Space (sp12)) :=
  propLogic27 _ _ _ fact1132 fact1134 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1136 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic21 _ _ fact280 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1137 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic21 _ _ fact281 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic20 _ _ fact282 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1139 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact283 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1140 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic21 _ _ fact284 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1141 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic21 _ _ fact285 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1142 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic23 _ _ fact286 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1143 : CompactSpace (sp12) :=
  propLogic23 _ _ fact287 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1144 : LocallyCompactSpace (sp12) :=
  propLogic23 _ _ fact288 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1145 : ¬(PrespectralSpace (sp12)) :=
  propLogic21 _ _ fact289 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1146 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic21 _ _ fact291 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1147 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic27 _ _ _ fact1144 fact1145 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp12)))
private theorem fact1148 : ¬(Finite (sp12)) :=
  propLogic21 _ _ fact293 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1149 : ¬(Countable (sp12)) :=
  propLogic21 _ _ fact294 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1150 : FirstCountableTopology (sp12) :=
  propLogic23 _ _ fact295 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1151 : SecondCountableTopology (sp12) :=
  propLogic23 _ _ fact296 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1152 : BaireSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1153 : T0Space (sp12) :=
  propLogic23 _ _ fact298 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1154 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic31 _ _ fact324 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1155 : ¬(T1Space (sp51)) :=
  have _h2449 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1156 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2452 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1157 : ¬(T2Space (sp51)) :=
  have _h2455 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1158 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic31 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1159 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic31 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1160 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic31 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1161 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic30 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1162 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic35 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1163 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic31 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1164 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic31 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1165 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic31 _ _ fact335 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1166 : ¬(CompactSpace (sp51)) :=
  propLogic31 _ _ fact336 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1167 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic31 _ _ fact337 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1168 : ¬(PrespectralSpace (sp51)) :=
  propLogic31 _ _ fact338 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1169 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic6 _ _ fact339 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1170 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic31 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1171 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2484 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1172 : ¬(Finite (sp51)) :=
  propLogic31 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1173 : ¬(Countable (sp51)) :=
  propLogic31 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1174 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1175 : SecondCountableTopology (sp51) :=
  propLogic6 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1176 : BaireSpace (sp51) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1177 : T0Space (sp51) :=
  propLogic6 _ _ fact347 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1178 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic21 _ _ fact348 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1179 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic21 _ _ fact353 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1180 : ¬(T1Space (sp32)) :=
  propLogic1 _ _ fact1179 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp32)))
private theorem fact1181 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic21 _ _ fact354 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1182 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic3 _ _ fact1181 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp32)))
private theorem fact1183 : TopologyByExample.PathPreconnectedSpace (sp32) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h2513 : Nonempty (sp66) := condition349
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1185 : ¬(TopologyByExample.ArcConnectedSpace (sp32)) :=
  propLogic20 _ _ fact1184 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1186 : ¬(T2Space (sp32)) :=
  propLogic27 _ _ _ fact1183 fact1185 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp32)))
private theorem fact1187 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic21 _ _ fact355 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic20 _ _ fact356 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1189 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic97 _ _ _ fact357 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic21 _ _ fact358 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic21 _ _ fact359 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1192 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic21 _ _ fact360 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1193 : CompactSpace (sp32) :=
  propLogic23 _ _ fact361 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1194 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic21 _ _ fact362 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1195 : ¬(PrespectralSpace (sp32)) :=
  propLogic21 _ _ fact363 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1196 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic23 _ _ fact364 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic21 _ _ fact365 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1198 : PreconnectedSpace (sp32) :=
  propLogic5 _ _ fact1183 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp32)))
private theorem fact1199 : ¬(IndiscreteTopology (sp32)) :=
  propLogic3 _ _ fact1197 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp32)))
private theorem fact1200 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic45 _ _ _ fact1198 fact1199 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp32)))
private theorem fact1201 : ¬(Finite (sp32)) :=
  propLogic21 _ _ fact367 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1202 : ¬(Countable (sp32)) :=
  propLogic21 _ _ fact368 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1203 : FirstCountableTopology (sp32) :=
  propLogic23 _ _ fact369 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1204 : SecondCountableTopology (sp32) :=
  propLogic23 _ _ fact370 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1205 : BaireSpace (sp32) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1206 : T0Space (sp32) :=
  propLogic23 _ _ fact372 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1207 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic31 _ _ fact455 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1208 : ¬(T1Space (sp13)) :=
  have _h2560 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2563 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1210 : ¬(T2Space (sp13)) :=
  have _h2566 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1211 : TopologyByExample.DSpace (sp13) :=
  propLogic6 _ _ fact460 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1212 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact461 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1213 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact462 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic30 _ _ fact463 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1215 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic35 _ _ _ fact464 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1216 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact465 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1217 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact466 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1218 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic31 _ _ fact469 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1219 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ fact471 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1220 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic31 _ _ fact473 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1221 : ¬(PrespectralSpace (sp13)) :=
  propLogic31 _ _ fact475 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1222 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic31 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1223 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact479 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1224 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2595 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1225 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact481 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1226 : Countable (sp13) :=
  propLogic6 _ _ fact483 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1227 : FirstCountableTopology (sp13) :=
  propLogic6 _ _ fact485 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1228 : SecondCountableTopology (sp13) :=
  propLogic6 _ _ fact487 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1229 : BaireSpace (sp13) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1230 : T0Space (sp13) :=
  propLogic6 _ _ fact490 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1231 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic21 _ _ fact616 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1232 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1231 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1233 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic21 _ _ fact633 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1234 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact1233 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1235 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1236 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h2622 : Nonempty (sp35) := condition618
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1237 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic20 _ _ fact1236 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1238 : ¬(T2Space (sp4)) :=
  propLogic27 _ _ _ fact1235 fact1237 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1239 : TopologyByExample.DSpace (sp4) :=
  propLogic23 _ _ fact622 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1240 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic21 _ _ fact623 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1241 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic21 _ _ fact624 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic20 _ _ fact625 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1243 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact626 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic21 _ _ fact627 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1245 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic21 _ _ fact628 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1246 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic21 _ _ fact629 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1247 : CompactSpace (sp4) :=
  propLogic23 _ _ fact630 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1248 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic21 _ _ fact631 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1249 : ¬(PrespectralSpace (sp4)) :=
  propLogic21 _ _ fact632 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic21 _ _ fact634 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1251 : PreconnectedSpace (sp4) :=
  propLogic5 _ _ fact1235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1252 : ¬(IndiscreteTopology (sp4)) :=
  propLogic3 _ _ fact1250 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1253 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic45 _ _ _ fact1251 fact1252 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1254 : ¬(Finite (sp4)) :=
  propLogic21 _ _ fact636 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1255 : Countable (sp4) :=
  propLogic23 _ _ fact637 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1256 : FirstCountableTopology (sp4) :=
  propLogic23 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1257 : SecondCountableTopology (sp4) :=
  propLogic23 _ _ fact639 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1258 : BaireSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1259 : T0Space (sp4) :=
  propLogic23 _ _ fact641 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1260 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact642 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1261 : Nonempty (CofiniteTopology ℕ) := by
  have h2673 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2673
  have h2672 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2673
    exact (inferInstance))
  exact h2672
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1262 : Nonempty (sp39) := by
  have h2674 : Nonempty (CofiniteTopology ℕ) := condition1261
  let : Nonempty (CofiniteTopology ℕ) := h2674
  have h2671 : Nonempty (sp39) := inferInstance
  exact h2671
private theorem fact1263 : ¬(T1Space (sp17)) :=
  have _h2675 : Nonempty (sp39) := condition1262
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1264 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2678 : Nonempty (sp39) := condition1262
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1265 : ¬(T2Space (sp17)) :=
  have _h2681 : Nonempty (sp39) := condition1262
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1266 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact648 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1267 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact649 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1268 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact650 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1269 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ fact651 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1270 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic35 _ _ _ fact652 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1271 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact653 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1272 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact654 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1273 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic31 _ _ fact655 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1274 : CompactSpace (sp17) :=
  propLogic6 _ _ fact656 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1275 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic31 _ _ fact657 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1276 : ¬(PrespectralSpace (sp17)) :=
  propLogic31 _ _ fact658 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1277 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic31 _ _ fact659 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1278 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact660 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1279 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2710 : Nonempty (sp39) := condition1262
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1280 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact662 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1281 : Countable (sp17) :=
  propLogic6 _ _ fact663 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1282 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact664 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1283 : SecondCountableTopology (sp17) :=
  propLogic6 _ _ fact665 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1284 : BaireSpace (sp17) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1285 : T0Space (sp17) :=
  propLogic6 _ _ fact667 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1286 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact748 («conditional_rule.closed-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1287 : Nonempty (sp58) := by
  have h2728 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h2728
  have h2727 : Nonempty (sp58) := inferInstance
  exact h2727
private theorem fact1288 : ¬(T1Space (sp37)) :=
  have _h2729 : Nonempty (sp58) := condition1287
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2732 : Nonempty (sp58) := condition1287
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1290 : ¬(T2Space (sp37)) :=
  have _h2735 : Nonempty (sp58) := condition1287
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1291 : TopologyByExample.DSpace (sp37) :=
  propLogic6 _ _ fact752 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact753 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact754 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic30 _ _ fact755 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic35 _ _ _ fact756 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact757 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact758 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1298 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic31 _ _ fact759 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1299 : ¬(CompactSpace (sp37)) :=
  propLogic31 _ _ fact760 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1300 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic31 _ _ fact761 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1301 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact762 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1302 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic6 _ _ fact763 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact764 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2764 : Nonempty (sp58) := condition1287
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1305 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact766 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1306 : Countable (sp37) :=
  propLogic6 _ _ fact767 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1307 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ fact768 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1308 : SecondCountableTopology (sp37) :=
  propLogic6 _ _ fact769 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1309 : BaireSpace (sp37) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1310 : T0Space (sp37) :=
  propLogic6 _ _ fact771 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1311 : TopologyByExample.TDSpace (sp60) :=
  propLogic6 _ _ fact796 («conditional_rule.closed-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty (sp70) := by
  have h2782 : Nonempty ℚ := condition121
  let : Nonempty ℚ := h2782
  have h2781 : Nonempty (sp70) := inferInstance
  exact h2781
private theorem fact1313 : ¬(T1Space (sp60)) :=
  have _h2783 : Nonempty (sp70) := condition1312
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2786 : Nonempty (sp70) := condition1312
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1315 : ¬(T2Space (sp60)) :=
  have _h2789 : Nonempty (sp70) := condition1312
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1316 : TopologyByExample.DSpace (sp60) :=
  propLogic6 _ _ fact800 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic31 _ _ fact801 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic31 _ _ fact802 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic30 _ _ fact803 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic35 _ _ _ fact804 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic31 _ _ fact805 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic31 _ _ fact806 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1323 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic31 _ _ fact807 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1324 : ¬(CompactSpace (sp60)) :=
  propLogic31 _ _ fact808 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1325 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic31 _ _ fact809 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1326 : ¬(PrespectralSpace (sp60)) :=
  propLogic31 _ _ fact810 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1327 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic6 _ _ fact811 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic31 _ _ fact812 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2818 : Nonempty (sp70) := condition1312
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1330 : ¬(Finite (sp60)) :=
  propLogic31 _ _ fact814 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1331 : Countable (sp60) :=
  propLogic6 _ _ fact815 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1332 : FirstCountableTopology (sp60) :=
  propLogic6 _ _ fact816 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1333 : SecondCountableTopology (sp60) :=
  propLogic6 _ _ fact817 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1334 : BaireSpace (sp60) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1335 : T0Space (sp60) :=
  propLogic6 _ _ fact819 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ fact895 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1337 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2838 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2838
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1338 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2837 : Nonempty (CofiniteTopology ℕ) := condition1261
  let : Nonempty (CofiniteTopology ℕ) := h2837
  have h2839 : Nonempty TopologyByExample.NatTopScottSpace := condition1337
  let : Nonempty TopologyByExample.NatTopScottSpace := h2839
  have h2836 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2836
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1339 : Nonempty (sp38) := by
  have h2840 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1338
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2840
  have h2835 : Nonempty (sp38) := inferInstance
  exact h2835
private theorem fact1340 : ¬(T1Space (sp16)) :=
  have _h2841 : Nonempty (sp38) := condition1339
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2844 : Nonempty (sp38) := condition1339
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1342 : ¬(T2Space (sp16)) :=
  have _h2847 : Nonempty (sp38) := condition1339
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1343 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact900 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1344 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact901 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact902 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic30 _ _ fact903 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic35 _ _ _ fact904 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact905 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact906 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1350 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic31 _ _ fact907 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1351 : CompactSpace (sp16) :=
  propLogic6 _ _ fact908 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1352 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic31 _ _ fact909 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1353 : ¬(PrespectralSpace (sp16)) :=
  propLogic31 _ _ fact910 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1354 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic6 _ _ fact911 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact912 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2876 : Nonempty (sp38) := condition1339
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1357 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact914 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1358 : Countable (sp16) :=
  propLogic6 _ _ fact915 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1359 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact916 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1360 : SecondCountableTopology (sp16) :=
  propLogic6 _ _ fact917 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1361 : BaireSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1362 : T0Space (sp16) :=
  propLogic6 _ _ fact919 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1363 : TopologyByExample.TDSpace (sp40) :=
  propLogic6 _ _ fact920 («conditional_rule.closed-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1364 : Nonempty (sp63) := by
  have h2894 : Nonempty (CofiniteTopology ℕ) := condition1261
  let : Nonempty (CofiniteTopology ℕ) := h2894
  have h2893 : Nonempty (sp63) := inferInstance
  exact h2893
private theorem fact1365 : ¬(T1Space (sp40)) :=
  have _h2895 : Nonempty (sp63) := condition1364
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h2898 : Nonempty (sp63) := condition1364
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1367 : ¬(T2Space (sp40)) :=
  have _h2901 : Nonempty (sp63) := condition1364
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1368 : TopologyByExample.DSpace (sp40) :=
  propLogic6 _ _ fact925 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic31 _ _ fact926 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic31 _ _ fact927 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic30 _ _ fact928 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic35 _ _ _ fact929 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic31 _ _ fact930 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic31 _ _ fact931 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1375 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic31 _ _ fact932 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1376 : CompactSpace (sp40) :=
  propLogic6 _ _ fact933 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1377 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic31 _ _ fact934 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1378 : ¬(PrespectralSpace (sp40)) :=
  propLogic31 _ _ fact935 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1379 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic6 _ _ fact936 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic31 _ _ fact937 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h2930 : Nonempty (sp63) := condition1364
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1382 : ¬(Finite (sp40)) :=
  propLogic31 _ _ fact939 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1383 : Countable (sp40) :=
  propLogic6 _ _ fact940 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1384 : FirstCountableTopology (sp40) :=
  propLogic6 _ _ fact941 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1385 : SecondCountableTopology (sp40) :=
  propLogic6 _ _ fact942 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1386 : BaireSpace (sp40) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1387 : T0Space (sp40) :=
  propLogic6 _ _ fact944 («conditional_rule.closed-extension-t0» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1388 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h2946 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h2946
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1389 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2949 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2950 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2949
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2950
  have h2948 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2949
    let h_nonempty := h2950
    exact (inferInstance))
  exact h2948
private theorem fact1390 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2947 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h2951 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic29 _ _ _ Shared03.fact90 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1391 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2954 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2954
  have h2955 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2955
  have h2953 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2953
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1392 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2957 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2957
private theorem fact1393 : ¬(TopologyByExample.TDSpace (sp15)) :=
  have _h2956 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2958 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1390 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1394 : ¬(T1Space (sp15)) :=
  have _h2961 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2962 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact463 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2965 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic60 _ _ _ Shared02.fact458 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1396 : ¬(T2Space (sp15)) :=
  have _h2969 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact464 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1397 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2974 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h2975 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic29 _ _ _ Shared03.fact72 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1398 : ¬(TopologyByExample.DSpace (sp15)) :=
  have _h2977 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1397 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2982 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h2983 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic68 _ _ _ _ _ Shared03.fact442 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1400 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  have _h2985 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2986 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic39 _ _ _ _ _ fact1399 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1401 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2990 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h2991 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic34 _ _ _ Shared03.fact450 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1402 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  have _h2993 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h2994 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1401 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1403 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2998 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h2999 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic34 _ _ _ Shared03.fact418 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1404 : ¬(AlexandrovDiscrete (sp15)) :=
  have _h3001 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1403 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1405 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3006 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h3007 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic68 _ _ _ _ _ Shared03.fact446 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1406 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  have _h3009 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3010 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic39 _ _ _ _ _ fact1405 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1407 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3014 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h3015 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic34 _ _ _ Shared03.fact422 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1408 : ¬(TopologyByExample.BSpace (sp15)) :=
  have _h3017 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1407 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1409 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3022 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h3023 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic34 _ _ _ Shared03.fact421 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1410 : ¬(TopologyByExample.CSpace (sp15)) :=
  have _h3025 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1409 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1411 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic10 _ _ _ Shared03.fact434 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1412 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic9 _ _ _ fact1411 Shared02.fact194 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1413 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic10 _ _ _ Shared03.fact430 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1414 : CompactSpace (sp15) :=
  propLogic9 _ _ _ fact1413 Shared02.fact453 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1415 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic10 _ _ _ Shared03.fact433 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1416 : LocallyCompactSpace (sp15) :=
  propLogic9 _ _ _ fact1415 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1417 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3042 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h3043 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic29 _ _ _ Shared03.fact55 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1418 : ¬(PrespectralSpace (sp15)) :=
  have _h3045 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3046 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1417 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1419 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  have _h3049 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic59 _ _ _ _ _ Shared02.fact171 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1420 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  have _h3053 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3054 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact459 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3057 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact467 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1422 : ¬(Finite (sp15)) :=
  have _h3061 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3062 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact456 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1423 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic10 _ _ _ Shared03.fact436 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1424 : Countable (sp15) :=
  propLogic9 _ _ _ fact1423 Shared02.fact205 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1425 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3070 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic20 _ _ Shared03.fact417 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1426 : ¬(FirstCountableTopology (sp15)) :=
  have _h3072 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic20 _ _ fact1425 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1427 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3076 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic20 _ _ Shared03.fact448 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1428 : ¬(SecondCountableTopology (sp15)) :=
  have _h3078 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic20 _ _ fact1427 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1429 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3082 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1388
  have _h3083 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic96 _ _ _ _ _ _ _ Shared03.fact424 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1430 : ¬(BaireSpace (sp15)) :=
  have _h3085 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1391
  have _h3086 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic58 _ _ _ _ _ _ _ fact1429 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1431 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic10 _ _ _ Shared03.fact455 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1432 : T0Space (sp15) :=
  propLogic9 _ _ _ fact1431 Shared02.fact253 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1433 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3094 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3095 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic37 _ _ _ Shared03.fact90 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1434 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3098 : Nonempty (CofiniteTopology ℕ) := condition1261
  let : Nonempty (CofiniteTopology ℕ) := h3098
  have h3099 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3099
  have h3097 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3097
private theorem fact1435 : ¬(TopologyByExample.TDSpace (sp31)) :=
  have _h3100 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3101 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1433 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1436 : ¬(T1Space (sp31)) :=
  have _h3104 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact463 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1437 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h3108 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic60 _ _ _ Shared02.fact458 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1438 : ¬(T2Space (sp31)) :=
  have _h3112 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3113 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact464 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3117 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3118 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic37 _ _ _ Shared03.fact72 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1440 : ¬(TopologyByExample.DSpace (sp31)) :=
  have _h3120 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3121 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1439 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3125 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3126 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic39 _ _ _ _ _ Shared03.fact346 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1442 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  have _h3128 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3129 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic39 _ _ _ _ _ fact1441 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1443 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3133 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3134 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic28 _ _ _ Shared03.fact347 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1444 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  have _h3136 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3137 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1443 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3141 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3142 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic28 _ _ _ Shared02.fact673 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1446 : ¬(AlexandrovDiscrete (sp31)) :=
  have _h3144 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3145 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1445 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3149 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3150 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic39 _ _ _ _ _ Shared02.fact722 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1448 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  have _h3152 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3153 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic39 _ _ _ _ _ fact1447 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1449 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3157 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3158 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1450 : ¬(TopologyByExample.BSpace (sp31)) :=
  have _h3160 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3161 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1449 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3165 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3166 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic28 _ _ _ Shared02.fact681 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp31)) :=
  have _h3168 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3169 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1451 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1453 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared02.fact701 Shared03.fact68 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1454 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic9 _ _ _ fact1453 Shared02.fact194 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1455 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared02.fact694 Shared03.fact63 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1456 : CompactSpace (sp31) :=
  propLogic9 _ _ _ fact1455 Shared02.fact453 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1457 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared02.fact700 Shared03.fact67 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1458 : LocallyCompactSpace (sp31) :=
  propLogic9 _ _ _ fact1457 Shared02.fact193 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1459 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3185 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3186 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic37 _ _ _ Shared03.fact55 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1460 : ¬(PrespectralSpace (sp31)) :=
  have _h3188 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3189 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic28 _ _ _ fact1459 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  have _h3192 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3193 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic59 _ _ _ _ _ Shared02.fact171 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1462 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  have _h3196 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3197 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact459 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1463 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3200 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3201 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact467 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1464 : ¬(Finite (sp31)) :=
  have _h3204 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3205 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic37 _ _ _ Shared02.fact456 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1465 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared03.fact316 Shared03.fact70 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1466 : Countable (sp31) :=
  propLogic9 _ _ _ fact1465 Shared02.fact205 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1467 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared03.fact335 Shared03.fact79 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1468 : FirstCountableTopology (sp31) :=
  propLogic9 _ _ _ fact1467 Shared02.fact457 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1469 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared03.fact334 Shared03.fact78 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1470 : SecondCountableTopology (sp31) :=
  propLogic9 _ _ _ fact1469 Shared02.fact460 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1471 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3221 : Nonempty (CofiniteTopology ℕ) := condition1261
  have _h3222 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1389
  propLogic58 _ _ _ _ _ _ _ Shared03.fact320 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1472 : ¬(BaireSpace (sp31)) :=
  have _h3224 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1434
  have _h3225 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1392
  propLogic58 _ _ _ _ _ _ _ fact1471 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1473 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ _ _ Shared03.fact353 Shared03.fact74 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1474 : T0Space (sp31) :=
  propLogic9 _ _ _ fact1473 Shared02.fact253 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1475 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1476 : ¬(T1Space (sp29)) :=
  propLogic28 _ _ _ Shared03.fact93 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1477 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1478 : ¬(T2Space (sp29)) :=
  propLogic28 _ _ _ Shared03.fact94 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1479 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact73 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1480 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact95 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1481 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact89 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1482 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic28 _ _ _ Shared03.fact58 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1483 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic37 _ _ _ Shared01.fact1332 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1484 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact59 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1485 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic37 _ _ _ Shared01.fact1317 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1486 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic53 _ _ _ Shared03.fact69 Shared03.fact705 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1487 : CompactSpace (sp29) :=
  propLogic53 _ _ _ Shared03.fact64 Shared03.fact700 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1488 : LocallyCompactSpace (sp29) :=
  propLogic53 _ _ _ Shared03.fact83 Shared03.fact704 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1489 : ¬(PrespectralSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact65 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1490 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic37 _ _ _ Shared03.fact698 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1491 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact85 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1492 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact96 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1493 : ¬(Finite (sp29)) :=
  propLogic28 _ _ _ Shared03.fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1494 : Countable (sp29) :=
  propLogic53 _ _ _ Shared03.fact71 Shared03.fact709 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1495 : FirstCountableTopology (sp29) :=
  propLogic53 _ _ _ Shared03.fact80 Shared01.fact1329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1496 : SecondCountableTopology (sp29) :=
  propLogic53 _ _ _ Shared03.fact86 Shared03.fact707 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1497 : BaireSpace (sp29) :=
  propLogic53 _ _ _ Shared03.fact60 Shared01.fact1320 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1498 : T0Space (sp29) :=
  propLogic53 _ _ _ Shared03.fact92 Shared03.fact726 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1499 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact90 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1500 : ¬(T1Space (sp45)) :=
  propLogic29 _ _ _ Shared01.fact1044 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact443 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1502 : ¬(T2Space (sp45)) :=
  propLogic34 _ _ _ Shared03.fact460 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1503 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact72 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1504 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact442 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1505 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact450 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1506 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic34 _ _ _ Shared03.fact418 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1507 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact446 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1508 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1509 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1510 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic32 _ _ _ Shared03.fact434 Shared03.fact68 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1511 : CompactSpace (sp45) :=
  propLogic32 _ _ _ Shared03.fact430 Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1512 : LocallyCompactSpace (sp45) :=
  propLogic32 _ _ _ Shared03.fact433 Shared03.fact67 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1513 : ¬(PrespectralSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact55 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1514 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic32 _ _ _ Shared02.fact6 Shared03.fact61 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic29 _ _ _ Shared03.fact84 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact464 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1517 : ¬(Finite (sp45)) :=
  propLogic34 _ _ _ Shared03.fact439 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1518 : Countable (sp45) :=
  propLogic32 _ _ _ Shared03.fact436 Shared03.fact70 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1519 : ¬(FirstCountableTopology (sp45)) :=
  propLogic34 _ _ _ Shared03.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1520 : ¬(SecondCountableTopology (sp45)) :=
  propLogic34 _ _ _ Shared03.fact448 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1521 : ¬(BaireSpace (sp45)) :=
  propLogic34 _ _ _ Shared03.fact424 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1522 : T0Space (sp45) :=
  propLogic32 _ _ _ Shared03.fact455 Shared03.fact74 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1523 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact90 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1524 : ¬(T1Space (sp62)) :=
  propLogic37 _ _ _ Shared01.fact1044 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic28 _ _ _ Shared02.fact718 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1526 : ¬(T2Space (sp62)) :=
  propLogic28 _ _ _ Shared02.fact733 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1527 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact72 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact346 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact347 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic28 _ _ _ Shared02.fact673 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic28 _ _ _ Shared02.fact722 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic28 _ _ _ Shared02.fact682 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic28 _ _ _ Shared02.fact681 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1534 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact701 Shared03.fact68 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1535 : CompactSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact694 Shared03.fact63 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1536 : LocallyCompactSpace (sp62) :=
  propLogic53 _ _ _ Shared02.fact700 Shared03.fact67 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1537 : ¬(PrespectralSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact55 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic53 _ _ _ Shared01.fact133 Shared03.fact61 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic37 _ _ _ Shared03.fact84 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic28 _ _ _ Shared02.fact738 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1541 : ¬(Finite (sp62)) :=
  propLogic28 _ _ _ Shared02.fact714 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1542 : Countable (sp62) :=
  propLogic53 _ _ _ Shared03.fact316 Shared03.fact70 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1543 : FirstCountableTopology (sp62) :=
  propLogic53 _ _ _ Shared03.fact335 Shared03.fact79 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1544 : SecondCountableTopology (sp62) :=
  propLogic53 _ _ _ Shared03.fact334 Shared03.fact78 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1545 : ¬(BaireSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact320 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1546 : T0Space (sp62) :=
  propLogic53 _ _ _ Shared03.fact353 Shared03.fact74 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1547 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ Shared03.fact90 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1548 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic28 _ _ _ fact1547 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1549 : ¬(T1Space (sp21)) :=
  propLogic37 _ _ _ Shared03.fact457 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic37 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1551 : ¬(T2Space (sp21)) :=
  propLogic37 _ _ _ Shared03.fact611 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1552 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic37 _ _ _ Shared03.fact234 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic37 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1554 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic37 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1555 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ Shared03.fact57 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic28 _ _ _ fact1555 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1557 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ Shared02.fact291 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1558 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic28 _ _ _ fact1557 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1559 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ Shared03.fact56 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic28 _ _ _ fact1559 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1561 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact270 Shared03.fact66 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1562 : TopologyByExample.CSpace (sp21) :=
  propLogic53 _ _ _ fact1561 Shared03.fact220 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1563 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact281 Shared03.fact68 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1564 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic53 _ _ _ fact1563 Shared03.fact230 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1565 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact272 Shared03.fact63 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1566 : CompactSpace (sp21) :=
  propLogic53 _ _ _ fact1565 Shared03.fact225 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1567 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact280 Shared03.fact67 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1568 : LocallyCompactSpace (sp21) :=
  propLogic53 _ _ _ fact1567 Shared03.fact229 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1569 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic29 _ _ _ Shared03.fact55 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1570 : ¬(PrespectralSpace (sp21)) :=
  propLogic28 _ _ _ fact1569 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1571 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact271 Shared03.fact61 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1572 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic53 _ _ _ fact1571 Shared03.fact223 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1573 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ Shared02.fact276 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic28 _ _ _ fact1573 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1575 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic37 _ _ _ Shared03.fact615 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1576 : ¬(Finite (sp21)) :=
  propLogic37 _ _ _ Shared03.fact236 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1577 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact284 Shared03.fact70 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1578 : Countable (sp21) :=
  propLogic53 _ _ _ fact1577 Shared03.fact232 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1579 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact288 Shared03.fact79 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1580 : FirstCountableTopology (sp21) :=
  propLogic53 _ _ _ fact1579 Shared03.fact238 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1581 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact283 Shared03.fact78 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1582 : SecondCountableTopology (sp21) :=
  propLogic53 _ _ _ fact1581 Shared03.fact245 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1583 : ¬(BaireSpace (sp21)) :=
  propLogic37 _ _ _ Shared03.fact587 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1584 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ Shared02.fact282 Shared03.fact74 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1585 : T0Space (sp21) :=
  propLogic53 _ _ _ fact1584 Shared03.fact247 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1586 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact91 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1587 : ¬(T1Space (sp23)) :=
  propLogic34 _ _ _ Shared03.fact93 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1588 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact82 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1589 : ¬(T2Space (sp23)) :=
  propLogic34 _ _ _ Shared03.fact94 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1590 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact73 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1591 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact95 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1592 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact89 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1593 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic34 _ _ _ Shared03.fact58 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1594 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic29 _ _ _ Shared02.fact291 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1595 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact59 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1596 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ Shared03.fact66 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1597 : TopologyByExample.CSpace (sp23) :=
  propLogic32 _ _ _ fact1596 Shared02.fact270 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1598 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact69 Shared02.fact281 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1599 : CompactSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact64 Shared02.fact272 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1600 : LocallyCompactSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact83 Shared02.fact280 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1601 : ¬(PrespectralSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact65 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1602 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact62 Shared02.fact271 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact85 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1604 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic34 _ _ _ Shared03.fact96 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1605 : ¬(Finite (sp23)) :=
  propLogic34 _ _ _ Shared03.fact77 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1606 : Countable (sp23) :=
  propLogic32 _ _ _ Shared03.fact71 Shared02.fact284 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1607 : FirstCountableTopology (sp23) :=
  propLogic32 _ _ _ Shared03.fact80 Shared02.fact288 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1608 : SecondCountableTopology (sp23) :=
  propLogic32 _ _ _ Shared03.fact86 Shared02.fact283 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : BaireSpace (sp23) :=
  propLogic32 _ _ _ Shared03.fact60 Shared02.fact269 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1610 : T0Space (sp23) :=
  propLogic32 _ _ _ Shared03.fact92 Shared02.fact282 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact250 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1612 : ¬(T1Space (sp0)) :=
  propLogic34 _ _ _ Shared02.fact260 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1613 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact226 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1614 : ¬(T2Space (sp0)) :=
  propLogic34 _ _ _ Shared02.fact261 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1615 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact216 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1616 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1617 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact248 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1618 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic34 _ _ _ Shared02.fact159 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1619 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact240 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1620 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1621 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact170 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1622 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic32 _ _ _ Shared02.fact202 fact1486 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1623 : ¬(CompactSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact184 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1624 : LocallyCompactSpace (sp0) :=
  propLogic32 _ _ _ Shared02.fact231 fact1488 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1625 : ¬(PrespectralSpace (sp0)) :=
  propLogic29 _ _ _ fact1489 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1626 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1627 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact236 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1628 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic34 _ _ _ Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1629 : ¬(Finite (sp0)) :=
  propLogic34 _ _ _ Shared02.fact219 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1630 : Countable (sp0) :=
  propLogic32 _ _ _ Shared02.fact211 fact1494 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1631 : ¬(FirstCountableTopology (sp0)) :=
  propLogic34 _ _ _ Shared02.fact223 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1632 : ¬(SecondCountableTopology (sp0)) :=
  propLogic34 _ _ _ Shared02.fact244 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1633 : BaireSpace (sp0) :=
  propLogic32 _ _ _ Shared02.fact166 fact1497 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1634 : T0Space (sp0) :=
  propLogic32 _ _ _ Shared02.fact259 fact1498 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp29)))
private theorem fact1635 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic28 _ _ _ fact1475 («conditional_rule.sum-t-d» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1636 : ¬(T1Space (sp11)) :=
  propLogic37 _ _ _ Shared03.fact160 («conditional_rule.sum-t1» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1637 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic37 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-space» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1638 : ¬(T2Space (sp11)) :=
  propLogic37 _ _ _ Shared03.fact161 («conditional_rule.sum-t2» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1639 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic28 _ _ _ fact1479 («conditional_rule.sum-d-space» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1640 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic28 _ _ _ fact1480 («conditional_rule.sum-well-filtered» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1641 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic28 _ _ _ fact1481 («conditional_rule.sum-sober» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1642 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic28 _ _ _ fact1482 («conditional_rule.sum-alexandrov» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1643 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic28 _ _ _ fact1483 («conditional_rule.sum-scott» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1644 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic28 _ _ _ fact1484 («conditional_rule.sum-b-space» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1645 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic28 _ _ _ fact1485 («conditional_rule.sum-c-space» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1646 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic53 _ _ _ fact1486 Shared03.fact140 («conditional_rule.sum-core-compact» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1647 : ¬(CompactSpace (sp11)) :=
  propLogic37 _ _ _ Shared03.fact136 («conditional_rule.sum-compact» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1648 : LocallyCompactSpace (sp11) :=
  propLogic53 _ _ _ fact1488 Shared03.fact139 («conditional_rule.sum-locally-compact» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1649 : ¬(PrespectralSpace (sp11)) :=
  propLogic28 _ _ _ fact1489 («conditional_rule.sum-compact-open-basis» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1650 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic28 _ _ _ fact1490 («conditional_rule.sum-coherent» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1651 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic37 _ _ _ Shared03.fact149 («conditional_rule.sum-noetherian» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1652 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic37 _ _ _ Shared03.fact147 («conditional_rule.sum-zero-dimensional» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1653 : ¬(Finite (sp11)) :=
  propLogic37 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1654 : Countable (sp11) :=
  propLogic53 _ _ _ fact1494 Shared03.fact141 («conditional_rule.sum-countable» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1655 : FirstCountableTopology (sp11) :=
  propLogic53 _ _ _ fact1495 Shared03.fact144 («conditional_rule.sum-first-countable» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1656 : SecondCountableTopology (sp11) :=
  propLogic53 _ _ _ fact1496 Shared03.fact154 («conditional_rule.sum-second-countable» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1657 : BaireSpace (sp11) :=
  propLogic53 _ _ _ fact1497 Shared03.fact130 («conditional_rule.sum-baire» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1658 : T0Space (sp11) :=
  propLogic53 _ _ _ fact1498 Shared03.fact157 («conditional_rule.sum-t0» (X := (sp29)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1659 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact290 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1660 : ¬(T1Space (sp1)) :=
  propLogic34 _ _ _ Shared00.fact298 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1661 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact267 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1662 : ¬(T2Space (sp1)) :=
  propLogic34 _ _ _ Shared00.fact299 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1663 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact257 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1664 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact302 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1665 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact287 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1666 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic34 _ _ _ Shared00.fact218 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1667 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact279 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1668 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact221 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1669 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact225 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1670 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic32 _ _ _ Shared00.fact247 fact1486 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1671 : CompactSpace (sp1) :=
  propLogic32 _ _ _ Shared00.fact237 fact1487 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1672 : LocallyCompactSpace (sp1) :=
  propLogic32 _ _ _ Shared00.fact271 fact1488 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1673 : ¬(PrespectralSpace (sp1)) :=
  propLogic29 _ _ _ fact1489 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1674 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact230 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1675 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact275 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1676 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic34 _ _ _ Shared00.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1677 : ¬(Finite (sp1)) :=
  propLogic34 _ _ _ Shared00.fact261 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1678 : Countable (sp1) :=
  propLogic32 _ _ _ Shared00.fact253 fact1494 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1679 : ¬(FirstCountableTopology (sp1)) :=
  propLogic34 _ _ _ Shared00.fact264 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1680 : ¬(SecondCountableTopology (sp1)) :=
  propLogic34 _ _ _ Shared00.fact282 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1681 : BaireSpace (sp1) :=
  propLogic32 _ _ _ Shared00.fact222 fact1497 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1682 : T0Space (sp1) :=
  propLogic32 _ _ _ Shared00.fact297 fact1498 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp29)))
private theorem fact1683 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic28 _ _ _ fact1548 («conditional_rule.sum-t-d» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1684 : ¬(T1Space (sp2)) :=
  propLogic37 _ _ _ Shared02.fact806 («conditional_rule.sum-t1» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1685 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1686 : ¬(T2Space (sp2)) :=
  propLogic37 _ _ _ Shared02.fact811 («conditional_rule.sum-t2» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1687 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic28 _ _ _ fact1552 («conditional_rule.sum-d-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1688 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic28 _ _ _ fact1553 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1689 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic28 _ _ _ fact1554 («conditional_rule.sum-sober» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1690 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic28 _ _ _ fact1556 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1691 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic28 _ _ _ fact1558 («conditional_rule.sum-scott» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1692 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic28 _ _ _ fact1560 («conditional_rule.sum-b-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1693 : TopologyByExample.CSpace (sp2) :=
  propLogic53 _ _ _ fact1562 Shared02.fact780 («conditional_rule.sum-c-space» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1694 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic53 _ _ _ fact1564 Shared02.fact195 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1695 : ¬(CompactSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact181 («conditional_rule.sum-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1696 : LocallyCompactSpace (sp2) :=
  propLogic53 _ _ _ fact1568 Shared02.fact227 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1697 : ¬(PrespectralSpace (sp2)) :=
  propLogic28 _ _ _ fact1570 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1698 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact174 («conditional_rule.sum-coherent» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1699 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact233 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1700 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic37 _ _ _ Shared02.fact813 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1701 : ¬(Finite (sp2)) :=
  propLogic37 _ _ _ Shared02.fact786 («conditional_rule.sum-finite» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1702 : Countable (sp2) :=
  propLogic53 _ _ _ fact1578 Shared02.fact206 («conditional_rule.sum-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1703 : FirstCountableTopology (sp2) :=
  propLogic53 _ _ _ fact1580 Shared02.fact788 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1704 : SecondCountableTopology (sp2) :=
  propLogic53 _ _ _ fact1582 Shared02.fact797 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1705 : ¬(BaireSpace (sp2)) :=
  propLogic28 _ _ _ fact1583 («conditional_rule.sum-baire» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1706 : T0Space (sp2) :=
  propLogic53 _ _ _ fact1585 Shared02.fact254 («conditional_rule.sum-t0» (X := (sp21)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1707 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic28 _ _ _ fact1586 («conditional_rule.sum-t-d» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1708 : ¬(T1Space (sp3)) :=
  propLogic37 _ _ _ Shared02.fact806 («conditional_rule.sum-t1» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1709 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic37 _ _ _ Shared02.fact794 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1710 : ¬(T2Space (sp3)) :=
  propLogic37 _ _ _ Shared02.fact811 («conditional_rule.sum-t2» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1711 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ _ fact1590 («conditional_rule.sum-d-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1712 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic28 _ _ _ fact1591 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1713 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic28 _ _ _ fact1592 («conditional_rule.sum-sober» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1714 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic28 _ _ _ fact1593 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1715 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic28 _ _ _ fact1594 («conditional_rule.sum-scott» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1716 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic28 _ _ _ fact1595 («conditional_rule.sum-b-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1717 : TopologyByExample.CSpace (sp3) :=
  propLogic53 _ _ _ fact1597 Shared02.fact780 («conditional_rule.sum-c-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1718 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic53 _ _ _ fact1598 Shared02.fact195 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1719 : ¬(CompactSpace (sp3)) :=
  propLogic37 _ _ _ Shared02.fact181 («conditional_rule.sum-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1720 : LocallyCompactSpace (sp3) :=
  propLogic53 _ _ _ fact1600 Shared02.fact227 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1721 : ¬(PrespectralSpace (sp3)) :=
  propLogic28 _ _ _ fact1601 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1722 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic37 _ _ _ Shared02.fact174 («conditional_rule.sum-coherent» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1723 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic37 _ _ _ Shared02.fact233 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1724 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic37 _ _ _ Shared02.fact813 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1725 : ¬(Finite (sp3)) :=
  propLogic37 _ _ _ Shared02.fact786 («conditional_rule.sum-finite» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1726 : Countable (sp3) :=
  propLogic53 _ _ _ fact1606 Shared02.fact206 («conditional_rule.sum-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1727 : FirstCountableTopology (sp3) :=
  propLogic53 _ _ _ fact1607 Shared02.fact788 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1728 : SecondCountableTopology (sp3) :=
  propLogic53 _ _ _ fact1608 Shared02.fact797 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1729 : BaireSpace (sp3) :=
  propLogic53 _ _ _ fact1609 Shared02.fact778 («conditional_rule.sum-baire» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1730 : T0Space (sp3) :=
  propLogic53 _ _ _ fact1610 Shared02.fact254 («conditional_rule.sum-t0» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1731 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic28 _ _ _ fact1548 («conditional_rule.sum-t-d» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1732 : ¬(T1Space (sp5)) :=
  propLogic37 _ _ _ Shared03.fact160 («conditional_rule.sum-t1» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1733 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1734 : ¬(T2Space (sp5)) :=
  propLogic37 _ _ _ Shared03.fact161 («conditional_rule.sum-t2» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1735 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic28 _ _ _ fact1552 («conditional_rule.sum-d-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1736 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic28 _ _ _ fact1553 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1737 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic28 _ _ _ fact1554 («conditional_rule.sum-sober» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic28 _ _ _ fact1556 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic28 _ _ _ fact1558 («conditional_rule.sum-scott» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1740 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic28 _ _ _ fact1560 («conditional_rule.sum-b-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : TopologyByExample.CSpace (sp5) :=
  propLogic53 _ _ _ fact1562 Shared03.fact132 («conditional_rule.sum-c-space» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1742 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic53 _ _ _ fact1564 Shared03.fact140 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1743 : ¬(CompactSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact136 («conditional_rule.sum-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1744 : LocallyCompactSpace (sp5) :=
  propLogic53 _ _ _ fact1568 Shared03.fact139 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1745 : ¬(PrespectralSpace (sp5)) :=
  propLogic28 _ _ _ fact1570 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1746 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic53 _ _ _ fact1572 Shared03.fact133 («conditional_rule.sum-coherent» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1747 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact149 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1748 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic37 _ _ _ Shared03.fact147 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1749 : ¬(Finite (sp5)) :=
  propLogic37 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1750 : Countable (sp5) :=
  propLogic53 _ _ _ fact1578 Shared03.fact141 («conditional_rule.sum-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1751 : FirstCountableTopology (sp5) :=
  propLogic53 _ _ _ fact1580 Shared03.fact144 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1752 : SecondCountableTopology (sp5) :=
  propLogic53 _ _ _ fact1582 Shared03.fact154 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1753 : ¬(BaireSpace (sp5)) :=
  propLogic28 _ _ _ fact1583 («conditional_rule.sum-baire» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1754 : T0Space (sp5) :=
  propLogic53 _ _ _ fact1585 Shared03.fact157 («conditional_rule.sum-t0» (X := (sp21)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1755 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic28 _ _ _ fact1586 («conditional_rule.sum-t-d» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1756 : ¬(T1Space (sp7)) :=
  propLogic37 _ _ _ Shared03.fact160 («conditional_rule.sum-t1» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1757 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact148 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1758 : ¬(T2Space (sp7)) :=
  propLogic37 _ _ _ Shared03.fact161 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1759 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ _ fact1590 («conditional_rule.sum-d-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1760 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ _ fact1591 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1761 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ _ fact1592 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1762 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic28 _ _ _ fact1593 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1763 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic28 _ _ _ fact1594 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1764 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic28 _ _ _ fact1595 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1765 : TopologyByExample.CSpace (sp7) :=
  propLogic53 _ _ _ fact1597 Shared03.fact132 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1766 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic53 _ _ _ fact1598 Shared03.fact140 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1767 : ¬(CompactSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact136 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1768 : LocallyCompactSpace (sp7) :=
  propLogic53 _ _ _ fact1600 Shared03.fact139 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1769 : ¬(PrespectralSpace (sp7)) :=
  propLogic28 _ _ _ fact1601 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1770 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic53 _ _ _ fact1602 Shared03.fact133 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1771 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact149 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1772 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic37 _ _ _ Shared03.fact147 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1773 : ¬(Finite (sp7)) :=
  propLogic37 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1774 : Countable (sp7) :=
  propLogic53 _ _ _ fact1606 Shared03.fact141 («conditional_rule.sum-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1775 : FirstCountableTopology (sp7) :=
  propLogic53 _ _ _ fact1607 Shared03.fact144 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1776 : SecondCountableTopology (sp7) :=
  propLogic53 _ _ _ fact1608 Shared03.fact154 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1777 : BaireSpace (sp7) :=
  propLogic53 _ _ _ fact1609 Shared03.fact130 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1778 : T0Space (sp7) :=
  propLogic53 _ _ _ fact1610 Shared03.fact157 («conditional_rule.sum-t0» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1779 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic28 _ _ _ fact1548 («conditional_rule.sum-t-d» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1780 : ¬(T1Space (sp6)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-t1» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1781 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic37 _ _ _ Shared03.fact377 («conditional_rule.sum-kc-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1782 : ¬(T2Space (sp6)) :=
  propLogic37 _ _ _ Shared03.fact388 («conditional_rule.sum-t2» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1783 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic28 _ _ _ fact1552 («conditional_rule.sum-d-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1784 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic28 _ _ _ fact1553 («conditional_rule.sum-well-filtered» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1785 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic28 _ _ _ fact1554 («conditional_rule.sum-sober» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1786 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic28 _ _ _ fact1556 («conditional_rule.sum-alexandrov» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1787 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic28 _ _ _ fact1558 («conditional_rule.sum-scott» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1788 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic28 _ _ _ fact1560 («conditional_rule.sum-b-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1789 : TopologyByExample.CSpace (sp6) :=
  propLogic53 _ _ _ fact1562 Shared03.fact365 («conditional_rule.sum-c-space» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1790 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic53 _ _ _ fact1564 Shared03.fact371 («conditional_rule.sum-core-compact» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1791 : CompactSpace (sp6) :=
  propLogic53 _ _ _ fact1566 Shared03.fact367 («conditional_rule.sum-compact» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1792 : LocallyCompactSpace (sp6) :=
  propLogic53 _ _ _ fact1568 Shared03.fact370 («conditional_rule.sum-locally-compact» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1793 : ¬(PrespectralSpace (sp6)) :=
  propLogic28 _ _ _ fact1570 («conditional_rule.sum-compact-open-basis» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1794 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic37 _ _ _ Shared03.fact366 («conditional_rule.sum-coherent» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1795 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic37 _ _ _ Shared03.fact379 («conditional_rule.sum-noetherian» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1796 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-zero-dimensional» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1797 : ¬(Finite (sp6)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-finite» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1798 : Countable (sp6) :=
  propLogic53 _ _ _ fact1578 Shared03.fact372 («conditional_rule.sum-countable» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1799 : FirstCountableTopology (sp6) :=
  propLogic53 _ _ _ fact1580 Shared03.fact375 («conditional_rule.sum-first-countable» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1800 : SecondCountableTopology (sp6) :=
  propLogic53 _ _ _ fact1582 Shared03.fact383 («conditional_rule.sum-second-countable» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1801 : ¬(BaireSpace (sp6)) :=
  propLogic28 _ _ _ fact1583 («conditional_rule.sum-baire» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1802 : T0Space (sp6) :=
  propLogic53 _ _ _ fact1585 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp21)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1803 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic28 _ _ _ fact1586 («conditional_rule.sum-t-d» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1804 : ¬(T1Space (sp8)) :=
  propLogic37 _ _ _ Shared03.fact387 («conditional_rule.sum-t1» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1805 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact377 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1806 : ¬(T2Space (sp8)) :=
  propLogic37 _ _ _ Shared03.fact388 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1807 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic28 _ _ _ fact1590 («conditional_rule.sum-d-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1808 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ _ fact1591 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1809 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ _ fact1592 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1810 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic28 _ _ _ fact1593 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1811 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic28 _ _ _ fact1594 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1812 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic28 _ _ _ fact1595 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1813 : TopologyByExample.CSpace (sp8) :=
  propLogic53 _ _ _ fact1597 Shared03.fact365 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1814 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic53 _ _ _ fact1598 Shared03.fact371 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1815 : CompactSpace (sp8) :=
  propLogic53 _ _ _ fact1599 Shared03.fact367 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1816 : LocallyCompactSpace (sp8) :=
  propLogic53 _ _ _ fact1600 Shared03.fact370 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1817 : ¬(PrespectralSpace (sp8)) :=
  propLogic28 _ _ _ fact1601 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1818 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact366 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1819 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact379 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1820 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic37 _ _ _ Shared03.fact390 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1821 : ¬(Finite (sp8)) :=
  propLogic37 _ _ _ Shared03.fact374 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1822 : Countable (sp8) :=
  propLogic53 _ _ _ fact1606 Shared03.fact372 («conditional_rule.sum-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1823 : FirstCountableTopology (sp8) :=
  propLogic53 _ _ _ fact1607 Shared03.fact375 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1824 : SecondCountableTopology (sp8) :=
  propLogic53 _ _ _ fact1608 Shared03.fact383 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1825 : BaireSpace (sp8) :=
  propLogic53 _ _ _ fact1609 Shared03.fact364 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1826 : T0Space (sp8) :=
  propLogic53 _ _ _ fact1610 Shared03.fact385 («conditional_rule.sum-t0» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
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
theorem witness170 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared00.fact1211, fact72, fact73, fact74, Shared00.fact1202, Shared00.fact1213, Shared00.fact1210, Shared00.fact1189, Shared00.fact1208, Shared00.fact1190, Shared00.fact1191, Shared00.fact1200, Shared00.fact1196, Shared00.fact1205, Shared00.fact1198, Shared00.fact1194, Shared00.fact1207, fact75, Shared00.fact1203, Shared00.fact1201, Shared00.fact1204, Shared00.fact1209, fact76⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises170 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (557075 : Nat).testBit i.val) :=
  Core.mk_realises 557075 (dec_true Shared00.fact1211) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_true Shared00.fact1202) (dec_false Shared00.fact1213) (dec_false Shared00.fact1210) (dec_false Shared00.fact1189) (dec_false Shared00.fact1208) (dec_false Shared00.fact1190) (dec_false Shared00.fact1191) (dec_false Shared00.fact1200) (dec_false Shared00.fact1196) (dec_false Shared00.fact1205) (dec_false Shared00.fact1198) (dec_true Shared00.fact1194) (dec_false Shared00.fact1207) (dec_false fact75) (dec_false Shared00.fact1203) (dec_true Shared00.fact1201) (dec_false Shared00.fact1204) (dec_false Shared00.fact1209) (dec_false fact76)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow170 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557075 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared00.fact1212, realises170⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact86, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact104, fact105, fact106, fact108, fact109, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact86) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_true fact95) (dec_false fact97) (dec_false fact99) (dec_true fact101) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact108) (dec_false fact109) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact113, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact114, fact115, fact117, fact116, fact118, fact120, fact119, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact114) (dec_true fact115) (dec_true fact117) (dec_true fact116) (dec_true fact118) (dec_true fact120) (dec_true fact119) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact139, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact150, fact152, fact154, fact156, fact157, fact159, fact160, fact162, fact163, fact165, fact167, fact169, fact171, fact172, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact157) (dec_false fact159) (dec_false fact160) (dec_false fact162) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_true fact172) (dec_true fact174) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact176, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_true fact198) (dec_false fact199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact200, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact221) (dec_true fact222) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact224, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact225, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_true fact247) (dec_false fact248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact249, realises332⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact687, Shared03.fact690, Shared03.fact680, Shared03.fact691, Shared03.fact676, Shared03.fact692, Shared03.fact685, fact149, fact151, fact153, fact155, Shared03.fact674, fact158, Shared03.fact681, fact161, Shared03.fact670, fact164, fact166, fact168, fact170, Shared03.fact679, fact173, Shared03.fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared03.fact687) (dec_false Shared03.fact690) (dec_false Shared03.fact680) (dec_false Shared03.fact691) (dec_false Shared03.fact676) (dec_false Shared03.fact692) (dec_false Shared03.fact685) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_true Shared03.fact674) (dec_false fact158) (dec_true Shared03.fact681) (dec_false fact161) (dec_false Shared03.fact670) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact170) (dec_true Shared03.fact679) (dec_true fact173) (dec_false Shared03.fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared03.fact688, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true fact271) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact273, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact274, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact274) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_true fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact298, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact299, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_true fact311) (dec_true fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_true fact321) (dec_false fact322)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact323, realises354⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact344) (dec_true fact345) (dec_false fact346)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact347, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact348, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact348) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_true fact370) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact372, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact686, Shared03.fact689, Shared00.fact1047, Shared00.fact1051, Shared03.fact675, Shared03.fact683, Shared03.fact684, Shared02.fact1087, Shared03.fact793, Shared02.fact1090, Shared03.fact671, Shared03.fact673, Shared02.fact1095, Shared03.fact672, Shared02.fact1089, Shared03.fact769, Shared00.fact1048, Shared00.fact1052, Shared00.fact1046, Shared02.fact1086, Shared03.fact678, Shared03.fact677, Shared03.fact667⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact686) (dec_false Shared03.fact689) (dec_false Shared00.fact1047) (dec_false Shared00.fact1051) (dec_false Shared03.fact675) (dec_false Shared03.fact683) (dec_false Shared03.fact684) (dec_false Shared02.fact1087) (dec_true Shared03.fact793) (dec_false Shared02.fact1090) (dec_true Shared03.fact671) (dec_true Shared03.fact673) (dec_false Shared02.fact1095) (dec_true Shared03.fact672) (dec_false Shared02.fact1089) (dec_true Shared03.fact769) (dec_false Shared00.fact1048) (dec_false Shared00.fact1052) (dec_false Shared00.fact1046) (dec_false Shared02.fact1086) (dec_true Shared03.fact678) (dec_true Shared03.fact677) (dec_false Shared03.fact667)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact682, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_true fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact396, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact398, fact397, fact400, fact399, fact401, fact402, fact403, fact409, fact410, fact414, fact413, fact415, fact416, fact412, fact417, fact418, fact419, fact420, fact421, fact423, fact424, fact425, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact398) (dec_true fact397) (dec_true fact400) (dec_true fact399) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_false fact409) (dec_false fact410) (dec_false fact414) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_false fact412) (dec_false fact417) (dec_true fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact423) (dec_true fact424) (dec_true fact425) (dec_false fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact430, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_true fact450) (dec_true fact451) (dec_true fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact454, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact455, fact456, fact457, fact458, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact469, fact471, fact473, fact475, fact477, fact479, fact480, fact481, fact483, fact485, fact487, fact488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact469) (dec_false fact471) (dec_false fact473) (dec_false fact475) (dec_false fact477) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact483) (dec_true fact485) (dec_true fact487) (dec_false fact488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact490, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_true fact511) (dec_true fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact514, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_true fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_true fact535) (dec_true fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact538, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact539, fact540, fact541, fact542, fact459, fact544, fact543, fact545, fact546, fact547, fact548, fact468, fact470, fact472, fact474, fact476, fact478, fact549, fact550, fact482, fact484, fact486, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true fact459) (dec_true fact544) (dec_true fact543) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact468) (dec_false fact470) (dec_false fact472) (dec_false fact474) (dec_false fact476) (dec_false fact478) (dec_false fact549) (dec_false fact550) (dec_true fact482) (dec_true fact484) (dec_true fact486) (dec_false fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact489, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact552, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact552) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_true fact572) (dec_true fact573) (dec_true fact574) (dec_false fact575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact576, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact605, fact606, fact608, fact610, fact612, fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_false fact594) (dec_true fact596) (dec_false fact598) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact608) (dec_true fact610) (dec_true fact612) (dec_false fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact615, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact616, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact616) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_false fact640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact641, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact642, fact644, fact645, fact646, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact642) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact667, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact668, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact668) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_true fact688) (dec_true fact689) (dec_true fact690) (dec_false fact691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact692, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact577, fact643, fact693, fact694, fact647, fact695, fact696, fact585, fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact697, fact698, fact607, fact609, fact611, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact577) (dec_false fact643) (dec_false fact693) (dec_false fact694) (dec_true fact647) (dec_true fact695) (dec_true fact696) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact593) (dec_true fact595) (dec_false fact597) (dec_false fact599) (dec_false fact601) (dec_false fact603) (dec_false fact697) (dec_false fact698) (dec_true fact607) (dec_true fact609) (dec_true fact611) (dec_false fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact614, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact723, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact747, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_false fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact771, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_false fact794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact795, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_false fact818)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact819, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_true fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_true fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_false fact842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact843, realises459⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact844, fact845, fact846, fact847, fact849, fact851, fact853, fact854, fact857, fact859, fact861, fact863, fact865, fact867, fact869, fact871, fact873, fact874, fact875, fact878, fact880, fact883, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact849) (dec_false fact851) (dec_false fact853) (dec_false fact854) (dec_false fact857) (dec_false fact859) (dec_false fact861) (dec_false fact863) (dec_true fact865) (dec_false fact867) (dec_false fact869) (dec_true fact871) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact878) (dec_true fact880) (dec_true fact883) (dec_false fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact887, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact888, fact889, fact890, fact891, fact848, fact850, fact852, fact892, fact856, fact858, fact860, fact862, fact864, fact866, fact868, fact870, fact872, fact893, fact894, fact877, fact879, fact882, fact884⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact848) (dec_false fact850) (dec_false fact852) (dec_false fact892) (dec_false fact856) (dec_false fact858) (dec_false fact860) (dec_false fact862) (dec_true fact864) (dec_false fact866) (dec_false fact868) (dec_true fact870) (dec_false fact872) (dec_false fact893) (dec_false fact894) (dec_true fact877) (dec_true fact879) (dec_true fact882) (dec_false fact884)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact886, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact895, fact896, fact897, fact898, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_false fact918)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact919, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact920, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact920) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_true fact941) (dec_true fact942) (dec_false fact943)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact944, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact945, fact946, fact947, fact948, fact949, fact951, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact951) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968) (dec_false fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact970, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact77, fact921, fact971, fact972, fact899, fact950, fact952, fact85, fact855, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact973, fact974, fact876, fact107, fact881, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact77) (dec_false fact921) (dec_false fact971) (dec_false fact972) (dec_true fact899) (dec_true fact950) (dec_true fact952) (dec_false fact85) (dec_false fact855) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_true fact94) (dec_false fact96) (dec_false fact98) (dec_true fact100) (dec_false fact102) (dec_false fact973) (dec_false fact974) (dec_true fact876) (dec_true fact107) (dec_true fact881) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact112, realises467⟩
-- 10001000000000000001001: closed-extension(sum(rationals, product(poset-two-zeros, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness676 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact975, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises676 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  Core.mk_realises 4718609 (dec_true fact975) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow676 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact999, realises676⟩
-- 10000000000000010001001: closed-extension(sum(rationals, product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness704 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1000, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises704 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  Core.mk_realises 4751361 (dec_true fact1000) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow704 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751361 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1024, realises704⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1048, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1049, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1049) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_true fact1071) (dec_true fact1072)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1073, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1074, fact1076, fact1078, fact1082, fact1075, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1077, fact1093, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1074) (dec_false fact1076) (dec_false fact1078) (dec_false fact1082) (dec_false fact1075) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1077) (dec_false fact1093) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_true fact1100) (dec_true fact1101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1102, realises896⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1126, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1127, fact1129, fact1131, fact1135, fact1128, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1130, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1127) (dec_false fact1129) (dec_false fact1131) (dec_false fact1135) (dec_false fact1128) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1130) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1153, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_true fact1175) (dec_true fact1176)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1177, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1178, fact1180, fact1182, fact1186, fact1179, fact1181, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1178) (dec_false fact1180) (dec_false fact1182) (dec_false fact1186) (dec_false fact1179) (dec_false fact1181) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1206, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228) (dec_true fact1229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1230, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1231, fact1232, fact1234, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1233, fact1250, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1231) (dec_false fact1232) (dec_false fact1234) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1233) (dec_false fact1250) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257) (dec_true fact1258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1259, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1260, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1260) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_true fact1282) (dec_true fact1283) (dec_true fact1284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1285, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1286, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1286) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1310, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1311, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1311) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1335, realises1061⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1336, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1336) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1362, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1363, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1363) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1387, realises1068⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1393, fact1394, fact1395, fact1396, fact1398, fact1400, fact1402, fact1404, fact1406, fact1408, fact1410, fact1412, fact1414, fact1416, fact1418, fact1419, fact1420, fact1421, fact1422, fact1424, fact1426, fact1428, fact1430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1404) (dec_false fact1406) (dec_false fact1408) (dec_false fact1410) (dec_true fact1412) (dec_true fact1414) (dec_true fact1416) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1424) (dec_false fact1426) (dec_false fact1428) (dec_false fact1430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1432, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1435, fact1436, fact1437, fact1438, fact1440, fact1442, fact1444, fact1446, fact1448, fact1450, fact1452, fact1454, fact1456, fact1458, fact1460, fact1461, fact1462, fact1463, fact1464, fact1466, fact1468, fact1470, fact1472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1440) (dec_false fact1442) (dec_false fact1444) (dec_false fact1446) (dec_false fact1448) (dec_false fact1450) (dec_false fact1452) (dec_true fact1454) (dec_true fact1456) (dec_true fact1458) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1466) (dec_true fact1468) (dec_true fact1470) (dec_false fact1472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1474, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496) (dec_true fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1498, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1522, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_false fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1546, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1556, fact1558, fact1560, fact1562, fact1564, fact1566, fact1568, fact1570, fact1572, fact1574, fact1575, fact1576, fact1578, fact1580, fact1582, fact1583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1556) (dec_false fact1558) (dec_false fact1560) (dec_true fact1562) (dec_true fact1564) (dec_true fact1566) (dec_true fact1568) (dec_false fact1570) (dec_true fact1572) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1578) (dec_true fact1580) (dec_true fact1582) (dec_false fact1583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1585, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_false fact1601) (dec_true fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1610, realises1134⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_true fact1622) (dec_false fact1623) (dec_true fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_true fact1630) (dec_false fact1631) (dec_false fact1632) (dec_true fact1633)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1634, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1658, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_true fact1681)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1682, realises1146⟩
-- 00000000001101000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1148 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1148 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  Core.mk_realises 3681280 (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1694) (dec_false fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_false fact1705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1706, realises1148⟩
-- 00000000001101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1149 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1149 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  Core.mk_realises 7875584 (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_false fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1730, realises1149⟩
-- 00000000001101010001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1150 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1150 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  Core.mk_realises 3714048 (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_false fact1738) (dec_false fact1739) (dec_false fact1740) (dec_true fact1741) (dec_true fact1742) (dec_false fact1743) (dec_true fact1744) (dec_false fact1745) (dec_true fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_false fact1753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1754, realises1150⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, fact1773, fact1774, fact1775, fact1776, fact1777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_false fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_true fact1765) (dec_true fact1766) (dec_false fact1767) (dec_true fact1768) (dec_false fact1769) (dec_true fact1770) (dec_false fact1771) (dec_false fact1772) (dec_false fact1773) (dec_true fact1774) (dec_true fact1775) (dec_true fact1776) (dec_true fact1777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1778, realises1151⟩
-- 00000000001111000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1152 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1787, fact1788, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1152 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  Core.mk_realises 3685376 (dec_false fact1779) (dec_false fact1780) (dec_false fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_false fact1787) (dec_false fact1788) (dec_true fact1789) (dec_true fact1790) (dec_true fact1791) (dec_true fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_true fact1798) (dec_true fact1799) (dec_true fact1800) (dec_false fact1801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1802, realises1152⟩
-- 00000000001111000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1153 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811, fact1812, fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1153 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  Core.mk_realises 7879680 (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_false fact1808) (dec_false fact1809) (dec_false fact1810) (dec_false fact1811) (dec_false fact1812) (dec_true fact1813) (dec_true fact1814) (dec_true fact1815) (dec_true fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_true fact1822) (dec_true fact1823) (dec_true fact1824) (dec_true fact1825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1826, realises1153⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
