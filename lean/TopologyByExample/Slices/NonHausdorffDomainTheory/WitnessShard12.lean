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
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ScaleDcpo
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.Telophase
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
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp6 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp7 := (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp8 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp9 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp12 := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp23 := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp25 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp26 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp32 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp33 := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp38 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp39 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp42 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp45 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp47 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp48 := (TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp49 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp50 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp52 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp53 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp54 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp56 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp58 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp60 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp61 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp62 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp64 := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)
private noncomputable abbrev sp65 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp67 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp68 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp69 := (CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))
private noncomputable abbrev sp70 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp71 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp72 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp73 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp74 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp75 := (TopologyByExample.Telophase) × (ℚ)
private noncomputable abbrev sp76 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp77 := (ℚ) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp78 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : TopologyByExample.TDSpace (sp76) :=
  propLogic14 _ _ Shared01.fact1344 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (sp47) :=
  propLogic83 _ _ _ Shared02.fact954 fact0 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact2 : ¬(T1Space (sp47)) :=
  propLogic28 _ _ _ Shared03.fact888 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact878 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact4 : ¬(T2Space (sp47)) :=
  propLogic28 _ _ _ Shared03.fact890 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact5 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact869 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact6 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact877 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact884 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact8 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic12 _ _ Shared01.fact1357 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic32 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact871 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic12 _ _ Shared01.fact1359 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic32 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact13 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic12 _ _ Shared01.fact1358 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic32 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace (sp76)) :=
  propLogic12 _ _ Shared02.fact719 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact17 : CompactSpace (sp76) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact18 : CompactSpace (sp47) :=
  propLogic83 _ _ _ Shared03.fact858 fact17 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact19 : ¬(LocallyCompactSpace (sp76)) :=
  propLogic12 _ _ Shared02.fact714 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact20 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic32 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact21 : ¬(PrespectralSpace (sp76)) :=
  propLogic12 _ _ Shared01.fact1362 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact22 : ¬(PrespectralSpace (sp47)) :=
  propLogic32 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact23 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic14 _ _ Shared01.fact1360 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic83 _ _ _ Shared01.fact472 fact23 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic12 _ _ Shared02.fact727 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact26 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic32 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic28 _ _ _ Shared03.fact895 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact28 : ¬(Finite (sp47)) :=
  propLogic28 _ _ _ Shared03.fact872 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact29 : ¬(Countable (sp47)) :=
  propLogic28 _ _ _ Shared03.fact867 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact30 : FirstCountableTopology (sp76) :=
  propLogic14 _ _ Shared03.fact266 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact31 : FirstCountableTopology (sp47) :=
  propLogic83 _ _ _ Shared03.fact874 fact30 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact32 : ¬(SecondCountableTopology (sp47)) :=
  propLogic28 _ _ _ Shared03.fact882 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact33 : ¬(BaireSpace (sp76)) :=
  propLogic12 _ _ Shared02.fact710 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact34 : ¬(BaireSpace (sp47)) :=
  propLogic32 _ _ _ fact33 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact35 : T0Space (sp76) :=
  propLogic14 _ _ Shared02.fact731 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact36 : T0Space (sp47) :=
  propLogic83 _ _ _ Shared03.fact876 fact35 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp76)))
private theorem fact37 : TopologyByExample.TDSpace (sp78) :=
  propLogic80 _ _ _ Shared01.fact1344 Shared03.fact1169 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact38 : T1Space (sp78) :=
  propLogic80 _ _ _ Shared02.fact705 Shared03.fact1148 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact39 : T2Space (sp78) :=
  propLogic80 _ _ _ Shared03.fact285 Shared03.fact1128 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact40 : TopologyByExample.KCSpace (sp78) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp78)))
private theorem fact41 : TopologyByExample.DSpace (sp78) :=
  propLogic80 _ _ _ Shared01.fact1338 Shared03.fact1149 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact42 : TopologyByExample.WellFilteredSpace (sp78) :=
  propLogic80 _ _ _ Shared01.fact1352 Shared03.fact1130 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact43 : TopologyByExample.SoberSpace (sp78) :=
  propLogic80 _ _ _ Shared02.fact718 Shared03.fact1165 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition44 : Nonempty ℚ := by
  have h90 : Nonempty ℚ := inferInstance
  exact h90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition45 : Nonempty (WithDiscreteTopology ℝ) := by
  have h93 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h93
  have h94 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h93
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h94
  have h92 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h93
    let h_infinite := h94
    exact (inferInstance))
  exact h92
private theorem fact46 : ¬(AlexandrovDiscrete (sp78)) :=
  have _h91 : Nonempty ℚ := condition44
  have _h95 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic103 _ _ _ Shared01.fact1357 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact47 : ¬(TopologyByExample.ScottTopologySpace (sp78)) :=
  have _h98 : Nonempty ℚ := condition44
  have _h99 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic151 _ _ _ _ _ Shared01.fact1369 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp78)) :=
  have _h102 : Nonempty ℚ := condition44
  have _h103 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic103 _ _ _ Shared01.fact1359 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact49 : ¬(TopologyByExample.CSpace (sp78)) :=
  have _h106 : Nonempty ℚ := condition44
  have _h107 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic103 _ _ _ Shared01.fact1358 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.CoreCompactSpace (sp78)) :=
  have _h110 : Nonempty ℚ := condition44
  have _h111 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic103 _ _ _ Shared02.fact719 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact51 : ¬(CompactSpace (sp78)) :=
  have _h114 : Nonempty ℚ := condition44
  have _h115 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic152 _ _ _ Shared03.fact1138 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact52 : ¬(LocallyCompactSpace (sp78)) :=
  have _h118 : Nonempty ℚ := condition44
  have _h119 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic153 _ _ _ Shared02.fact714 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact53 : ¬(PrespectralSpace (sp78)) :=
  have _h122 : Nonempty ℚ := condition44
  have _h123 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic103 _ _ _ Shared01.fact1362 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact54 : TopologyByExample.CoherentSpace (sp78) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp78)))
private theorem fact55 : ¬(TopologicalSpace.NoetherianSpace (sp78)) :=
  have _h128 : Nonempty ℚ := condition44
  have _h129 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic152 _ _ _ Shared03.fact1158 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact56 : ZeroDimensionalSpace (sp78) :=
  propLogic80 _ _ _ Shared01.fact1370 Shared03.fact1117 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact57 : ¬(Finite (sp78)) :=
  have _h134 : Nonempty ℚ := condition44
  have _h135 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic152 _ _ _ Shared03.fact1137 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact58 : ¬(Countable (sp78)) :=
  have _h138 : Nonempty ℚ := condition44
  have _h139 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic152 _ _ _ Shared03.fact1145 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact59 : FirstCountableTopology (sp78) :=
  propLogic80 _ _ _ Shared03.fact266 Shared03.fact1153 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact60 : ¬(SecondCountableTopology (sp78)) :=
  have _h144 : Nonempty ℚ := condition44
  propLogic18 _ _ Shared03.fact1162 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact61 : ¬(BaireSpace (sp78)) :=
  have _h147 : Nonempty ℚ := condition44
  have _h148 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic154 _ _ _ _ _ _ _ Shared02.fact710 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact62 : T0Space (sp78) :=
  propLogic80 _ _ _ Shared02.fact731 Shared03.fact1168 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact63 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1251 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact64 : ¬(T1Space (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1254 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact65 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1247 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact66 : ¬(T2Space (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1255 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact67 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1245 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact68 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1256 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact69 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1249 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nonempty TopologyByExample.RealScottSpace := by
  have h168 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h170 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h170
private theorem fact72 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h169 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared02.fact908 («conditional_rule.product-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact73 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic29 _ _ _ fact72 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact74 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h176 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h177 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic24 _ _ _ _ _ Shared02.fact945 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact75 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic29 _ _ _ fact74 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact76 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h182 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared02.fact912 («conditional_rule.product-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact77 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic29 _ _ _ fact76 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact78 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h188 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h189 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared02.fact911 («conditional_rule.product-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact79 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic29 _ _ _ fact78 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact80 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact81 : ¬(CompactSpace (sp52)) :=
  have _h196 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h197 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic22 _ _ _ Shared00.fact1183 («conditional_rule.product-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact82 : ¬(CompactSpace (sp49)) :=
  propLogic29 _ _ _ fact81 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact83 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact84 : ¬(PrespectralSpace (sp52)) :=
  have _h204 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic22 _ _ _ Shared00.fact1178 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact85 : ¬(PrespectralSpace (sp49)) :=
  propLogic29 _ _ _ fact84 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact86 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1240 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact87 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h212 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared03.fact1110 («conditional_rule.product-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic29 _ _ _ fact87 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h218 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared02.fact906 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact90 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic29 _ _ _ fact89 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact91 : ¬(Finite (sp52)) :=
  have _h224 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h225 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared02.fact934 («conditional_rule.product-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact92 : ¬(Finite (sp49)) :=
  propLogic29 _ _ _ fact91 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact93 : ¬(Countable (sp52)) :=
  have _h230 : Nonempty TopologyByExample.RealScottSpace := condition70
  have _h231 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  propLogic17 _ _ _ Shared02.fact930 («conditional_rule.product-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact94 : ¬(Countable (sp49)) :=
  propLogic29 _ _ _ fact93 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact95 : FirstCountableTopology (sp49) :=
  propLogic31 _ _ _ Shared03.fact266 Shared01.fact1246 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact96 : SecondCountableTopology (sp52) :=
  propLogic21 _ _ _ Shared02.fact832 Shared02.fact937 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact97 : SecondCountableTopology (sp49) :=
  propLogic31 _ _ _ Shared03.fact267 fact96 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact98 : ¬(BaireSpace (sp49)) :=
  propLogic29 _ _ _ Shared01.fact1239 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact99 : T0Space (sp49) :=
  propLogic31 _ _ _ Shared02.fact731 Shared01.fact1252 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact100 : TopologyByExample.TDSpace (sp58) :=
  propLogic31 _ _ _ Shared01.fact1344 Shared02.fact1259 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact101 : ¬(T1Space (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1261 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact102 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1251 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact103 : ¬(T2Space (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1262 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact104 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1248 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact105 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1263 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact106 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1258 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1231 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact108 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1256 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1232 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1236 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(CompactSpace (sp58)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(PrespectralSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1241 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1238 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1254 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1264 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(Finite (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1249 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(Countable (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1247 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : FirstCountableTopology (sp58) :=
  propLogic31 _ _ _ Shared03.fact266 Shared02.fact1250 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : SecondCountableTopology (sp58) :=
  propLogic31 _ _ _ Shared03.fact267 Shared02.fact1257 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(BaireSpace (sp58)) :=
  propLogic29 _ _ _ Shared02.fact1233 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : T0Space (sp58) :=
  propLogic31 _ _ _ Shared02.fact731 Shared02.fact1260 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact125 : ¬(T1Space (sp42)) :=
  propLogic17 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact126 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact127 : ¬(T2Space (sp42)) :=
  propLogic17 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact128 : TopologyByExample.DSpace (sp75) :=
  propLogic30 _ _ _ Shared03.fact777 Shared01.fact1338 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact129 : TopologyByExample.DSpace (sp42) :=
  propLogic87 _ _ _ fact128 Shared03.fact333 («conditional_rule.sum-d-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact130 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact131 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact132 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic17 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact133 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact956 («conditional_rule.sum-scott» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact134 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact135 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty TopologyByExample.Telophase := by
  have h318 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h318
private theorem fact137 : ¬(TopologyByExample.CoreCompactSpace (sp75)) :=
  have _h319 : Nonempty TopologyByExample.Telophase := condition136
  have _h320 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared02.fact719 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact138 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact137 («conditional_rule.sum-core-compact» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact139 : ¬(CompactSpace (sp75)) :=
  have _h325 : Nonempty TopologyByExample.Telophase := condition136
  have _h326 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared02.fact726 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact140 : ¬(CompactSpace (sp42)) :=
  propLogic22 _ _ _ fact139 («conditional_rule.sum-compact» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact141 : ¬(LocallyCompactSpace (sp75)) :=
  have _h331 : Nonempty TopologyByExample.Telophase := condition136
  have _h332 : Nonempty ℚ := condition44
  propLogic105 _ _ _ Shared02.fact714 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact142 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic22 _ _ _ fact141 («conditional_rule.sum-locally-compact» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact143 : ¬(PrespectralSpace (sp75)) :=
  have _h337 : Nonempty TopologyByExample.Telophase := condition136
  have _h338 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1362 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact144 : ¬(PrespectralSpace (sp42)) :=
  propLogic22 _ _ _ fact143 («conditional_rule.sum-compact-open-basis» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact145 : ¬(TopologyByExample.CoherentSpace (sp75)) :=
  have _h343 : Nonempty TopologyByExample.Telophase := condition136
  have _h344 : Nonempty ℚ := condition44
  propLogic88 _ _ _ _ _ Shared03.fact1242 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact146 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic22 _ _ _ fact145 («conditional_rule.sum-coherent» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition136
  have _h350 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared02.fact727 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact148 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic22 _ _ _ fact147 («conditional_rule.sum-noetherian» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact961 («conditional_rule.sum-zero-dimensional» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact150 : ¬(Finite (sp42)) :=
  propLogic17 _ _ _ Shared03.fact951 («conditional_rule.sum-finite» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact151 : ¬(Countable (sp75)) :=
  have _h359 : Nonempty TopologyByExample.Telophase := condition136
  have _h360 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact772 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact152 : ¬(Countable (sp42)) :=
  propLogic22 _ _ _ fact151 («conditional_rule.sum-countable» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact153 : FirstCountableTopology (sp75) :=
  propLogic30 _ _ _ Shared03.fact1720 Shared03.fact266 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact154 : FirstCountableTopology (sp42) :=
  propLogic87 _ _ _ fact153 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact155 : SecondCountableTopology (sp75) :=
  propLogic30 _ _ _ Shared03.fact1719 Shared03.fact267 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact156 : SecondCountableTopology (sp42) :=
  propLogic87 _ _ _ fact155 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact157 : ¬(BaireSpace (sp42)) :=
  propLogic17 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact158 : T0Space (sp75) :=
  propLogic30 _ _ _ Shared03.fact785 Shared02.fact731 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact159 : T0Space (sp42) :=
  propLogic87 _ _ _ fact158 Shared03.fact364 («conditional_rule.sum-t0» (X := (sp75)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact160 : TopologyByExample.TDSpace (sp38) :=
  propLogic87 _ _ _ Shared01.fact1344 Shared00.fact727 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact161 : ¬(T1Space (sp38)) :=
  propLogic17 _ _ _ Shared00.fact732 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact162 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact711 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact163 : ¬(T2Space (sp38)) :=
  propLogic17 _ _ _ Shared00.fact733 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact164 : TopologyByExample.DSpace (sp38) :=
  propLogic87 _ _ _ Shared01.fact1338 Shared00.fact700 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact735 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact166 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact723 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact167 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic17 _ _ _ Shared00.fact677 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact168 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact717 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact169 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact681 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact170 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact690 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact171 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact172 : ¬(CompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact173 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic22 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact174 : ¬(PrespectralSpace (sp38)) :=
  propLogic22 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact175 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact693 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact714 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact736 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact178 : ¬(Finite (sp38)) :=
  propLogic17 _ _ _ Shared00.fact703 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact179 : ¬(Countable (sp38)) :=
  propLogic17 _ _ _ Shared00.fact696 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact180 : FirstCountableTopology (sp38) :=
  propLogic87 _ _ _ Shared03.fact266 Shared00.fact709 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact181 : SecondCountableTopology (sp38) :=
  propLogic87 _ _ _ Shared03.fact267 Shared00.fact719 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact182 : ¬(BaireSpace (sp38)) :=
  propLogic17 _ _ _ Shared00.fact688 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact183 : T0Space (sp38) :=
  propLogic87 _ _ _ Shared02.fact731 Shared00.fact731 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact184 : TopologyByExample.TDSpace (sp60) :=
  propLogic31 _ _ _ Shared01.fact1344 Shared02.fact981 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : T1Space (sp60) :=
  propLogic31 _ _ _ Shared02.fact705 Shared02.fact983 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact975 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : ¬(T2Space (sp60)) :=
  propLogic29 _ _ _ Shared02.fact984 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : TopologyByExample.DSpace (sp60) :=
  propLogic31 _ _ _ Shared01.fact1338 Shared02.fact972 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact189 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact985 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact190 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact980 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic29 _ _ _ Shared02.fact963 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact978 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact964 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact966 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : ¬(CompactSpace (sp60)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : ¬(PrespectralSpace (sp60)) :=
  propLogic27 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact967 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact977 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact986 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(Finite (sp60)) :=
  propLogic29 _ _ _ Shared02.fact973 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(Countable (sp60)) :=
  propLogic29 _ _ _ Shared02.fact971 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : FirstCountableTopology (sp60) :=
  propLogic31 _ _ _ Shared03.fact266 Shared02.fact974 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : SecondCountableTopology (sp60) :=
  propLogic31 _ _ _ Shared03.fact267 Shared02.fact979 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(BaireSpace (sp60)) :=
  propLogic29 _ _ _ Shared02.fact965 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : T0Space (sp60) :=
  propLogic31 _ _ _ Shared02.fact731 Shared02.fact982 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1278 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact209 : ¬(T1Space (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1281 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact210 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1271 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact211 : ¬(T2Space (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1283 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact212 : TopologyByExample.DSpace (sp54) :=
  propLogic31 _ _ _ Shared01.fact1338 Shared01.fact1267 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic31 _ _ _ Shared01.fact1352 Shared01.fact1285 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : TopologyByExample.SoberSpace (sp54) :=
  propLogic31 _ _ _ Shared02.fact718 Shared01.fact1277 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1257 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1274 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1258 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1261 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : ¬(CompactSpace (sp54)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact221 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : ¬(PrespectralSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1264 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact223 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1262 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1273 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1288 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(Finite (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1268 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(Countable (sp54)) :=
  propLogic29 _ _ _ Shared01.fact1266 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : FirstCountableTopology (sp54) :=
  propLogic31 _ _ _ Shared03.fact266 Shared01.fact1269 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : SecondCountableTopology (sp54) :=
  propLogic31 _ _ _ Shared03.fact267 Shared01.fact1275 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : ¬(BaireSpace (sp54)) :=
  propLogic27 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : T0Space (sp54) :=
  propLogic31 _ _ _ Shared02.fact731 Shared01.fact1279 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : TopologyByExample.TDSpace (sp75) :=
  propLogic30 _ _ _ Shared03.fact781 Shared01.fact1344 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact233 : T1Space (sp75) :=
  propLogic30 _ _ _ Shared03.fact776 Shared02.fact705 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp75)) :=
  have _h526 : Nonempty TopologyByExample.Telophase := condition136
  have _h527 : Nonempty ℚ := condition44
  propLogic65 _ _ _ Shared03.fact1721 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact235 : ¬(T2Space (sp75)) :=
  have _h530 : Nonempty TopologyByExample.Telophase := condition136
  have _h531 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact1724 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact236 : TopologyByExample.WellFilteredSpace (sp75) :=
  propLogic30 _ _ _ Shared03.fact1725 Shared01.fact1352 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact237 : TopologyByExample.SoberSpace (sp75) :=
  propLogic30 _ _ _ Shared03.fact1723 Shared02.fact718 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp75)) :=
  have _h538 : Nonempty TopologyByExample.Telophase := condition136
  have _h539 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1357 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact239 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  have _h542 : Nonempty TopologyByExample.Telophase := condition136
  have _h543 : Nonempty ℚ := condition44
  propLogic60 _ _ _ _ _ Shared01.fact1369 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp75)) :=
  have _h546 : Nonempty TopologyByExample.Telophase := condition136
  have _h547 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1359 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp75)) :=
  have _h550 : Nonempty TopologyByExample.Telophase := condition136
  have _h551 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1358 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp75)) :=
  have _h554 : Nonempty TopologyByExample.Telophase := condition136
  have _h555 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact1726 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact243 : ¬(Finite (sp75)) :=
  have _h558 : Nonempty TopologyByExample.Telophase := condition136
  have _h559 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared02.fact724 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact244 : ¬(BaireSpace (sp75)) :=
  have _h562 : Nonempty TopologyByExample.Telophase := condition136
  have _h563 : Nonempty ℚ := condition44
  propLogic69 _ _ _ _ _ _ _ Shared02.fact710 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact245 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic19 _ _ fact63 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition246 : Nonempty (sp49) := by
  have h569 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h569
  have h568 : Nonempty (sp49) := inferInstance
  exact h568
private theorem fact247 : ¬(T1Space (sp24)) :=
  have _h570 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h573 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact249 : ¬(T2Space (sp24)) :=
  have _h576 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact250 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic19 _ _ fact67 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic19 _ _ fact68 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic19 _ _ fact69 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact253 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic19 _ _ fact73 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact254 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic19 _ _ fact75 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic19 _ _ fact77 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact256 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic19 _ _ fact79 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact257 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic19 _ _ fact80 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact258 : CompactSpace (sp24) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact259 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic19 _ _ fact83 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact260 : ¬(PrespectralSpace (sp24)) :=
  propLogic19 _ _ fact85 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic19 _ _ fact86 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic19 _ _ fact88 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h605 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact264 : ¬(Finite (sp24)) :=
  propLogic19 _ _ fact92 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact265 : ¬(Countable (sp24)) :=
  propLogic19 _ _ fact94 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact266 : FirstCountableTopology (sp24) :=
  propLogic6 _ _ fact95 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact267 : SecondCountableTopology (sp24) :=
  propLogic6 _ _ fact97 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact268 : ¬(BaireSpace (sp24)) :=
  propLogic19 _ _ fact98 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact269 : T0Space (sp24) :=
  propLogic6 _ _ fact99 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact270 : TopologyByExample.TDSpace (sp37) :=
  propLogic6 _ _ fact100 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nonempty (sp58) := by
  have h623 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h623
  have h622 : Nonempty (sp58) := inferInstance
  exact h622
private theorem fact272 : ¬(T1Space (sp37)) :=
  have _h624 : Nonempty (sp58) := condition271
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact273 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h627 : Nonempty (sp58) := condition271
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact274 : ¬(T2Space (sp37)) :=
  have _h630 : Nonempty (sp58) := condition271
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact275 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic19 _ _ fact104 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact276 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic19 _ _ fact105 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact277 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic19 _ _ fact106 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact278 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic19 _ _ fact107 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact279 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic19 _ _ fact108 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact280 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic19 _ _ fact109 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact281 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic19 _ _ fact110 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact282 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic19 _ _ fact111 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact283 : CompactSpace (sp37) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact284 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic19 _ _ fact113 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact285 : ¬(PrespectralSpace (sp37)) :=
  propLogic19 _ _ fact114 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact286 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic19 _ _ fact115 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic19 _ _ fact116 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h659 : Nonempty (sp58) := condition271
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact289 : ¬(Finite (sp37)) :=
  propLogic19 _ _ fact118 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact290 : ¬(Countable (sp37)) :=
  propLogic19 _ _ fact119 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact291 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ fact120 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact292 : SecondCountableTopology (sp37) :=
  propLogic6 _ _ fact121 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact293 : ¬(BaireSpace (sp37)) :=
  propLogic19 _ _ fact122 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact294 : T0Space (sp37) :=
  propLogic6 _ _ fact123 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact295 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic19 _ _ fact124 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nonempty (sp75) := by
  have h678 : Nonempty TopologyByExample.Telophase := condition136
  let : Nonempty TopologyByExample.Telophase := h678
  have h679 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h679
  have h677 : Nonempty (sp75) := inferInstance
  exact h677
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition297 : Nonempty (sp42) := by
  have h680 : Nonempty (sp75) := condition296
  let : Nonempty (sp75) := h680
  have h676 : Nonempty (sp42) := inferInstance
  exact h676
private theorem fact298 : ¬(T1Space (sp19)) :=
  have _h681 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact299 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h684 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact300 : ¬(T2Space (sp19)) :=
  have _h687 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact301 : TopologyByExample.DSpace (sp19) :=
  propLogic6 _ _ fact129 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact302 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic19 _ _ fact130 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact303 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic19 _ _ fact131 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact304 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic19 _ _ fact132 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact305 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic19 _ _ fact133 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact306 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic19 _ _ fact134 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact307 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic19 _ _ fact135 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact308 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic19 _ _ fact138 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact309 : CompactSpace (sp19) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact310 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic19 _ _ fact142 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact311 : ¬(PrespectralSpace (sp19)) :=
  propLogic19 _ _ fact144 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact312 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic19 _ _ fact146 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact313 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic19 _ _ fact148 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact314 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h716 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact315 : ¬(Finite (sp19)) :=
  propLogic19 _ _ fact150 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact316 : ¬(Countable (sp19)) :=
  propLogic19 _ _ fact152 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact317 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact154 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact318 : SecondCountableTopology (sp19) :=
  propLogic6 _ _ fact156 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact319 : ¬(BaireSpace (sp19)) :=
  propLogic19 _ _ fact157 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact320 : T0Space (sp19) :=
  propLogic6 _ _ fact159 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact321 : TopologyByExample.TDSpace (sp63) :=
  propLogic6 _ _ fact232 («conditional_rule.open-extension-t-d» (X := (sp75)))
private theorem fact322 : TopologyByExample.TDSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact1639 fact321 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact323 : ¬(T1Space (sp63)) :=
  have _h736 : Nonempty (sp75) := condition296
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp75)))
private theorem fact324 : ¬(T1Space (sp45)) :=
  propLogic32 _ _ _ fact323 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact326 : ¬(T2Space (sp45)) :=
  propLogic28 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact327 : TopologyByExample.DSpace (sp63) :=
  propLogic6 _ _ fact128 («conditional_rule.open-extension-d-space» (X := (sp75)))
private theorem fact328 : TopologyByExample.DSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact331 fact327 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact335 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic19 _ _ fact137 («conditional_rule.open-extension-core-compact» (X := (sp75)))
private theorem fact336 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic32 _ _ _ fact335 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact337 : CompactSpace (sp63) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp75)))
private theorem fact338 : CompactSpace (sp45) :=
  propLogic83 _ _ _ Shared03.fact54 fact337 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact339 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic19 _ _ fact141 («conditional_rule.open-extension-locally-compact» (X := (sp75)))
private theorem fact340 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic32 _ _ _ fact339 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact341 : ¬(PrespectralSpace (sp63)) :=
  propLogic19 _ _ fact143 («conditional_rule.open-extension-compact-open-basis» (X := (sp75)))
private theorem fact342 : ¬(PrespectralSpace (sp45)) :=
  propLogic32 _ _ _ fact341 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact343 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  propLogic19 _ _ fact145 («conditional_rule.open-extension-coherent» (X := (sp75)))
private theorem fact344 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic32 _ _ _ fact343 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact345 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic19 _ _ fact147 («conditional_rule.open-extension-noetherian» (X := (sp75)))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic32 _ _ _ fact345 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact348 : ¬(Finite (sp45)) :=
  propLogic28 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact349 : ¬(Countable (sp63)) :=
  propLogic19 _ _ fact151 («conditional_rule.open-extension-countable» (X := (sp75)))
private theorem fact350 : ¬(Countable (sp45)) :=
  propLogic32 _ _ _ fact349 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact351 : FirstCountableTopology (sp63) :=
  propLogic6 _ _ fact153 («conditional_rule.open-extension-first-countable» (X := (sp75)))
private theorem fact352 : FirstCountableTopology (sp45) :=
  propLogic83 _ _ _ Shared03.fact51 fact351 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact353 : SecondCountableTopology (sp63) :=
  propLogic6 _ _ fact155 («conditional_rule.open-extension-second-countable» (X := (sp75)))
private theorem fact354 : SecondCountableTopology (sp45) :=
  propLogic83 _ _ _ Shared03.fact50 fact353 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact355 : ¬(BaireSpace (sp45)) :=
  propLogic28 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact356 : T0Space (sp63) :=
  propLogic6 _ _ fact158 («conditional_rule.open-extension-t0» (X := (sp75)))
private theorem fact357 : T0Space (sp45) :=
  propLogic83 _ _ _ Shared03.fact72 fact356 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact358 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic19 _ _ fact208 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition359 : Nonempty (sp54) := by
  have h809 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h809
  have h808 : Nonempty (sp54) := inferInstance
  exact h808
private theorem fact360 : ¬(T1Space (sp35)) :=
  have _h810 : Nonempty (sp54) := condition359
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact361 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h813 : Nonempty (sp54) := condition359
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact362 : ¬(T2Space (sp35)) :=
  have _h816 : Nonempty (sp54) := condition359
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact363 : TopologyByExample.DSpace (sp35) :=
  propLogic6 _ _ fact212 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact364 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic6 _ _ fact213 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact365 : TopologyByExample.SoberSpace (sp35) :=
  propLogic6 _ _ fact214 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact366 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic19 _ _ fact215 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact367 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic19 _ _ fact216 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact368 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ fact217 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact369 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ fact218 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact370 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic19 _ _ fact219 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact371 : CompactSpace (sp35) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact372 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic19 _ _ fact221 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact373 : ¬(PrespectralSpace (sp35)) :=
  propLogic19 _ _ fact222 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact374 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic19 _ _ fact223 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact375 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ fact224 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact376 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h845 : Nonempty (sp54) := condition359
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact377 : ¬(Finite (sp35)) :=
  propLogic19 _ _ fact226 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact378 : ¬(Countable (sp35)) :=
  propLogic19 _ _ fact227 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact379 : FirstCountableTopology (sp35) :=
  propLogic6 _ _ fact228 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact380 : SecondCountableTopology (sp35) :=
  propLogic6 _ _ fact229 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact381 : ¬(BaireSpace (sp35)) :=
  propLogic19 _ _ fact230 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact382 : T0Space (sp35) :=
  propLogic6 _ _ fact231 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact383 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h860 : Nonempty (sp75) := condition296
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp75)))
private theorem fact384 : ¬(T2Space (sp63)) :=
  have _h863 : Nonempty (sp75) := condition296
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp75)))
private theorem fact385 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic6 _ _ fact236 («conditional_rule.open-extension-well-filtered» (X := (sp75)))
private theorem fact386 : TopologyByExample.SoberSpace (sp63) :=
  propLogic6 _ _ fact237 («conditional_rule.open-extension-sober» (X := (sp75)))
private theorem fact387 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic19 _ _ fact238 («conditional_rule.open-extension-alexandrov» (X := (sp75)))
private theorem fact388 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic19 _ _ fact239 («conditional_rule.open-extension-scott» (X := (sp75)))
private theorem fact389 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic19 _ _ fact240 («conditional_rule.open-extension-b-space» (X := (sp75)))
private theorem fact390 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic19 _ _ fact241 («conditional_rule.open-extension-c-space» (X := (sp75)))
private theorem fact391 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h878 : Nonempty (sp75) := condition296
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact392 : ¬(Finite (sp63)) :=
  propLogic19 _ _ fact243 («conditional_rule.open-extension-finite» (X := (sp75)))
private theorem fact393 : ¬(BaireSpace (sp63)) :=
  propLogic19 _ _ fact244 («conditional_rule.open-extension-baire» (X := (sp75)))
private theorem fact394 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic22 _ _ _ Shared01.fact1250 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact395 : ¬(T1Space (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact397 : ¬(T2Space (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact398 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic22 _ _ _ Shared02.fact829 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic22 _ _ _ Shared02.fact856 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic22 _ _ _ Shared02.fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic22 _ _ _ Shared00.fact1177 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact402 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic87 _ _ _ Shared02.fact841 Shared03.fact1651 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact1179 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact404 : TopologyByExample.CSpace (sp62) :=
  propLogic87 _ _ _ Shared01.fact1241 Shared03.fact1133 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic87 _ _ _ Shared01.fact1243 Shared03.fact403 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact406 : ¬(CompactSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact1183 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact407 : LocallyCompactSpace (sp62) :=
  propLogic87 _ _ _ Shared01.fact1242 Shared03.fact402 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact408 : ¬(PrespectralSpace (sp62)) :=
  propLogic22 _ _ _ Shared00.fact1178 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact409 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact387 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact412 : ¬(Finite (sp62)) :=
  propLogic17 _ _ _ Shared03.fact1173 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact413 : ¬(Countable (sp62)) :=
  propLogic22 _ _ _ Shared00.fact1176 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact414 : FirstCountableTopology (sp62) :=
  propLogic87 _ _ _ Shared02.fact833 Shared03.fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact415 : SecondCountableTopology (sp62) :=
  propLogic87 _ _ _ Shared02.fact832 Shared03.fact1703 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact416 : ¬(BaireSpace (sp62)) :=
  propLogic22 _ _ _ Shared01.fact1237 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact417 : T0Space (sp62) :=
  propLogic87 _ _ _ Shared02.fact855 Shared03.fact450 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact418 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic19 _ _ Shared01.fact1251 («conditional_rule.open-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition419 : Nonempty (sp52) := by
  have h936 : Nonempty TopologyByExample.RealScottSpace := condition70
  let : Nonempty TopologyByExample.RealScottSpace := h936
  have h937 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition71
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h937
  have h935 : Nonempty (sp52) := inferInstance
  exact h935
private theorem fact420 : ¬(T1Space (sp30)) :=
  have _h938 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp52)))
private theorem fact421 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h941 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp52)))
private theorem fact422 : ¬(T2Space (sp30)) :=
  have _h944 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp52)))
private theorem fact423 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic19 _ _ Shared01.fact1245 («conditional_rule.open-extension-d-space» (X := (sp52)))
private theorem fact424 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic19 _ _ Shared01.fact1256 («conditional_rule.open-extension-well-filtered» (X := (sp52)))
private theorem fact425 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic19 _ _ Shared01.fact1249 («conditional_rule.open-extension-sober» (X := (sp52)))
private theorem fact426 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ fact72 («conditional_rule.open-extension-alexandrov» (X := (sp52)))
private theorem fact427 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic19 _ _ fact74 («conditional_rule.open-extension-scott» (X := (sp52)))
private theorem fact428 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ fact76 («conditional_rule.open-extension-b-space» (X := (sp52)))
private theorem fact429 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic19 _ _ fact78 («conditional_rule.open-extension-c-space» (X := (sp52)))
private theorem fact430 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ Shared01.fact1244 («conditional_rule.open-extension-core-compact» (X := (sp52)))
private theorem fact431 : CompactSpace (sp30) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp52)))
private theorem fact432 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ Shared01.fact1248 («conditional_rule.open-extension-locally-compact» (X := (sp52)))
private theorem fact433 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ fact84 («conditional_rule.open-extension-compact-open-basis» (X := (sp52)))
private theorem fact434 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic19 _ _ Shared01.fact1240 («conditional_rule.open-extension-coherent» (X := (sp52)))
private theorem fact435 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ fact87 («conditional_rule.open-extension-noetherian» (X := (sp52)))
private theorem fact436 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h973 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact437 : ¬(Finite (sp30)) :=
  propLogic19 _ _ fact91 («conditional_rule.open-extension-finite» (X := (sp52)))
private theorem fact438 : ¬(Countable (sp30)) :=
  propLogic19 _ _ fact93 («conditional_rule.open-extension-countable» (X := (sp52)))
private theorem fact439 : FirstCountableTopology (sp30) :=
  propLogic6 _ _ Shared01.fact1246 («conditional_rule.open-extension-first-countable» (X := (sp52)))
private theorem fact440 : SecondCountableTopology (sp30) :=
  propLogic6 _ _ fact96 («conditional_rule.open-extension-second-countable» (X := (sp52)))
private theorem fact441 : ¬(BaireSpace (sp30)) :=
  propLogic19 _ _ Shared01.fact1239 («conditional_rule.open-extension-baire» (X := (sp52)))
private theorem fact442 : T0Space (sp30) :=
  propLogic6 _ _ Shared01.fact1252 («conditional_rule.open-extension-t0» (X := (sp52)))
private theorem fact443 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic19 _ _ fact394 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition444 : Nonempty (sp62) := by
  have h991 : Nonempty TopologyByExample.RealScottSpace := condition70
  let : Nonempty TopologyByExample.RealScottSpace := h991
  have h990 : Nonempty (sp62) := inferInstance
  exact h990
private theorem fact445 : ¬(T1Space (sp40)) :=
  have _h992 : Nonempty (sp62) := condition444
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact446 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h995 : Nonempty (sp62) := condition444
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact447 : ¬(T2Space (sp40)) :=
  have _h998 : Nonempty (sp62) := condition444
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact448 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic19 _ _ fact398 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact449 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic19 _ _ fact399 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact450 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic19 _ _ fact400 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact451 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic19 _ _ fact401 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact452 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic6 _ _ fact402 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact453 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic19 _ _ fact403 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact454 : TopologyByExample.CSpace (sp40) :=
  propLogic6 _ _ fact404 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact455 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic6 _ _ fact405 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact456 : CompactSpace (sp40) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact457 : LocallyCompactSpace (sp40) :=
  propLogic6 _ _ fact407 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact458 : ¬(PrespectralSpace (sp40)) :=
  propLogic19 _ _ fact408 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact459 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic19 _ _ fact409 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact460 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic19 _ _ fact410 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h1027 : Nonempty (sp62) := condition444
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact462 : ¬(Finite (sp40)) :=
  propLogic19 _ _ fact412 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact463 : ¬(Countable (sp40)) :=
  propLogic19 _ _ fact413 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact464 : FirstCountableTopology (sp40) :=
  propLogic6 _ _ fact414 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact465 : SecondCountableTopology (sp40) :=
  propLogic6 _ _ fact415 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact466 : ¬(BaireSpace (sp40)) :=
  propLogic19 _ _ fact416 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact467 : T0Space (sp40) :=
  propLogic6 _ _ fact417 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact468 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic17 _ _ _ Shared01.fact1250 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact469 : ¬(T1Space (sp72)) :=
  propLogic17 _ _ _ Shared01.fact1253 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact470 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic17 _ _ _ Shared00.fact1190 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact471 : ¬(T2Space (sp72)) :=
  propLogic17 _ _ _ Shared00.fact1196 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact472 : ¬(TopologyByExample.DSpace (sp72)) :=
  propLogic17 _ _ _ Shared02.fact829 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact473 : ¬(TopologyByExample.WellFilteredSpace (sp72)) :=
  propLogic17 _ _ _ Shared02.fact856 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact474 : ¬(TopologyByExample.SoberSpace (sp72)) :=
  propLogic17 _ _ _ Shared02.fact857 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact475 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic22 _ _ _ Shared01.fact1357 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact476 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic22 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact477 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic22 _ _ _ Shared01.fact1359 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact478 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic22 _ _ _ Shared01.fact1358 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact479 : ¬(TopologyByExample.CoreCompactSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact480 : ¬(CompactSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact481 : ¬(LocallyCompactSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact482 : ¬(PrespectralSpace (sp72)) :=
  propLogic22 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact483 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic87 _ _ _ Shared01.fact1360 Shared02.fact868 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact484 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact485 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic17 _ _ _ Shared00.fact1197 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact486 : ¬(Finite (sp72)) :=
  propLogic22 _ _ _ Shared02.fact724 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact487 : ¬(Countable (sp72)) :=
  propLogic17 _ _ _ Shared00.fact1176 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact488 : FirstCountableTopology (sp72) :=
  propLogic87 _ _ _ Shared03.fact266 Shared02.fact833 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact489 : SecondCountableTopology (sp72) :=
  propLogic87 _ _ _ Shared03.fact267 Shared02.fact832 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact490 : ¬(BaireSpace (sp72)) :=
  propLogic22 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact491 : T0Space (sp72) :=
  propLogic87 _ _ _ Shared02.fact731 Shared02.fact855 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact492 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic19 _ _ fact468 («conditional_rule.open-extension-t-d» (X := (sp72)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition493 : Nonempty (sp72) := by
  have h1093 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1093
  have h1092 : Nonempty (sp72) := inferInstance
  exact h1092
private theorem fact494 : ¬(T1Space (sp57)) :=
  have _h1094 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp72)))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1097 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp72)))
private theorem fact496 : ¬(T2Space (sp57)) :=
  have _h1100 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp72)))
private theorem fact497 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic19 _ _ fact472 («conditional_rule.open-extension-d-space» (X := (sp72)))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic19 _ _ fact473 («conditional_rule.open-extension-well-filtered» (X := (sp72)))
private theorem fact499 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic19 _ _ fact474 («conditional_rule.open-extension-sober» (X := (sp72)))
private theorem fact500 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic19 _ _ fact475 («conditional_rule.open-extension-alexandrov» (X := (sp72)))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic19 _ _ fact476 («conditional_rule.open-extension-scott» (X := (sp72)))
private theorem fact502 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic19 _ _ fact477 («conditional_rule.open-extension-b-space» (X := (sp72)))
private theorem fact503 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic19 _ _ fact478 («conditional_rule.open-extension-c-space» (X := (sp72)))
private theorem fact504 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic19 _ _ fact479 («conditional_rule.open-extension-core-compact» (X := (sp72)))
private theorem fact505 : CompactSpace (sp57) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp72)))
private theorem fact506 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic19 _ _ fact481 («conditional_rule.open-extension-locally-compact» (X := (sp72)))
private theorem fact507 : ¬(PrespectralSpace (sp57)) :=
  propLogic19 _ _ fact482 («conditional_rule.open-extension-compact-open-basis» (X := (sp72)))
private theorem fact508 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic6 _ _ fact483 («conditional_rule.open-extension-coherent» (X := (sp72)))
private theorem fact509 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic19 _ _ fact484 («conditional_rule.open-extension-noetherian» (X := (sp72)))
private theorem fact510 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1129 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact511 : ¬(Finite (sp57)) :=
  propLogic19 _ _ fact486 («conditional_rule.open-extension-finite» (X := (sp72)))
private theorem fact512 : ¬(Countable (sp57)) :=
  propLogic19 _ _ fact487 («conditional_rule.open-extension-countable» (X := (sp72)))
private theorem fact513 : FirstCountableTopology (sp57) :=
  propLogic6 _ _ fact488 («conditional_rule.open-extension-first-countable» (X := (sp72)))
private theorem fact514 : SecondCountableTopology (sp57) :=
  propLogic6 _ _ fact489 («conditional_rule.open-extension-second-countable» (X := (sp72)))
private theorem fact515 : ¬(BaireSpace (sp57)) :=
  propLogic19 _ _ fact490 («conditional_rule.open-extension-baire» (X := (sp72)))
private theorem fact516 : T0Space (sp57) :=
  propLogic6 _ _ fact491 («conditional_rule.open-extension-t0» (X := (sp72)))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic12 _ _ Shared01.fact1250 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact518 : ¬(T1Space (sp66)) :=
  have _h1146 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact519 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h1149 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact520 : ¬(T2Space (sp66)) :=
  have _h1152 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact521 : ¬(TopologyByExample.DSpace (sp66)) :=
  propLogic12 _ _ Shared02.fact829 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact522 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic12 _ _ Shared02.fact856 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact523 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic12 _ _ Shared02.fact857 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact524 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic12 _ _ Shared00.fact1177 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact525 : TopologyByExample.ScottTopologySpace (sp66) :=
  propLogic14 _ _ Shared02.fact841 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact526 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic12 _ _ Shared00.fact1179 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact527 : TopologyByExample.CSpace (sp66) :=
  propLogic14 _ _ Shared01.fact1241 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact528 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic14 _ _ Shared01.fact1243 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact529 : CompactSpace (sp66) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact530 : LocallyCompactSpace (sp66) :=
  propLogic14 _ _ Shared01.fact1242 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact531 : ¬(PrespectralSpace (sp66)) :=
  propLogic12 _ _ Shared00.fact1178 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact532 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic14 _ _ Shared02.fact868 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact533 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic12 _ _ Shared00.fact1191 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h1181 : Nonempty TopologyByExample.RealScottSpace := condition70
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact535 : ¬(Finite (sp66)) :=
  propLogic12 _ _ Shared00.fact1187 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact536 : ¬(Countable (sp66)) :=
  propLogic12 _ _ Shared00.fact1176 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact537 : FirstCountableTopology (sp66) :=
  propLogic14 _ _ Shared02.fact833 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact538 : SecondCountableTopology (sp66) :=
  propLogic14 _ _ Shared02.fact832 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact539 : ¬(BaireSpace (sp66)) :=
  propLogic12 _ _ Shared01.fact1237 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact540 : T0Space (sp66) :=
  propLogic14 _ _ Shared02.fact855 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact541 : T1Space (ℕ → ℚ) :=
  propLogic14 _ _ Shared02.fact705 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact542 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic7 _ _ fact541 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact543 : T2Space (ℕ → ℚ) :=
  propLogic14 _ _ Shared03.fact285 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact544 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic7 _ _ fact543 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact545 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic7 _ _ fact541 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact546 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic14 _ _ Shared01.fact1352 («conditional_rule.countable-power-well-filtered» (X := (ℚ)))
private theorem fact547 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic14 _ _ Shared02.fact718 («conditional_rule.countable-power-sober» (X := (ℚ)))
private theorem fact548 : ¬(Subsingleton ℚ) :=
  have _h1214 : Nonempty ℚ := condition44
  propLogic1 _ _ Shared02.fact708 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact549 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic0 _ _ _ Shared03.fact264 fact548 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact550 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic8 _ _ _ Shared03.fact285 fact549 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact551 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic92 _ _ _ fact550 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact552 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic3 _ _ fact551 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact553 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic8 _ _ _ fact542 fact552 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact554 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic155 _ _ _ Shared02.fact726 («conditional_rule.countable-power-compact-open-basis» (X := (ℚ)))
private theorem fact555 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact554 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℕ → ℚ)))
private theorem fact556 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic155 _ _ _ Shared02.fact726 («conditional_rule.countable-power-locally-compact» (X := (ℚ)))
private theorem fact557 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact556 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact558 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic155 _ _ _ Shared02.fact726 («conditional_rule.countable-power-core-compact» (X := (ℚ)))
private theorem fact559 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic12 _ _ Shared02.fact726 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact560 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic7 _ _ fact544 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact561 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact562 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic14 _ _ Shared01.fact1370 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact563 : ¬(Finite (ℕ → ℚ)) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact564 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic39 _ _ Shared02.fact726 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact565 : ¬(Countable (ℕ → ℚ)) :=
  propLogic3 _ _ fact564 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact566 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic14 _ _ Shared03.fact266 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact567 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic14 _ _ Shared03.fact267 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact568 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic57 _ _ _ _ Shared03.fact264 Shared02.fact705 Shared02.fact708 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact569 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic11 _ _ fact568 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition570 : Nonempty (ℕ → ℚ) := by
  have h1255 : Nonempty (ℕ → ℚ) := inferInstance
  exact h1255
private theorem fact571 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h1256 : Nonempty (ℕ → ℚ) := condition570
  propLogic3 _ _ fact569 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact572 : T0Space (ℕ → ℚ) :=
  propLogic14 _ _ Shared02.fact731 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact573 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1522 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact574 : ¬(T1Space (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1524 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact575 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1517 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact576 : ¬(T2Space (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1525 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact577 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1515 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1526 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact579 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1521 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact580 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic27 _ _ _ Shared01.fact1357 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact581 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact582 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact1359 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact583 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact1358 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact584 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact585 : ¬(CompactSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact586 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact587 : ¬(PrespectralSpace (sp26)) :=
  propLogic27 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact588 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1510 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact589 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic29 _ _ _ Shared00.fact1527 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact591 : ¬(Finite (sp26)) :=
  propLogic27 _ _ _ Shared02.fact724 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact592 : Countable (sp26) :=
  propLogic31 _ _ _ Shared03.fact264 Shared00.fact1514 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact593 : FirstCountableTopology (sp26) :=
  propLogic31 _ _ _ Shared03.fact266 Shared00.fact1516 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact594 : SecondCountableTopology (sp26) :=
  propLogic31 _ _ _ Shared03.fact267 Shared00.fact1520 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact595 : ¬(BaireSpace (sp26)) :=
  propLogic27 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact596 : T0Space (sp26) :=
  propLogic31 _ _ _ Shared02.fact731 Shared00.fact1523 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact597 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : ¬(T1Space (sp39)) :=
  propLogic17 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : ¬(T2Space (sp39)) :=
  propLogic17 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : TopologyByExample.DSpace (sp73) :=
  propLogic30 _ _ _ Shared03.fact1147 Shared01.fact1338 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact602 : TopologyByExample.DSpace (sp39) :=
  propLogic87 _ _ _ fact601 Shared03.fact333 («conditional_rule.sum-d-space» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic17 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact956 («conditional_rule.sum-scott» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition609 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1334 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1334
private theorem fact610 : ¬(TopologyByExample.CoreCompactSpace (sp73)) :=
  have _h1335 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1336 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared02.fact719 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact611 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic22 _ _ _ fact610 («conditional_rule.sum-core-compact» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(CompactSpace (sp73)) :=
  have _h1341 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1342 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared02.fact726 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact613 : ¬(CompactSpace (sp39)) :=
  propLogic22 _ _ _ fact612 («conditional_rule.sum-compact» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(LocallyCompactSpace (sp73)) :=
  have _h1347 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1348 : Nonempty ℚ := condition44
  propLogic105 _ _ _ Shared02.fact714 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact615 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic22 _ _ _ fact614 («conditional_rule.sum-locally-compact» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : ¬(PrespectralSpace (sp73)) :=
  have _h1353 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1354 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1362 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact617 : ¬(PrespectralSpace (sp39)) :=
  propLogic22 _ _ _ fact616 («conditional_rule.sum-compact-open-basis» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : ¬(TopologyByExample.CoherentSpace (sp73)) :=
  have _h1359 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1360 : Nonempty ℚ := condition44
  propLogic88 _ _ _ _ _ Shared03.fact387 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact619 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic22 _ _ _ fact618 («conditional_rule.sum-coherent» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  have _h1365 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1366 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact430 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact621 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic22 _ _ _ fact620 («conditional_rule.sum-noetherian» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact961 («conditional_rule.sum-zero-dimensional» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact623 : ¬(Finite (sp39)) :=
  propLogic17 _ _ _ Shared03.fact951 («conditional_rule.sum-finite» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact624 : Countable (sp73) :=
  propLogic30 _ _ _ Shared03.fact408 Shared03.fact264 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact625 : Countable (sp39) :=
  propLogic87 _ _ _ fact624 Shared03.fact947 («conditional_rule.sum-countable» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact626 : FirstCountableTopology (sp73) :=
  propLogic30 _ _ _ Shared03.fact1152 Shared03.fact266 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact627 : FirstCountableTopology (sp39) :=
  propLogic87 _ _ _ fact626 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact628 : SecondCountableTopology (sp73) :=
  propLogic30 _ _ _ Shared03.fact1703 Shared03.fact267 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact629 : SecondCountableTopology (sp39) :=
  propLogic87 _ _ _ fact628 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact630 : ¬(BaireSpace (sp39)) :=
  propLogic17 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : T0Space (sp73) :=
  propLogic30 _ _ _ Shared03.fact450 Shared02.fact731 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact632 : T0Space (sp39) :=
  propLogic87 _ _ _ fact631 Shared03.fact364 («conditional_rule.sum-t0» (X := (sp73)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : TopologyByExample.TDSpace (sp53) :=
  propLogic31 _ _ _ Shared01.fact1344 Shared03.fact1640 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact634 : ¬(T1Space (sp53)) :=
  propLogic29 _ _ _ Shared03.fact1646 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1001 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact636 : ¬(T2Space (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1014 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact637 : TopologyByExample.DSpace (sp53) :=
  propLogic31 _ _ _ Shared01.fact1338 Shared03.fact1627 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact638 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1015 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact639 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1008 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact640 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic29 _ _ _ Shared00.fact978 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact641 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1006 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact642 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact981 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact643 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact983 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact644 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact645 : ¬(CompactSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact646 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact647 : ¬(PrespectralSpace (sp53)) :=
  propLogic27 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact648 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact984 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact649 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1004 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact650 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact1018 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact651 : ¬(Finite (sp53)) :=
  propLogic29 _ _ _ Shared00.fact998 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact652 : Countable (sp53) :=
  propLogic31 _ _ _ Shared03.fact264 Shared00.fact993 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact653 : FirstCountableTopology (sp53) :=
  propLogic31 _ _ _ Shared03.fact266 Shared03.fact1632 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact654 : SecondCountableTopology (sp53) :=
  propLogic31 _ _ _ Shared03.fact267 Shared03.fact1635 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact655 : ¬(BaireSpace (sp53)) :=
  propLogic29 _ _ _ Shared00.fact982 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact656 : T0Space (sp53) :=
  propLogic31 _ _ _ Shared02.fact731 Shared03.fact1644 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact657 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact446 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(T1Space (sp51)) :=
  propLogic29 _ _ _ Shared00.fact1157 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic29 _ _ _ Shared00.fact1148 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(T2Space (sp51)) :=
  propLogic29 _ _ _ Shared00.fact1159 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : TopologyByExample.DSpace (sp51) :=
  propLogic31 _ _ _ Shared01.fact1338 Shared00.fact1142 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic31 _ _ _ Shared01.fact1352 Shared00.fact1160 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : TopologyByExample.SoberSpace (sp51) :=
  propLogic31 _ _ _ Shared02.fact718 Shared00.fact1153 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic29 _ _ _ Shared00.fact1128 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact1359 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact1358 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : ¬(CompactSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(PrespectralSpace (sp51)) :=
  propLogic27 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact389 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic29 _ _ _ Shared03.fact431 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic29 _ _ _ Shared00.fact1163 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact675 : ¬(Finite (sp51)) :=
  propLogic29 _ _ _ Shared00.fact1143 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact676 : Countable (sp51) :=
  propLogic31 _ _ _ Shared03.fact264 Shared03.fact409 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : FirstCountableTopology (sp51) :=
  propLogic31 _ _ _ Shared03.fact266 Shared00.fact1146 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact678 : SecondCountableTopology (sp51) :=
  propLogic31 _ _ _ Shared03.fact267 Shared00.fact1152 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(BaireSpace (sp51)) :=
  propLogic27 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : T0Space (sp51) :=
  propLogic31 _ _ _ Shared02.fact731 Shared03.fact451 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : TopologyByExample.TDSpace (sp73) :=
  propLogic30 _ _ _ Shared03.fact1167 Shared01.fact1344 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact682 : ¬(T1Space (sp73)) :=
  have _h1490 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1491 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact1174 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact683 : ¬(TopologyByExample.KCSpace (sp73)) :=
  have _h1494 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1495 : Nonempty ℚ := condition44
  propLogic65 _ _ _ Shared03.fact1155 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact684 : ¬(T2Space (sp73)) :=
  have _h1498 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1499 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact1176 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact685 : TopologyByExample.WellFilteredSpace (sp73) :=
  propLogic30 _ _ _ Shared03.fact1178 Shared01.fact1352 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact686 : TopologyByExample.SoberSpace (sp73) :=
  propLogic30 _ _ _ Shared03.fact1164 Shared02.fact718 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact687 : ¬(AlexandrovDiscrete (sp73)) :=
  have _h1506 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1507 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1357 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact688 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  have _h1510 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1511 : Nonempty ℚ := condition44
  propLogic60 _ _ _ _ _ Shared01.fact1369 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact689 : ¬(TopologyByExample.BSpace (sp73)) :=
  have _h1514 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1515 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1359 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact690 : ¬(TopologyByExample.CSpace (sp73)) :=
  have _h1518 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1519 : Nonempty ℚ := condition44
  propLogic32 _ _ _ Shared01.fact1358 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp73)) :=
  have _h1522 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1523 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact1184 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact692 : ¬(Finite (sp73)) :=
  have _h1526 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1527 : Nonempty ℚ := condition44
  propLogic28 _ _ _ Shared03.fact1173 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact693 : ¬(BaireSpace (sp73)) :=
  have _h1530 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  have _h1531 : Nonempty ℚ := condition44
  propLogic69 _ _ _ _ _ _ _ Shared02.fact710 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic19 _ _ fact573 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition695 : Nonempty (sp26) := by
  have h1537 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1537
  have h1536 : Nonempty (sp26) := inferInstance
  exact h1536
private theorem fact696 : ¬(T1Space (sp11)) :=
  have _h1538 : Nonempty (sp26) := condition695
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h1541 : Nonempty (sp26) := condition695
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact698 : ¬(T2Space (sp11)) :=
  have _h1544 : Nonempty (sp26) := condition695
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact699 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic19 _ _ fact577 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact700 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic19 _ _ fact578 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact701 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic19 _ _ fact579 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic19 _ _ fact580 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic19 _ _ fact581 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic19 _ _ fact582 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic19 _ _ fact583 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact706 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic19 _ _ fact584 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact707 : CompactSpace (sp11) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact708 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic19 _ _ fact586 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact709 : ¬(PrespectralSpace (sp11)) :=
  propLogic19 _ _ fact587 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact710 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic19 _ _ fact588 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic19 _ _ fact589 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1573 : Nonempty (sp26) := condition695
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact713 : ¬(Finite (sp11)) :=
  propLogic19 _ _ fact591 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact714 : Countable (sp11) :=
  propLogic6 _ _ fact592 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact715 : FirstCountableTopology (sp11) :=
  propLogic6 _ _ fact593 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact716 : SecondCountableTopology (sp11) :=
  propLogic6 _ _ fact594 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact717 : ¬(BaireSpace (sp11)) :=
  propLogic19 _ _ fact595 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact718 : T0Space (sp11) :=
  propLogic6 _ _ fact596 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact719 : TopologyByExample.TDSpace (sp59) :=
  propLogic6 _ _ fact681 («conditional_rule.open-extension-t-d» (X := (sp73)))
private theorem fact720 : TopologyByExample.TDSpace (sp32) :=
  propLogic83 _ _ _ Shared03.fact252 fact719 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact721 : ¬(T1Space (sp32)) :=
  propLogic28 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact722 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic28 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact723 : ¬(T2Space (sp32)) :=
  propLogic28 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact724 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic28 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact725 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic28 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact726 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic28 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact727 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic19 _ _ fact687 («conditional_rule.open-extension-alexandrov» (X := (sp73)))
private theorem fact728 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic32 _ _ _ fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact729 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic19 _ _ fact688 («conditional_rule.open-extension-scott» (X := (sp73)))
private theorem fact730 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic32 _ _ _ fact729 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact731 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic19 _ _ fact689 («conditional_rule.open-extension-b-space» (X := (sp73)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic32 _ _ _ fact731 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic19 _ _ fact690 («conditional_rule.open-extension-c-space» (X := (sp73)))
private theorem fact734 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic32 _ _ _ fact733 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic19 _ _ fact610 («conditional_rule.open-extension-core-compact» (X := (sp73)))
private theorem fact736 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic32 _ _ _ fact735 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact737 : CompactSpace (sp59) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp73)))
private theorem fact738 : CompactSpace (sp32) :=
  propLogic83 _ _ _ Shared03.fact397 fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact739 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic19 _ _ fact614 («conditional_rule.open-extension-locally-compact» (X := (sp73)))
private theorem fact740 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic32 _ _ _ fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact741 : ¬(PrespectralSpace (sp59)) :=
  propLogic19 _ _ fact616 («conditional_rule.open-extension-compact-open-basis» (X := (sp73)))
private theorem fact742 : ¬(PrespectralSpace (sp32)) :=
  propLogic32 _ _ _ fact741 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact743 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  propLogic19 _ _ fact618 («conditional_rule.open-extension-coherent» (X := (sp73)))
private theorem fact744 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic32 _ _ _ fact743 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact745 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic19 _ _ fact620 («conditional_rule.open-extension-noetherian» (X := (sp73)))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic32 _ _ _ fact745 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic28 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact748 : ¬(Finite (sp32)) :=
  propLogic28 _ _ _ Shared02.fact1108 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact749 : Countable (sp59) :=
  propLogic6 _ _ fact624 («conditional_rule.open-extension-countable» (X := (sp73)))
private theorem fact750 : Countable (sp32) :=
  propLogic83 _ _ _ Shared03.fact243 fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact751 : FirstCountableTopology (sp59) :=
  propLogic6 _ _ fact626 («conditional_rule.open-extension-first-countable» (X := (sp73)))
private theorem fact752 : FirstCountableTopology (sp32) :=
  propLogic83 _ _ _ Shared03.fact232 fact751 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact753 : SecondCountableTopology (sp59) :=
  propLogic6 _ _ fact628 («conditional_rule.open-extension-second-countable» (X := (sp73)))
private theorem fact754 : SecondCountableTopology (sp32) :=
  propLogic83 _ _ _ Shared03.fact244 fact753 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact755 : ¬(BaireSpace (sp32)) :=
  propLogic28 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact756 : T0Space (sp59) :=
  propLogic6 _ _ fact631 («conditional_rule.open-extension-t0» (X := (sp73)))
private theorem fact757 : T0Space (sp32) :=
  propLogic83 _ _ _ Shared03.fact247 fact756 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact758 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic19 _ _ fact597 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition759 : Nonempty (sp73) := by
  have h1670 : Nonempty TopologyByExample.PosetTwoZeros := condition609
  let : Nonempty TopologyByExample.PosetTwoZeros := h1670
  have h1671 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1671
  have h1669 : Nonempty (sp73) := inferInstance
  exact h1669
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition760 : Nonempty (sp39) := by
  have h1672 : Nonempty (sp73) := condition759
  let : Nonempty (sp73) := h1672
  have h1668 : Nonempty (sp39) := inferInstance
  exact h1668
private theorem fact761 : ¬(T1Space (sp15)) :=
  have _h1673 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1676 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact763 : ¬(T2Space (sp15)) :=
  have _h1679 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact764 : TopologyByExample.DSpace (sp15) :=
  propLogic6 _ _ fact602 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact765 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic19 _ _ fact603 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact766 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic19 _ _ fact604 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact767 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic19 _ _ fact605 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact768 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic19 _ _ fact606 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact769 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic19 _ _ fact607 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact770 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic19 _ _ fact608 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact771 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic19 _ _ fact611 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact772 : CompactSpace (sp15) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact773 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic19 _ _ fact615 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact774 : ¬(PrespectralSpace (sp15)) :=
  propLogic19 _ _ fact617 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact775 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic19 _ _ fact619 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic19 _ _ fact621 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1708 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact778 : ¬(Finite (sp15)) :=
  propLogic19 _ _ fact623 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact779 : Countable (sp15) :=
  propLogic6 _ _ fact625 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact780 : FirstCountableTopology (sp15) :=
  propLogic6 _ _ fact627 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact781 : SecondCountableTopology (sp15) :=
  propLogic6 _ _ fact629 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact782 : ¬(BaireSpace (sp15)) :=
  propLogic19 _ _ fact630 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact783 : T0Space (sp15) :=
  propLogic6 _ _ fact632 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact784 : TopologyByExample.TDSpace (sp44) :=
  propLogic83 _ _ _ Shared03.fact1639 fact719 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact785 : ¬(T1Space (sp59)) :=
  have _h1726 : Nonempty (sp73) := condition759
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp73)))
private theorem fact786 : ¬(T1Space (sp44)) :=
  propLogic32 _ _ _ fact785 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact787 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact788 : ¬(T2Space (sp44)) :=
  propLogic28 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact789 : TopologyByExample.DSpace (sp59) :=
  propLogic6 _ _ fact601 («conditional_rule.open-extension-d-space» (X := (sp73)))
private theorem fact790 : TopologyByExample.DSpace (sp44) :=
  propLogic83 _ _ _ Shared03.fact331 fact789 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact793 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact794 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic32 _ _ _ fact735 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact798 : CompactSpace (sp44) :=
  propLogic83 _ _ _ Shared03.fact54 fact737 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact799 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic32 _ _ _ fact739 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact800 : ¬(PrespectralSpace (sp44)) :=
  propLogic32 _ _ _ fact741 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact801 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic32 _ _ _ fact743 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic32 _ _ _ fact745 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact803 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact804 : ¬(Finite (sp44)) :=
  propLogic28 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact805 : Countable (sp44) :=
  propLogic83 _ _ _ Shared03.fact62 fact749 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact806 : FirstCountableTopology (sp44) :=
  propLogic83 _ _ _ Shared03.fact51 fact751 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact807 : SecondCountableTopology (sp44) :=
  propLogic83 _ _ _ Shared03.fact50 fact753 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact808 : ¬(BaireSpace (sp44)) :=
  propLogic28 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact809 : T0Space (sp44) :=
  propLogic83 _ _ _ Shared03.fact72 fact756 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp59)))
private theorem fact810 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic19 _ _ fact657 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition811 : Nonempty (sp51) := by
  have h1779 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1779
  have h1778 : Nonempty (sp51) := inferInstance
  exact h1778
private theorem fact812 : ¬(T1Space (sp28)) :=
  have _h1780 : Nonempty (sp51) := condition811
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1783 : Nonempty (sp51) := condition811
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact814 : ¬(T2Space (sp28)) :=
  have _h1786 : Nonempty (sp51) := condition811
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact815 : TopologyByExample.DSpace (sp28) :=
  propLogic6 _ _ fact661 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact816 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic6 _ _ fact662 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact817 : TopologyByExample.SoberSpace (sp28) :=
  propLogic6 _ _ fact663 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact818 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic19 _ _ fact664 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact819 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic19 _ _ fact665 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic19 _ _ fact666 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic19 _ _ fact667 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact822 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic19 _ _ fact668 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact823 : CompactSpace (sp28) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact824 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic19 _ _ fact670 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact825 : ¬(PrespectralSpace (sp28)) :=
  propLogic19 _ _ fact671 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic19 _ _ fact672 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic19 _ _ fact673 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact828 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1815 : Nonempty (sp51) := condition811
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact829 : ¬(Finite (sp28)) :=
  propLogic19 _ _ fact675 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact830 : Countable (sp28) :=
  propLogic6 _ _ fact676 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact831 : FirstCountableTopology (sp28) :=
  propLogic6 _ _ fact677 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact832 : SecondCountableTopology (sp28) :=
  propLogic6 _ _ fact678 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact833 : ¬(BaireSpace (sp28)) :=
  propLogic19 _ _ fact679 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact834 : T0Space (sp28) :=
  propLogic6 _ _ fact680 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1830 : Nonempty (sp73) := condition759
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (sp73)))
private theorem fact836 : ¬(T2Space (sp59)) :=
  have _h1833 : Nonempty (sp73) := condition759
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (sp73)))
private theorem fact837 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic6 _ _ fact685 («conditional_rule.open-extension-well-filtered» (X := (sp73)))
private theorem fact838 : TopologyByExample.SoberSpace (sp59) :=
  propLogic6 _ _ fact686 («conditional_rule.open-extension-sober» (X := (sp73)))
private theorem fact839 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1840 : Nonempty (sp73) := condition759
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp73)))
private theorem fact840 : ¬(Finite (sp59)) :=
  propLogic19 _ _ fact692 («conditional_rule.open-extension-finite» (X := (sp73)))
private theorem fact841 : ¬(BaireSpace (sp59)) :=
  propLogic19 _ _ fact693 («conditional_rule.open-extension-baire» (X := (sp73)))
private theorem fact842 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1435 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact843 : ¬(T1Space (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1437 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1429 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact845 : ¬(T2Space (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1438 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact846 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1427 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact847 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1439 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact848 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1434 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact849 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic27 _ _ _ Shared01.fact1357 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact850 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic27 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact851 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic27 _ _ _ Shared01.fact1359 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact852 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic27 _ _ _ Shared01.fact1358 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact853 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact854 : ¬(CompactSpace (sp50)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact855 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact856 : ¬(PrespectralSpace (sp50)) :=
  propLogic27 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact857 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic31 _ _ _ Shared01.fact1360 Shared03.fact1422 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact858 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic27 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact859 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic29 _ _ _ Shared03.fact1440 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact860 : ¬(Finite (sp50)) :=
  propLogic27 _ _ _ Shared02.fact724 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact861 : Countable (sp50) :=
  propLogic31 _ _ _ Shared03.fact264 Shared03.fact1426 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact862 : FirstCountableTopology (sp50) :=
  propLogic31 _ _ _ Shared03.fact266 Shared03.fact1428 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact863 : SecondCountableTopology (sp50) :=
  propLogic31 _ _ _ Shared03.fact267 Shared03.fact1433 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact864 : ¬(BaireSpace (sp50)) :=
  propLogic27 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact865 : T0Space (sp50) :=
  propLogic31 _ _ _ Shared02.fact731 Shared03.fact1436 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact866 : TopologyByExample.TDSpace (sp74) :=
  propLogic87 _ _ _ Shared01.fact1344 Shared03.fact252 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact867 : ¬(T1Space (sp74)) :=
  propLogic17 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact868 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact869 : ¬(T2Space (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact870 : ¬(TopologyByExample.DSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact871 : ¬(TopologyByExample.WellFilteredSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact872 : ¬(TopologyByExample.SoberSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact873 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic22 _ _ _ Shared01.fact1357 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact874 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic22 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact875 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic22 _ _ _ Shared01.fact1359 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact876 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic22 _ _ _ Shared01.fact1358 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact877 : ¬(TopologyByExample.CoreCompactSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact878 : ¬(CompactSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact879 : ¬(LocallyCompactSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact880 : ¬(PrespectralSpace (sp74)) :=
  propLogic22 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact881 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic87 _ _ _ Shared01.fact1360 Shared03.fact1421 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact882 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic22 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact883 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact884 : ¬(Finite (sp74)) :=
  propLogic17 _ _ _ Shared02.fact1108 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact885 : Countable (sp74) :=
  propLogic87 _ _ _ Shared03.fact264 Shared03.fact243 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact886 : FirstCountableTopology (sp74) :=
  propLogic87 _ _ _ Shared03.fact266 Shared03.fact232 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact887 : SecondCountableTopology (sp74) :=
  propLogic87 _ _ _ Shared03.fact267 Shared03.fact244 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact888 : ¬(BaireSpace (sp74)) :=
  propLogic17 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact889 : T0Space (sp74) :=
  propLogic87 _ _ _ Shared02.fact731 Shared03.fact247 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact890 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact891 : ¬(T1Space (sp65)) :=
  propLogic29 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact892 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact893 : ¬(T2Space (sp65)) :=
  propLogic29 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact894 : TopologyByExample.DSpace (sp65) :=
  propLogic31 _ _ _ Shared01.fact1338 Shared03.fact333 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic29 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact956 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact900 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic27 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : ¬(CompactSpace (sp65)) :=
  propLogic27 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact903 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic27 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact904 : ¬(PrespectralSpace (sp65)) :=
  propLogic27 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact905 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic31 _ _ _ Shared01.fact1360 Shared03.fact944 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact906 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic27 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact907 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact961 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact908 : ¬(Finite (sp65)) :=
  propLogic29 _ _ _ Shared03.fact951 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact909 : Countable (sp65) :=
  propLogic31 _ _ _ Shared03.fact264 Shared03.fact947 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact910 : FirstCountableTopology (sp65) :=
  propLogic31 _ _ _ Shared03.fact266 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact911 : SecondCountableTopology (sp65) :=
  propLogic31 _ _ _ Shared03.fact267 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact912 : ¬(BaireSpace (sp65)) :=
  propLogic29 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact913 : T0Space (sp65) :=
  propLogic31 _ _ _ Shared02.fact731 Shared03.fact364 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact914 : TopologyByExample.TDSpace (sp68) :=
  propLogic87 _ _ _ Shared01.fact1344 Shared02.fact789 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact915 : ¬(T1Space (sp68)) :=
  propLogic17 _ _ _ Shared02.fact791 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact916 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact782 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact917 : ¬(T2Space (sp68)) :=
  propLogic17 _ _ _ Shared02.fact792 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact918 : TopologyByExample.DSpace (sp68) :=
  propLogic87 _ _ _ Shared01.fact1338 Shared02.fact776 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact919 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact793 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact920 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact787 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact921 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic17 _ _ _ Shared02.fact758 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact922 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact785 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact763 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact770 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact925 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic22 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact926 : ¬(CompactSpace (sp68)) :=
  propLogic22 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact927 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic22 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact928 : ¬(PrespectralSpace (sp68)) :=
  propLogic22 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact929 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic87 _ _ _ Shared01.fact1360 Shared02.fact772 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact930 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic22 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact794 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact932 : ¬(Finite (sp68)) :=
  propLogic17 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact933 : Countable (sp68) :=
  propLogic87 _ _ _ Shared03.fact264 Shared02.fact775 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact934 : FirstCountableTopology (sp68) :=
  propLogic87 _ _ _ Shared03.fact266 Shared02.fact781 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact935 : SecondCountableTopology (sp68) :=
  propLogic87 _ _ _ Shared03.fact267 Shared02.fact786 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact936 : ¬(BaireSpace (sp68)) :=
  propLogic17 _ _ _ Shared02.fact769 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact937 : T0Space (sp68) :=
  propLogic87 _ _ _ Shared02.fact731 Shared02.fact790 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact938 : TopologyByExample.TDSpace (sp77) :=
  propLogic87 _ _ _ Shared01.fact1344 Shared03.fact1639 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact939 : T1Space (sp77) :=
  propLogic87 _ _ _ Shared02.fact705 Shared03.fact36 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact941 : ¬(T2Space (sp77)) :=
  propLogic17 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact942 : TopologyByExample.DSpace (sp77) :=
  propLogic87 _ _ _ Shared01.fact1338 Shared03.fact331 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact943 : ¬(TopologyByExample.WellFilteredSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact944 : ¬(TopologyByExample.SoberSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact945 : ¬(AlexandrovDiscrete (sp77)) :=
  propLogic17 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact946 : ¬(TopologyByExample.ScottTopologySpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact947 : ¬(TopologyByExample.BSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact948 : ¬(TopologyByExample.CSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact949 : ¬(TopologyByExample.CoreCompactSpace (sp77)) :=
  propLogic22 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact950 : ¬(CompactSpace (sp77)) :=
  propLogic22 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact951 : ¬(LocallyCompactSpace (sp77)) :=
  propLogic22 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact952 : ¬(PrespectralSpace (sp77)) :=
  propLogic22 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact953 : TopologyByExample.CoherentSpace (sp77) :=
  propLogic87 _ _ _ Shared01.fact1360 Shared02.fact771 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact954 : ¬(TopologicalSpace.NoetherianSpace (sp77)) :=
  propLogic22 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact955 : ¬(ZeroDimensionalSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact956 : ¬(Finite (sp77)) :=
  propLogic17 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact957 : Countable (sp77) :=
  propLogic87 _ _ _ Shared03.fact264 Shared03.fact62 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact958 : FirstCountableTopology (sp77) :=
  propLogic87 _ _ _ Shared03.fact266 Shared03.fact51 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact959 : SecondCountableTopology (sp77) :=
  propLogic87 _ _ _ Shared03.fact267 Shared03.fact50 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact960 : ¬(BaireSpace (sp77)) :=
  propLogic17 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact961 : T0Space (sp77) :=
  propLogic87 _ _ _ Shared02.fact731 Shared03.fact72 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact962 : ¬(TopologyByExample.TDSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact963 : ¬(T1Space (sp71)) :=
  propLogic17 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact964 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact965 : ¬(T2Space (sp71)) :=
  propLogic17 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact966 : TopologyByExample.DSpace (sp71) :=
  propLogic87 _ _ _ Shared01.fact1338 Shared03.fact332 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact967 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic87 _ _ _ Shared01.fact1352 Shared03.fact851 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact968 : TopologyByExample.SoberSpace (sp71) :=
  propLogic87 _ _ _ Shared02.fact718 Shared03.fact850 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact969 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic17 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact970 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic22 _ _ _ Shared01.fact1369 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact971 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic22 _ _ _ Shared01.fact1359 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact972 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic22 _ _ _ Shared01.fact1358 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact973 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact719 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact974 : ¬(CompactSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact726 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact975 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact714 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact976 : ¬(PrespectralSpace (sp71)) :=
  propLogic22 _ _ _ Shared01.fact1362 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact977 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic87 _ _ _ Shared01.fact1360 Shared03.fact1396 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact727 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact979 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic17 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact980 : ¬(Finite (sp71)) :=
  propLogic17 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact981 : Countable (sp71) :=
  propLogic87 _ _ _ Shared03.fact264 Shared03.fact338 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact982 : FirstCountableTopology (sp71) :=
  propLogic87 _ _ _ Shared03.fact266 Shared03.fact340 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact983 : SecondCountableTopology (sp71) :=
  propLogic87 _ _ _ Shared03.fact267 Shared03.fact339 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact984 : ¬(BaireSpace (sp71)) :=
  propLogic22 _ _ _ Shared02.fact710 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact985 : T0Space (sp71) :=
  propLogic87 _ _ _ Shared02.fact731 Shared03.fact363 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact986 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact987 : ¬(T1Space (sp29)) :=
  propLogic22 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact988 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact989 : ¬(T2Space (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact990 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact991 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic17 _ _ _ fact990 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact992 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact993 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic17 _ _ _ fact992 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact994 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact995 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic17 _ _ _ fact994 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic22 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact997 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic12 _ _ Shared01.fact1369 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact998 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic32 _ _ _ fact997 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic17 _ _ _ fact998 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic32 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1001 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic17 _ _ _ fact1000 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1002 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic32 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1003 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic17 _ _ _ fact1002 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1004 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1005 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic17 _ _ _ fact1004 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1006 : CompactSpace (sp61) :=
  propLogic83 _ _ _ Shared03.fact397 fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1007 : CompactSpace (sp29) :=
  propLogic87 _ _ _ Shared03.fact394 fact1006 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1008 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic32 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1009 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic17 _ _ _ fact1008 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1010 : ¬(PrespectralSpace (sp61)) :=
  propLogic32 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1011 : ¬(PrespectralSpace (sp29)) :=
  propLogic17 _ _ _ fact1010 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1012 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic83 _ _ _ Shared03.fact1421 fact23 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1013 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic87 _ _ _ Shared03.fact1396 fact1012 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1014 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic32 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1015 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ _ fact1014 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1016 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1017 : ¬(Finite (sp29)) :=
  propLogic22 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1018 : Countable (sp76) :=
  propLogic14 _ _ Shared03.fact264 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact1019 : Countable (sp61) :=
  propLogic83 _ _ _ Shared03.fact243 fact1018 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1020 : Countable (sp29) :=
  propLogic87 _ _ _ Shared03.fact338 fact1019 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1021 : FirstCountableTopology (sp61) :=
  propLogic83 _ _ _ Shared03.fact232 fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1022 : FirstCountableTopology (sp29) :=
  propLogic87 _ _ _ Shared03.fact340 fact1021 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1023 : SecondCountableTopology (sp76) :=
  propLogic14 _ _ Shared03.fact267 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact1024 : SecondCountableTopology (sp61) :=
  propLogic83 _ _ _ Shared03.fact244 fact1023 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1025 : SecondCountableTopology (sp29) :=
  propLogic87 _ _ _ Shared03.fact339 fact1024 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1026 : ¬(BaireSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1027 : ¬(BaireSpace (sp29)) :=
  propLogic17 _ _ _ fact1026 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1028 : T0Space (sp61) :=
  propLogic83 _ _ _ Shared03.fact247 fact35 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1029 : T0Space (sp29) :=
  propLogic87 _ _ _ Shared03.fact363 fact1028 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp61)))
private theorem fact1030 : TopologyByExample.TDSpace (sp61) :=
  propLogic83 _ _ _ Shared03.fact252 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1031 : ¬(T1Space (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1032 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1033 : ¬(T2Space (sp61)) :=
  propLogic28 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1034 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic32 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic28 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1036 : ¬(Finite (sp61)) :=
  propLogic28 _ _ _ Shared02.fact1108 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp76)))
private theorem fact1037 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact360 («conditional_rule.sum-t-d» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : ¬(T1Space (sp43)) :=
  propLogic29 _ _ _ Shared03.fact958 («conditional_rule.sum-t1» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact953 («conditional_rule.sum-kc-space» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1040 : ¬(T2Space (sp43)) :=
  propLogic29 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1041 : TopologyByExample.DSpace (sp76) :=
  propLogic14 _ _ Shared01.fact1338 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact1042 : TopologyByExample.DSpace (sp43) :=
  propLogic31 _ _ _ fact1041 Shared03.fact333 («conditional_rule.sum-d-space» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact369 («conditional_rule.sum-well-filtered» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact356 («conditional_rule.sum-sober» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic29 _ _ _ Shared03.fact934 («conditional_rule.sum-alexandrov» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1046 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact956 («conditional_rule.sum-scott» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1047 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact937 («conditional_rule.sum-b-space» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact942 («conditional_rule.sum-c-space» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic27 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : CompactSpace (sp43) :=
  propLogic31 _ _ _ fact17 Shared03.fact945 («conditional_rule.sum-compact» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic27 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1052 : ¬(PrespectralSpace (sp43)) :=
  propLogic27 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1053 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic31 _ _ _ fact23 Shared03.fact944 («conditional_rule.sum-coherent» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1054 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic27 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1055 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact961 («conditional_rule.sum-zero-dimensional» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1056 : ¬(Finite (sp43)) :=
  propLogic29 _ _ _ Shared03.fact951 («conditional_rule.sum-finite» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1057 : Countable (sp43) :=
  propLogic31 _ _ _ fact1018 Shared03.fact947 («conditional_rule.sum-countable» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1058 : FirstCountableTopology (sp43) :=
  propLogic31 _ _ _ fact30 Shared03.fact341 («conditional_rule.sum-first-countable» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1059 : SecondCountableTopology (sp43) :=
  propLogic31 _ _ _ fact1023 Shared03.fact350 («conditional_rule.sum-second-countable» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1060 : ¬(BaireSpace (sp43)) :=
  propLogic29 _ _ _ Shared03.fact941 («conditional_rule.sum-baire» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1061 : T0Space (sp43) :=
  propLogic31 _ _ _ fact35 Shared03.fact364 («conditional_rule.sum-t0» (X := (sp76)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1062 : TopologyByExample.TDSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact1639 fact0 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1063 : ¬(T1Space (sp76)) :=
  have _h2290 : Nonempty ℚ := condition44
  propLogic15 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact1064 : ¬(T1Space (sp70)) :=
  propLogic32 _ _ _ fact1063 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1066 : ¬(T2Space (sp70)) :=
  propLogic28 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1067 : TopologyByExample.DSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact331 fact1041 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1074 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1075 : CompactSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact54 fact17 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1076 : ¬(LocallyCompactSpace (sp70)) :=
  propLogic32 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1077 : ¬(PrespectralSpace (sp70)) :=
  propLogic32 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1078 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic83 _ _ _ Shared02.fact771 fact23 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic32 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1081 : ¬(Finite (sp70)) :=
  propLogic28 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1082 : Countable (sp70) :=
  propLogic83 _ _ _ Shared03.fact62 fact1018 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1083 : FirstCountableTopology (sp70) :=
  propLogic83 _ _ _ Shared03.fact51 fact30 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1084 : SecondCountableTopology (sp70) :=
  propLogic83 _ _ _ Shared03.fact50 fact1023 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1085 : ¬(BaireSpace (sp70)) :=
  propLogic28 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1086 : T0Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact72 fact35 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp76)))
private theorem fact1087 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact359 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1088 : ¬(T1Space (sp56)) :=
  propLogic28 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact1402 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1090 : ¬(T2Space (sp56)) :=
  propLogic28 _ _ _ Shared03.fact1409 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1091 : TopologyByExample.DSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact332 fact1041 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1092 : TopologyByExample.WellFilteredSpace (sp76) :=
  propLogic14 _ _ Shared01.fact1352 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact1093 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact851 fact1092 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1094 : TopologyByExample.SoberSpace (sp76) :=
  propLogic14 _ _ Shared02.fact718 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact1095 : TopologyByExample.SoberSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact850 fact1094 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic28 _ _ _ Shared03.fact843 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic32 _ _ _ fact997 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic32 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic32 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1100 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1101 : CompactSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact394 fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1102 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic32 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1103 : ¬(PrespectralSpace (sp56)) :=
  propLogic32 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1104 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact1396 fact23 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1105 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic32 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1106 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic28 _ _ _ Shared03.fact1413 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1107 : ¬(Finite (sp56)) :=
  propLogic28 _ _ _ Shared03.fact1401 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1108 : Countable (sp56) :=
  propLogic83 _ _ _ Shared03.fact338 fact1018 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1109 : FirstCountableTopology (sp56) :=
  propLogic83 _ _ _ Shared03.fact340 fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1110 : SecondCountableTopology (sp56) :=
  propLogic83 _ _ _ Shared03.fact339 fact1023 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1111 : ¬(BaireSpace (sp56)) :=
  propLogic32 _ _ _ fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1112 : T0Space (sp56) :=
  propLogic83 _ _ _ Shared03.fact363 fact35 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp76)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp76)) :=
  have _h2390 : Nonempty ℚ := condition44
  propLogic15 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1114 : ¬(T2Space (sp76)) :=
  have _h2393 : Nonempty ℚ := condition44
  propLogic15 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1115 : ¬(ZeroDimensionalSpace (sp76)) :=
  have _h2396 : Nonempty ℚ := condition44
  propLogic15 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1116 : ¬(Finite (sp76)) :=
  propLogic12 _ _ Shared02.fact724 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1117 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic19 _ _ fact63 («conditional_rule.closed-extension-t-d» (X := (sp49)))
private theorem fact1118 : ¬(T1Space (sp22)) :=
  have _h2403 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2406 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1120 : ¬(T2Space (sp22)) :=
  have _h2409 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1121 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic19 _ _ fact67 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic19 _ _ fact68 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1123 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic19 _ _ fact69 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic18 _ _ fact73 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic25 _ _ _ fact75 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic19 _ _ fact77 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic19 _ _ fact79 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1128 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic19 _ _ fact80 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1129 : ¬(CompactSpace (sp22)) :=
  propLogic19 _ _ fact82 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1130 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic19 _ _ fact83 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1131 : ¬(PrespectralSpace (sp22)) :=
  propLogic19 _ _ fact85 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1132 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic19 _ _ fact86 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic19 _ _ fact88 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2438 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1135 : ¬(Finite (sp22)) :=
  propLogic19 _ _ fact92 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1136 : ¬(Countable (sp22)) :=
  propLogic19 _ _ fact94 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1137 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact95 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1138 : SecondCountableTopology (sp22) :=
  propLogic6 _ _ fact97 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1139 : BaireSpace (sp22) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1140 : T0Space (sp22) :=
  propLogic6 _ _ fact99 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic19 _ _ fact124 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1142 : ¬(T1Space (sp17)) :=
  have _h2455 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2458 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1144 : ¬(T2Space (sp17)) :=
  have _h2461 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1145 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact129 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1146 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic19 _ _ fact130 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1147 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic19 _ _ fact131 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1148 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic18 _ _ fact132 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic25 _ _ _ fact133 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1150 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic19 _ _ fact134 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1151 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic19 _ _ fact135 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1152 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic19 _ _ fact138 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1153 : ¬(CompactSpace (sp17)) :=
  propLogic19 _ _ fact140 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1154 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic19 _ _ fact142 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1155 : ¬(PrespectralSpace (sp17)) :=
  propLogic19 _ _ fact144 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1156 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic19 _ _ fact146 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic19 _ _ fact148 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1158 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2490 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1159 : ¬(Finite (sp17)) :=
  propLogic19 _ _ fact150 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1160 : ¬(Countable (sp17)) :=
  propLogic19 _ _ fact152 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1161 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact154 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1162 : SecondCountableTopology (sp17) :=
  propLogic6 _ _ fact156 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1163 : BaireSpace (sp17) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1164 : T0Space (sp17) :=
  propLogic6 _ _ fact159 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1165 : TopologyByExample.TDSpace (sp36) :=
  propLogic6 _ _ fact184 («conditional_rule.closed-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1166 : Nonempty (sp60) := by
  have h2508 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h2508
  have h2507 : Nonempty (sp60) := inferInstance
  exact h2507
private theorem fact1167 : ¬(T1Space (sp36)) :=
  have _h2509 : Nonempty (sp60) := condition1166
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1168 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2512 : Nonempty (sp60) := condition1166
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1169 : ¬(T2Space (sp36)) :=
  have _h2515 : Nonempty (sp60) := condition1166
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1170 : TopologyByExample.DSpace (sp36) :=
  propLogic6 _ _ fact188 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1171 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic19 _ _ fact189 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1172 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic19 _ _ fact190 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1173 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic18 _ _ fact191 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1174 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic25 _ _ _ fact192 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1175 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic19 _ _ fact193 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1176 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic19 _ _ fact194 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1177 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic19 _ _ fact195 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1178 : ¬(CompactSpace (sp36)) :=
  propLogic19 _ _ fact196 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1179 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic19 _ _ fact197 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1180 : ¬(PrespectralSpace (sp36)) :=
  propLogic19 _ _ fact198 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1181 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic19 _ _ fact199 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1182 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic19 _ _ fact200 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1183 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2544 : Nonempty (sp60) := condition1166
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1184 : ¬(Finite (sp36)) :=
  propLogic19 _ _ fact202 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1185 : ¬(Countable (sp36)) :=
  propLogic19 _ _ fact203 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1186 : FirstCountableTopology (sp36) :=
  propLogic6 _ _ fact204 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1187 : SecondCountableTopology (sp36) :=
  propLogic6 _ _ fact205 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1188 : BaireSpace (sp36) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1189 : T0Space (sp36) :=
  propLogic6 _ _ fact207 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1190 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic12 _ _ fact245 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1191 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic12 _ _ fact250 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1192 : ¬(T1Space (sp10)) :=
  propLogic1 _ _ fact1191 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp10)))
private theorem fact1193 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic12 _ _ fact261 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic1 _ _ fact1193 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp10)))
private theorem fact1195 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp24)))
private theorem fact1196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp24)) :=
  have _h2573 : Nonempty (sp49) := condition246
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp49)))
private theorem fact1197 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic11 _ _ fact1196 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp24)))
private theorem fact1198 : ¬(T2Space (sp10)) :=
  propLogic43 _ _ _ fact1195 fact1197 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1199 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic12 _ _ fact251 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1200 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic12 _ _ fact252 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1201 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic11 _ _ fact253 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1202 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic95 _ _ _ fact254 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1203 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic12 _ _ fact255 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1204 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic12 _ _ fact256 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1205 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic12 _ _ fact257 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1206 : CompactSpace (sp10) :=
  propLogic14 _ _ fact258 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1207 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic12 _ _ fact259 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1208 : ¬(PrespectralSpace (sp10)) :=
  propLogic12 _ _ fact260 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic12 _ _ fact262 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1210 : PreconnectedSpace (sp10) :=
  propLogic7 _ _ fact1195 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp10)))
private theorem fact1211 : ¬(IndiscreteTopology (sp10)) :=
  propLogic3 _ _ fact1209 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp10)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic47 _ _ _ fact1210 fact1211 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp10)))
private theorem fact1213 : ¬(Finite (sp10)) :=
  propLogic12 _ _ fact264 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1214 : ¬(Countable (sp10)) :=
  propLogic12 _ _ fact265 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1215 : FirstCountableTopology (sp10) :=
  propLogic14 _ _ fact266 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1216 : SecondCountableTopology (sp10) :=
  propLogic14 _ _ fact267 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1217 : BaireSpace (sp10) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1218 : T0Space (sp10) :=
  propLogic14 _ _ fact269 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1219 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic12 _ _ fact295 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1220 : ¬(T1Space (sp5)) :=
  propLogic1 _ _ fact1219 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp5)))
private theorem fact1221 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic12 _ _ fact312 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic1 _ _ fact1221 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp5)))
private theorem fact1223 : TopologyByExample.PathPreconnectedSpace (sp5) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp19)))
private theorem fact1224 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp19)) :=
  have _h2630 : Nonempty (sp42) := condition297
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp42)))
private theorem fact1225 : ¬(TopologyByExample.ArcConnectedSpace (sp5)) :=
  propLogic11 _ _ fact1224 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp19)))
private theorem fact1226 : ¬(T2Space (sp5)) :=
  propLogic43 _ _ _ fact1223 fact1225 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp5)))
private theorem fact1227 : TopologyByExample.DSpace (sp5) :=
  propLogic14 _ _ fact301 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1228 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic12 _ _ fact302 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1229 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic12 _ _ fact303 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic11 _ _ fact304 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1231 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic95 _ _ _ fact305 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1232 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic12 _ _ fact306 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1233 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic12 _ _ fact307 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1234 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic12 _ _ fact308 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1235 : CompactSpace (sp5) :=
  propLogic14 _ _ fact309 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1236 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic12 _ _ fact310 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1237 : ¬(PrespectralSpace (sp5)) :=
  propLogic12 _ _ fact311 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1238 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic12 _ _ fact313 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1239 : PreconnectedSpace (sp5) :=
  propLogic7 _ _ fact1223 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp5)))
private theorem fact1240 : ¬(IndiscreteTopology (sp5)) :=
  propLogic3 _ _ fact1238 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp5)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic47 _ _ _ fact1239 fact1240 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp5)))
private theorem fact1242 : ¬(Finite (sp5)) :=
  propLogic12 _ _ fact315 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1243 : ¬(Countable (sp5)) :=
  propLogic12 _ _ fact316 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1244 : FirstCountableTopology (sp5) :=
  propLogic14 _ _ fact317 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1245 : SecondCountableTopology (sp5) :=
  propLogic14 _ _ fact318 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1246 : BaireSpace (sp5) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1247 : T0Space (sp5) :=
  propLogic14 _ _ fact320 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1248 : TopologyByExample.TDSpace (sp21) :=
  propLogic6 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1249 : Nonempty (CofiniteTopology ℕ) := by
  have h2681 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2681
  have h2680 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2681
    exact (inferInstance))
  exact h2680
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1250 : Nonempty (sp45) := by
  have h2682 : Nonempty (CofiniteTopology ℕ) := condition1249
  let : Nonempty (CofiniteTopology ℕ) := h2682
  have h2679 : Nonempty (sp45) := inferInstance
  exact h2679
private theorem fact1251 : ¬(T1Space (sp21)) :=
  have _h2683 : Nonempty (sp45) := condition1250
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1252 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2686 : Nonempty (sp45) := condition1250
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1253 : ¬(T2Space (sp21)) :=
  have _h2689 : Nonempty (sp45) := condition1250
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1254 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1255 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic19 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1256 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic19 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1257 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic18 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1258 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic25 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1259 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic19 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1260 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic19 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1261 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic19 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1262 : CompactSpace (sp21) :=
  propLogic6 _ _ fact338 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1263 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic19 _ _ fact340 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1264 : ¬(PrespectralSpace (sp21)) :=
  propLogic19 _ _ fact342 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1265 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic19 _ _ fact344 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1266 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic19 _ _ fact346 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1267 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2718 : Nonempty (sp45) := condition1250
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1268 : ¬(Finite (sp21)) :=
  propLogic19 _ _ fact348 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1269 : ¬(Countable (sp21)) :=
  propLogic19 _ _ fact350 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1270 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact352 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1271 : SecondCountableTopology (sp21) :=
  propLogic6 _ _ fact354 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1272 : BaireSpace (sp21) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1273 : T0Space (sp21) :=
  propLogic6 _ _ fact357 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1274 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic19 _ _ Shared01.fact1251 («conditional_rule.closed-extension-t-d» (X := (sp52)))
private theorem fact1275 : ¬(T1Space (sp27)) :=
  have _h2735 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1276 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2738 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1277 : ¬(T2Space (sp27)) :=
  have _h2741 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1278 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic19 _ _ Shared01.fact1245 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1279 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic19 _ _ Shared01.fact1256 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1280 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic19 _ _ Shared01.fact1249 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1281 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic18 _ _ fact72 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1282 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic25 _ _ _ fact74 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1283 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic19 _ _ fact76 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1284 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic19 _ _ fact78 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1285 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic6 _ _ Shared01.fact1244 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1286 : ¬(CompactSpace (sp27)) :=
  propLogic19 _ _ fact81 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1287 : LocallyCompactSpace (sp27) :=
  propLogic6 _ _ Shared01.fact1248 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1288 : ¬(PrespectralSpace (sp27)) :=
  propLogic19 _ _ fact84 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1289 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic19 _ _ Shared01.fact1240 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1290 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic19 _ _ fact87 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1291 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2770 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1292 : ¬(Finite (sp27)) :=
  propLogic19 _ _ fact91 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1293 : ¬(Countable (sp27)) :=
  propLogic19 _ _ fact93 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1294 : FirstCountableTopology (sp27) :=
  propLogic6 _ _ Shared01.fact1246 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1295 : SecondCountableTopology (sp27) :=
  propLogic6 _ _ fact96 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1296 : BaireSpace (sp27) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1297 : T0Space (sp27) :=
  propLogic6 _ _ Shared01.fact1252 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1298 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic12 _ _ fact418 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1299 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic12 _ _ fact423 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1300 : ¬(T1Space (sp13)) :=
  propLogic1 _ _ fact1299 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp13)))
private theorem fact1301 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic12 _ _ fact434 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1302 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic1 _ _ fact1301 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp13)))
private theorem fact1303 : TopologyByExample.PathPreconnectedSpace (sp13) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp30)))
private theorem fact1304 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp30)) :=
  have _h2799 : Nonempty (sp52) := condition419
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp52)))
private theorem fact1305 : ¬(TopologyByExample.ArcConnectedSpace (sp13)) :=
  propLogic11 _ _ fact1304 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp30)))
private theorem fact1306 : ¬(T2Space (sp13)) :=
  propLogic43 _ _ _ fact1303 fact1305 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp13)))
private theorem fact1307 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic12 _ _ fact424 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1308 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic12 _ _ fact425 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1309 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic11 _ _ fact426 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1310 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic95 _ _ _ fact427 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1311 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic12 _ _ fact428 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1312 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic12 _ _ fact429 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1313 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic14 _ _ fact430 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1314 : CompactSpace (sp13) :=
  propLogic14 _ _ fact431 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1315 : LocallyCompactSpace (sp13) :=
  propLogic14 _ _ fact432 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1316 : ¬(PrespectralSpace (sp13)) :=
  propLogic12 _ _ fact433 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1317 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic12 _ _ fact435 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1318 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic43 _ _ _ fact1315 fact1316 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp13)))
private theorem fact1319 : ¬(Finite (sp13)) :=
  propLogic12 _ _ fact437 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1320 : ¬(Countable (sp13)) :=
  propLogic12 _ _ fact438 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1321 : FirstCountableTopology (sp13) :=
  propLogic14 _ _ fact439 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1322 : SecondCountableTopology (sp13) :=
  propLogic14 _ _ fact440 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1323 : BaireSpace (sp13) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1324 : T0Space (sp13) :=
  propLogic14 _ _ fact442 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1325 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic19 _ _ fact468 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1326 : ¬(T1Space (sp55)) :=
  have _h2842 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp72)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2845 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp72)))
private theorem fact1328 : ¬(T2Space (sp55)) :=
  have _h2848 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp72)))
private theorem fact1329 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic19 _ _ fact472 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1330 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic19 _ _ fact473 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1331 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic19 _ _ fact474 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1332 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic18 _ _ fact475 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic25 _ _ _ fact476 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic19 _ _ fact477 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic19 _ _ fact478 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1336 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic19 _ _ fact479 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1337 : ¬(CompactSpace (sp55)) :=
  propLogic19 _ _ fact480 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1338 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic19 _ _ fact481 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1339 : ¬(PrespectralSpace (sp55)) :=
  propLogic19 _ _ fact482 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1340 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic6 _ _ fact483 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic19 _ _ fact484 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2877 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1343 : ¬(Finite (sp55)) :=
  propLogic19 _ _ fact486 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1344 : ¬(Countable (sp55)) :=
  propLogic19 _ _ fact487 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1345 : FirstCountableTopology (sp55) :=
  propLogic6 _ _ fact488 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1346 : SecondCountableTopology (sp55) :=
  propLogic6 _ _ fact489 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1347 : BaireSpace (sp55) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1348 : T0Space (sp55) :=
  propLogic6 _ _ fact491 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1349 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic12 _ _ fact492 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1350 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic12 _ _ fact497 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1351 : ¬(T1Space (sp34)) :=
  propLogic1 _ _ fact1350 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp34)))
private theorem fact1352 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic12 _ _ fact498 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1353 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic3 _ _ fact1352 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp34)))
private theorem fact1354 : TopologyByExample.PathPreconnectedSpace (sp34) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp57)))
private theorem fact1355 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp57)) :=
  have _h2906 : Nonempty (sp72) := condition493
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp72)))
private theorem fact1356 : ¬(TopologyByExample.ArcConnectedSpace (sp34)) :=
  propLogic11 _ _ fact1355 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp57)))
private theorem fact1357 : ¬(T2Space (sp34)) :=
  propLogic43 _ _ _ fact1354 fact1356 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp34)))
private theorem fact1358 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic12 _ _ fact499 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1359 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic11 _ _ fact500 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1360 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic95 _ _ _ fact501 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1361 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic12 _ _ fact502 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1362 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic12 _ _ fact503 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1363 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic12 _ _ fact504 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1364 : CompactSpace (sp34) :=
  propLogic14 _ _ fact505 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1365 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic12 _ _ fact506 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1366 : ¬(PrespectralSpace (sp34)) :=
  propLogic12 _ _ fact507 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1367 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic14 _ _ fact508 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1368 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic12 _ _ fact509 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1369 : PreconnectedSpace (sp34) :=
  propLogic7 _ _ fact1354 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp34)))
private theorem fact1370 : ¬(IndiscreteTopology (sp34)) :=
  propLogic3 _ _ fact1368 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp34)))
private theorem fact1371 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic47 _ _ _ fact1369 fact1370 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp34)))
private theorem fact1372 : ¬(Finite (sp34)) :=
  propLogic12 _ _ fact511 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1373 : ¬(Countable (sp34)) :=
  propLogic12 _ _ fact512 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1374 : FirstCountableTopology (sp34) :=
  propLogic14 _ _ fact513 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1375 : SecondCountableTopology (sp34) :=
  propLogic14 _ _ fact514 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1376 : BaireSpace (sp34) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1377 : T0Space (sp34) :=
  propLogic14 _ _ fact516 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact1378 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic19 _ _ fact597 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1379 : ¬(T1Space (sp14)) :=
  have _h2953 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1380 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2956 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1381 : ¬(T2Space (sp14)) :=
  have _h2959 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1382 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact602 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1383 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic19 _ _ fact603 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1384 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic19 _ _ fact604 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1385 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic18 _ _ fact605 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1386 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic25 _ _ _ fact606 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1387 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic19 _ _ fact607 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1388 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic19 _ _ fact608 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1389 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic19 _ _ fact611 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1390 : ¬(CompactSpace (sp14)) :=
  propLogic19 _ _ fact613 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1391 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic19 _ _ fact615 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1392 : ¬(PrespectralSpace (sp14)) :=
  propLogic19 _ _ fact617 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1393 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic19 _ _ fact619 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1394 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic19 _ _ fact621 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1395 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2988 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1396 : ¬(Finite (sp14)) :=
  propLogic19 _ _ fact623 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1397 : Countable (sp14) :=
  propLogic6 _ _ fact625 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1398 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact627 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1399 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact629 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1400 : BaireSpace (sp14) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1401 : T0Space (sp14) :=
  propLogic6 _ _ fact632 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1402 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic12 _ _ fact758 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1403 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1402 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1404 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic12 _ _ fact775 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1405 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact1404 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp4)))
private theorem fact1406 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp15)))
private theorem fact1407 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp15)) :=
  have _h3015 : Nonempty (sp39) := condition760
  propLogic15 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1408 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic11 _ _ fact1407 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp15)))
private theorem fact1409 : ¬(T2Space (sp4)) :=
  propLogic43 _ _ _ fact1406 fact1408 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1410 : TopologyByExample.DSpace (sp4) :=
  propLogic14 _ _ fact764 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1411 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic12 _ _ fact765 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1412 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic12 _ _ fact766 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1413 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic11 _ _ fact767 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1414 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic95 _ _ _ fact768 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1415 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic12 _ _ fact769 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1416 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic12 _ _ fact770 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1417 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic12 _ _ fact771 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1418 : CompactSpace (sp4) :=
  propLogic14 _ _ fact772 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1419 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic12 _ _ fact773 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1420 : ¬(PrespectralSpace (sp4)) :=
  propLogic12 _ _ fact774 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1421 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic12 _ _ fact776 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1422 : PreconnectedSpace (sp4) :=
  propLogic7 _ _ fact1406 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1423 : ¬(IndiscreteTopology (sp4)) :=
  propLogic3 _ _ fact1421 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic47 _ _ _ fact1422 fact1423 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1425 : ¬(Finite (sp4)) :=
  propLogic12 _ _ fact778 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1426 : Countable (sp4) :=
  propLogic14 _ _ fact779 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1427 : FirstCountableTopology (sp4) :=
  propLogic14 _ _ fact780 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1428 : SecondCountableTopology (sp4) :=
  propLogic14 _ _ fact781 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1429 : BaireSpace (sp4) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1430 : T0Space (sp4) :=
  propLogic14 _ _ fact783 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1431 : TopologyByExample.TDSpace (sp20) :=
  propLogic6 _ _ fact784 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1432 : Nonempty (sp44) := by
  have h3065 : Nonempty (CofiniteTopology ℕ) := condition1249
  let : Nonempty (CofiniteTopology ℕ) := h3065
  have h3064 : Nonempty (sp44) := inferInstance
  exact h3064
private theorem fact1433 : ¬(T1Space (sp20)) :=
  have _h3066 : Nonempty (sp44) := condition1432
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1434 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3069 : Nonempty (sp44) := condition1432
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1435 : ¬(T2Space (sp20)) :=
  have _h3072 : Nonempty (sp44) := condition1432
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1436 : TopologyByExample.DSpace (sp20) :=
  propLogic6 _ _ fact790 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1437 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic19 _ _ fact791 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1438 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic19 _ _ fact792 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1439 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic18 _ _ fact793 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1440 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic25 _ _ _ fact794 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1441 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic19 _ _ fact795 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1442 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic19 _ _ fact796 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1443 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic19 _ _ fact797 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1444 : CompactSpace (sp20) :=
  propLogic6 _ _ fact798 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1445 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic19 _ _ fact799 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1446 : ¬(PrespectralSpace (sp20)) :=
  propLogic19 _ _ fact800 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1447 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic19 _ _ fact801 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1448 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ fact802 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1449 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3101 : Nonempty (sp44) := condition1432
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1450 : ¬(Finite (sp20)) :=
  propLogic19 _ _ fact804 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1451 : Countable (sp20) :=
  propLogic6 _ _ fact805 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1452 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact806 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1453 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact807 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1454 : BaireSpace (sp20) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1455 : T0Space (sp20) :=
  propLogic6 _ _ fact809 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1456 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic19 _ _ fact890 («conditional_rule.closed-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1457 : Nonempty (sp65) := by
  have h3119 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h3119
  have h3118 : Nonempty (sp65) := inferInstance
  exact h3118
private theorem fact1458 : ¬(T1Space (sp41)) :=
  have _h3120 : Nonempty (sp65) := condition1457
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3123 : Nonempty (sp65) := condition1457
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1460 : ¬(T2Space (sp41)) :=
  have _h3126 : Nonempty (sp65) := condition1457
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1461 : TopologyByExample.DSpace (sp41) :=
  propLogic6 _ _ fact894 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1462 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic19 _ _ fact895 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1463 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic19 _ _ fact896 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic18 _ _ fact897 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1465 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic25 _ _ _ fact898 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1466 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic19 _ _ fact899 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1467 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic19 _ _ fact900 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1468 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic19 _ _ fact901 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1469 : ¬(CompactSpace (sp41)) :=
  propLogic19 _ _ fact902 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1470 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic19 _ _ fact903 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1471 : ¬(PrespectralSpace (sp41)) :=
  propLogic19 _ _ fact904 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1472 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact905 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic19 _ _ fact906 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3155 : Nonempty (sp65) := condition1457
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1475 : ¬(Finite (sp41)) :=
  propLogic19 _ _ fact908 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1476 : Countable (sp41) :=
  propLogic6 _ _ fact909 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1477 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact910 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1478 : SecondCountableTopology (sp41) :=
  propLogic6 _ _ fact911 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1479 : BaireSpace (sp41) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1480 : T0Space (sp41) :=
  propLogic6 _ _ fact913 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1481 : TopologyByExample.TDSpace (sp67) :=
  propLogic6 _ _ fact938 («conditional_rule.closed-extension-t-d» (X := (sp77)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1482 : Nonempty (sp77) := by
  have h3173 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h3173
  have h3172 : Nonempty (sp77) := inferInstance
  exact h3172
private theorem fact1483 : ¬(T1Space (sp67)) :=
  have _h3174 : Nonempty (sp77) := condition1482
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp77)))
private theorem fact1484 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3177 : Nonempty (sp77) := condition1482
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp77)))
private theorem fact1485 : ¬(T2Space (sp67)) :=
  have _h3180 : Nonempty (sp77) := condition1482
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp77)))
private theorem fact1486 : TopologyByExample.DSpace (sp67) :=
  propLogic6 _ _ fact942 («conditional_rule.closed-extension-d-space» (X := (sp77)))
private theorem fact1487 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic19 _ _ fact943 («conditional_rule.closed-extension-well-filtered» (X := (sp77)))
private theorem fact1488 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic19 _ _ fact944 («conditional_rule.closed-extension-sober» (X := (sp77)))
private theorem fact1489 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic18 _ _ fact945 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp77)))
private theorem fact1490 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic25 _ _ _ fact946 («conditional_rule.closed-extension-scott» (X := (sp77)))
private theorem fact1491 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic19 _ _ fact947 («conditional_rule.closed-extension-b-space» (X := (sp77)))
private theorem fact1492 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic19 _ _ fact948 («conditional_rule.closed-extension-c-space» (X := (sp77)))
private theorem fact1493 : ¬(TopologyByExample.CoreCompactSpace (sp67)) :=
  propLogic19 _ _ fact949 («conditional_rule.closed-extension-core-compact» (X := (sp77)))
private theorem fact1494 : ¬(CompactSpace (sp67)) :=
  propLogic19 _ _ fact950 («conditional_rule.closed-extension-compact» (X := (sp77)))
private theorem fact1495 : ¬(LocallyCompactSpace (sp67)) :=
  propLogic19 _ _ fact951 («conditional_rule.closed-extension-locally-compact» (X := (sp77)))
private theorem fact1496 : ¬(PrespectralSpace (sp67)) :=
  propLogic19 _ _ fact952 («conditional_rule.closed-extension-compact-open-basis» (X := (sp77)))
private theorem fact1497 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic6 _ _ fact953 («conditional_rule.closed-extension-coherent» (X := (sp77)))
private theorem fact1498 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic19 _ _ fact954 («conditional_rule.closed-extension-noetherian» (X := (sp77)))
private theorem fact1499 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3209 : Nonempty (sp77) := condition1482
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp77)))
private theorem fact1500 : ¬(Finite (sp67)) :=
  propLogic19 _ _ fact956 («conditional_rule.closed-extension-finite» (X := (sp77)))
private theorem fact1501 : Countable (sp67) :=
  propLogic6 _ _ fact957 («conditional_rule.closed-extension-countable» (X := (sp77)))
private theorem fact1502 : FirstCountableTopology (sp67) :=
  propLogic6 _ _ fact958 («conditional_rule.closed-extension-first-countable» (X := (sp77)))
private theorem fact1503 : SecondCountableTopology (sp67) :=
  propLogic6 _ _ fact959 («conditional_rule.closed-extension-second-countable» (X := (sp77)))
private theorem fact1504 : BaireSpace (sp67) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp77)))
private theorem fact1505 : T0Space (sp67) :=
  propLogic6 _ _ fact961 («conditional_rule.closed-extension-t0» (X := (sp77)))
private theorem fact1506 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic19 _ _ fact1037 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1507 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3229 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1508 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3228 : Nonempty (CofiniteTopology ℕ) := condition1249
  let : Nonempty (CofiniteTopology ℕ) := h3228
  have h3230 : Nonempty TopologyByExample.NatTopScottSpace := condition1507
  let : Nonempty TopologyByExample.NatTopScottSpace := h3230
  have h3227 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1509 : Nonempty (sp43) := by
  have h3231 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1508
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3231
  have h3226 : Nonempty (sp43) := inferInstance
  exact h3226
private theorem fact1510 : ¬(T1Space (sp18)) :=
  have _h3232 : Nonempty (sp43) := condition1509
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1511 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3235 : Nonempty (sp43) := condition1509
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1512 : ¬(T2Space (sp18)) :=
  have _h3238 : Nonempty (sp43) := condition1509
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1513 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ fact1042 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1514 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic19 _ _ fact1043 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1515 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic19 _ _ fact1044 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1516 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic18 _ _ fact1045 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1517 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic25 _ _ _ fact1046 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1518 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic19 _ _ fact1047 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1519 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic19 _ _ fact1048 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1520 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic19 _ _ fact1049 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1521 : CompactSpace (sp18) :=
  propLogic6 _ _ fact1050 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1522 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic19 _ _ fact1051 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1523 : ¬(PrespectralSpace (sp18)) :=
  propLogic19 _ _ fact1052 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1524 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic6 _ _ fact1053 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1525 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic19 _ _ fact1054 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1526 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3267 : Nonempty (sp43) := condition1509
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1527 : ¬(Finite (sp18)) :=
  propLogic19 _ _ fact1056 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1528 : Countable (sp18) :=
  propLogic6 _ _ fact1057 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1529 : FirstCountableTopology (sp18) :=
  propLogic6 _ _ fact1058 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1530 : SecondCountableTopology (sp18) :=
  propLogic6 _ _ fact1059 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1531 : BaireSpace (sp18) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1532 : T0Space (sp18) :=
  propLogic6 _ _ fact1061 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1533 : TopologyByExample.TDSpace (sp46) :=
  propLogic6 _ _ fact1062 («conditional_rule.closed-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1534 : Nonempty (sp70) := by
  have h3285 : Nonempty (CofiniteTopology ℕ) := condition1249
  let : Nonempty (CofiniteTopology ℕ) := h3285
  have h3284 : Nonempty (sp70) := inferInstance
  exact h3284
private theorem fact1535 : ¬(T1Space (sp46)) :=
  have _h3286 : Nonempty (sp70) := condition1534
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1536 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h3289 : Nonempty (sp70) := condition1534
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1537 : ¬(T2Space (sp46)) :=
  have _h3292 : Nonempty (sp70) := condition1534
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1538 : TopologyByExample.DSpace (sp46) :=
  propLogic6 _ _ fact1067 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1539 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic19 _ _ fact1068 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1540 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic19 _ _ fact1069 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1541 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic18 _ _ fact1070 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1542 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic25 _ _ _ fact1071 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1543 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic19 _ _ fact1072 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1544 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic19 _ _ fact1073 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1545 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic19 _ _ fact1074 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1546 : CompactSpace (sp46) :=
  propLogic6 _ _ fact1075 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1547 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic19 _ _ fact1076 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1548 : ¬(PrespectralSpace (sp46)) :=
  propLogic19 _ _ fact1077 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1549 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic6 _ _ fact1078 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1550 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic19 _ _ fact1079 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1551 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h3321 : Nonempty (sp70) := condition1534
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1552 : ¬(Finite (sp46)) :=
  propLogic19 _ _ fact1081 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1553 : Countable (sp46) :=
  propLogic6 _ _ fact1082 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1554 : FirstCountableTopology (sp46) :=
  propLogic6 _ _ fact1083 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1555 : SecondCountableTopology (sp46) :=
  propLogic6 _ _ fact1084 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1556 : BaireSpace (sp46) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1557 : T0Space (sp46) :=
  propLogic6 _ _ fact1086 («conditional_rule.closed-extension-t0» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1558 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h3337 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h3337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1559 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3340 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3341 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3340
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3341
  have h3339 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3340
    let h_nonempty := h3341
    exact (inferInstance))
  exact h3339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1560 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3338 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h3338
  have h3342 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3342
  have h3336 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1561 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3344 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3344
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3343 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic105 _ _ _ Shared02.fact636 («conditional_rule.product-kc-space-factors» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1563 : ¬(T2Space (sp16)) :=
  have _h3348 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3349 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared02.fact643 («conditional_rule.product-t2» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1564 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3353 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3354 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic79 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1565 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  have _h3356 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3357 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic33 _ _ _ _ _ fact1564 («conditional_rule.product-well-filtered-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1566 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3362 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic22 _ _ _ Shared03.fact442 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1567 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  have _h3364 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3365 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1566 («conditional_rule.product-sober» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1568 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3369 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3370 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic22 _ _ _ Shared03.fact373 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1569 : ¬(AlexandrovDiscrete (sp16)) :=
  have _h3372 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3373 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1568 («conditional_rule.product-alexandrov» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1570 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3377 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3378 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic79 _ _ _ _ _ Shared03.fact434 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1571 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  have _h3380 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3381 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic33 _ _ _ _ _ fact1570 («conditional_rule.product-scott-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1572 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3385 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3386 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic22 _ _ _ Shared03.fact379 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1573 : ¬(TopologyByExample.BSpace (sp16)) :=
  have _h3388 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3389 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1572 («conditional_rule.product-b-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1574 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3393 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3394 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic22 _ _ _ Shared03.fact378 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1575 : ¬(TopologyByExample.CSpace (sp16)) :=
  have _h3396 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3397 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1574 («conditional_rule.product-c-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1576 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ _ Shared03.fact11 Shared03.fact1216 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1577 : LocallyCompactSpace (sp16) :=
  propLogic30 _ _ _ fact1576 Shared03.fact898 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1578 : ¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3405 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3406 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic17 _ _ _ Shared03.fact1223 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1579 : ¬(PrespectralSpace (sp16)) :=
  have _h3408 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3409 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1578 («conditional_rule.product-compact-open-basis» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1580 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  have _h3412 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3413 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic59 _ _ _ _ _ Shared03.fact907 («conditional_rule.product-coherent-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1581 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  have _h3416 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3417 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared03.fact920 («conditional_rule.product-noetherian» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1582 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3420 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3421 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared02.fact646 («conditional_rule.product-zero-dimensional» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1583 : ¬(Finite (sp16)) :=
  have _h3424 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3425 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared02.fact634 («conditional_rule.product-finite» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1584 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3429 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic11 _ _ Shared03.fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1585 : ¬(FirstCountableTopology (sp16)) :=
  have _h3431 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic11 _ _ fact1584 («conditional_rule.product-first-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1586 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3435 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic11 _ _ Shared03.fact438 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1587 : ¬(SecondCountableTopology (sp16)) :=
  have _h3437 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic11 _ _ fact1586 («conditional_rule.product-second-countable-first-factor» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1588 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3441 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition1558
  have _h3442 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic106 _ _ _ _ _ _ _ Shared03.fact30 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1589 : ¬(BaireSpace (sp16)) :=
  have _h3444 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1560
  have _h3445 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic58 _ _ _ _ _ _ _ fact1588 («conditional_rule.product-baire-transfers» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1590 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h3449 : Nonempty (CofiniteTopology ℕ) := condition1249
  let : Nonempty (CofiniteTopology ℕ) := h3449
  have h3450 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3450
  have h3448 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h3448
private theorem fact1591 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3451 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3452 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic105 _ _ _ Shared02.fact636 («conditional_rule.product-kc-space-factors» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1592 : ¬(T2Space (sp33)) :=
  have _h3455 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3456 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared02.fact643 («conditional_rule.product-t2» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1593 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3460 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3461 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic33 _ _ _ _ _ Shared03.fact44 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1594 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  have _h3463 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3464 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic33 _ _ _ _ _ fact1593 («conditional_rule.product-well-filtered-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1595 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3468 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3469 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1596 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  have _h3471 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3472 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1595 («conditional_rule.product-sober» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1597 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3476 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3477 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1598 : ¬(AlexandrovDiscrete (sp33)) :=
  have _h3479 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3480 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1597 («conditional_rule.product-alexandrov» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1599 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3484 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3485 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic33 _ _ _ _ _ Shared03.fact955 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1600 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  have _h3487 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3488 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic33 _ _ _ _ _ fact1599 («conditional_rule.product-scott-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1601 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3492 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3493 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp33)) :=
  have _h3495 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3496 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1601 («conditional_rule.product-b-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1603 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3500 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3501 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1604 : ¬(TopologyByExample.CSpace (sp33)) :=
  have _h3503 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3504 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1603 («conditional_rule.product-c-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1605 : LocallyCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ Shared03.fact59 Shared03.fact1216 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1606 : LocallyCompactSpace (sp33) :=
  propLogic30 _ _ _ fact1605 Shared03.fact898 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1607 : ¬(PrespectralSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3512 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3513 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic32 _ _ _ Shared03.fact1223 («conditional_rule.product-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1608 : ¬(PrespectralSpace (sp33)) :=
  have _h3515 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3516 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic28 _ _ _ fact1607 («conditional_rule.product-compact-open-basis» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1609 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  have _h3519 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3520 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic59 _ _ _ _ _ Shared03.fact907 («conditional_rule.product-coherent-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1610 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  have _h3523 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3524 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared03.fact920 («conditional_rule.product-noetherian» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1611 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3527 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared02.fact646 («conditional_rule.product-zero-dimensional» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1612 : ¬(Finite (sp33)) :=
  have _h3531 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3532 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic32 _ _ _ Shared02.fact634 («conditional_rule.product-finite» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1613 : ¬(BaireSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h3536 : Nonempty (CofiniteTopology ℕ) := condition1249
  have _h3537 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1559
  propLogic58 _ _ _ _ _ _ _ Shared03.fact940 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(BaireSpace (sp33)) :=
  have _h3539 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1590
  have _h3540 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1561
  propLogic58 _ _ _ _ _ _ _ fact1613 («conditional_rule.product-baire-transfers» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1615 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1616 : ¬(T2Space (sp31)) :=
  propLogic28 _ _ _ Shared01.fact261 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1617 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact262 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1618 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1619 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic28 _ _ _ Shared01.fact225 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1620 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic32 _ _ _ Shared01.fact1320 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1621 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact226 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1622 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic32 _ _ _ Shared01.fact1296 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1623 : LocallyCompactSpace (sp31) :=
  propLogic83 _ _ _ Shared01.fact250 Shared03.fact1267 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1624 : ¬(PrespectralSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1625 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic32 _ _ _ Shared03.fact1261 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1626 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact252 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1627 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic28 _ _ _ Shared01.fact263 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1628 : ¬(Finite (sp31)) :=
  propLogic28 _ _ _ Shared01.fact244 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1629 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact1231 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1630 : ¬(T1Space (sp48)) :=
  propLogic17 _ _ _ Shared02.fact1296 («conditional_rule.sum-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1631 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact1279 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1632 : ¬(T2Space (sp48)) :=
  propLogic22 _ _ _ Shared03.fact32 («conditional_rule.sum-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1633 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact1225 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1634 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact18 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1635 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1636 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic22 _ _ _ Shared03.fact373 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1637 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact434 («conditional_rule.sum-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1638 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact379 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1639 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact378 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1640 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic87 _ _ _ Shared03.fact12 Shared03.fact1217 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1641 : CompactSpace (sp48) :=
  propLogic87 _ _ _ Shared03.fact29 Shared03.fact1212 («conditional_rule.sum-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1642 : LocallyCompactSpace (sp48) :=
  propLogic87 _ _ _ Shared03.fact11 Shared03.fact1216 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1643 : ¬(PrespectralSpace (sp48)) :=
  propLogic17 _ _ _ Shared03.fact1223 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1644 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic87 _ _ _ Shared02.fact6 Shared02.fact1286 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1645 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic17 _ _ _ Shared02.fact1292 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1646 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1647 : ¬(Finite (sp48)) :=
  propLogic22 _ _ _ Shared03.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1648 : Countable (sp48) :=
  propLogic87 _ _ _ Shared03.fact3 Shared03.fact1220 («conditional_rule.sum-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1649 : ¬(FirstCountableTopology (sp48)) :=
  propLogic22 _ _ _ Shared03.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1650 : ¬(SecondCountableTopology (sp48)) :=
  propLogic22 _ _ _ Shared03.fact438 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1651 : ¬(BaireSpace (sp48)) :=
  propLogic22 _ _ _ Shared03.fact30 («conditional_rule.sum-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1652 : T0Space (sp48) :=
  propLogic87 _ _ _ Shared03.fact26 Shared03.fact1234 («conditional_rule.sum-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1653 : ¬(TopologyByExample.TDSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact1231 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1654 : ¬(T1Space (sp69)) :=
  propLogic32 _ _ _ Shared02.fact1296 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1655 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1656 : ¬(T2Space (sp69)) :=
  propLogic28 _ _ _ Shared03.fact38 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1657 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact1225 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1658 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact44 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1659 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact353 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1660 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic28 _ _ _ Shared03.fact933 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1661 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact955 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1662 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact936 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1663 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact935 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1664 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact60 Shared03.fact1217 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1665 : CompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact54 Shared03.fact1212 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1666 : LocallyCompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact59 Shared03.fact1216 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1667 : ¬(PrespectralSpace (sp69)) :=
  propLogic32 _ _ _ Shared03.fact1223 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1668 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic83 _ _ _ Shared02.fact771 Shared02.fact1286 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1669 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic32 _ _ _ Shared02.fact1292 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1670 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact960 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1671 : ¬(Finite (sp69)) :=
  propLogic28 _ _ _ Shared03.fact950 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1672 : Countable (sp69) :=
  propLogic83 _ _ _ Shared03.fact62 Shared03.fact1220 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1673 : FirstCountableTopology (sp69) :=
  propLogic83 _ _ _ Shared03.fact51 Shared03.fact1325 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1674 : SecondCountableTopology (sp69) :=
  propLogic83 _ _ _ Shared03.fact50 Shared03.fact1324 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1675 : ¬(BaireSpace (sp69)) :=
  propLogic28 _ _ _ Shared03.fact940 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1676 : T0Space (sp69) :=
  propLogic83 _ _ _ Shared03.fact72 Shared03.fact1234 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1677 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact1231 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1678 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic28 _ _ _ fact1677 («conditional_rule.sum-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1679 : ¬(T1Space (sp23)) :=
  propLogic32 _ _ _ Shared03.fact1007 («conditional_rule.sum-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1680 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic32 _ _ _ Shared02.fact1111 («conditional_rule.sum-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1681 : ¬(T2Space (sp23)) :=
  propLogic32 _ _ _ Shared02.fact1127 («conditional_rule.sum-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1682 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic32 _ _ _ Shared03.fact224 («conditional_rule.sum-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1683 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic32 _ _ _ Shared03.fact248 («conditional_rule.sum-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1684 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic32 _ _ _ Shared03.fact249 («conditional_rule.sum-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1685 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact1230 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1686 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic28 _ _ _ fact1685 («conditional_rule.sum-alexandrov» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1687 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic28 _ _ _ fact1687 («conditional_rule.sum-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1689 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact1224 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1690 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic28 _ _ _ fact1689 («conditional_rule.sum-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1691 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact464 Shared03.fact1215 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1692 : TopologyByExample.CSpace (sp23) :=
  propLogic83 _ _ _ fact1691 Shared03.fact1419 («conditional_rule.sum-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1693 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact475 Shared03.fact1217 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1694 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic83 _ _ _ fact1693 Shared03.fact215 («conditional_rule.sum-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1695 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact466 Shared03.fact1212 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1696 : CompactSpace (sp23) :=
  propLogic83 _ _ _ fact1695 Shared03.fact397 («conditional_rule.sum-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1697 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact474 Shared03.fact1216 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1698 : LocallyCompactSpace (sp23) :=
  propLogic83 _ _ _ fact1697 Shared03.fact214 («conditional_rule.sum-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1699 : ¬(PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic17 _ _ _ Shared03.fact1223 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1700 : ¬(PrespectralSpace (sp23)) :=
  propLogic28 _ _ _ fact1699 («conditional_rule.sum-compact-open-basis» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1701 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact465 Shared02.fact1286 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1702 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic83 _ _ _ fact1701 Shared03.fact1421 («conditional_rule.sum-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ _ Shared03.fact470 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1704 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic28 _ _ _ fact1703 («conditional_rule.sum-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1705 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic32 _ _ _ Shared02.fact1131 («conditional_rule.sum-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1706 : ¬(Finite (sp23)) :=
  propLogic32 _ _ _ Shared02.fact1108 («conditional_rule.sum-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1707 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact478 Shared03.fact1220 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1708 : Countable (sp23) :=
  propLogic83 _ _ _ fact1707 Shared03.fact243 («conditional_rule.sum-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1709 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact482 Shared03.fact1325 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1710 : FirstCountableTopology (sp23) :=
  propLogic83 _ _ _ fact1709 Shared03.fact232 («conditional_rule.sum-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1711 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact477 Shared03.fact1324 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1712 : SecondCountableTopology (sp23) :=
  propLogic83 _ _ _ fact1711 Shared03.fact244 («conditional_rule.sum-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1713 : ¬(BaireSpace (sp23)) :=
  propLogic32 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1714 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic87 _ _ _ Shared03.fact476 Shared03.fact1234 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1715 : T0Space (sp23) :=
  propLogic83 _ _ _ fact1714 Shared03.fact247 («conditional_rule.sum-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact1716 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic22 _ _ _ Shared03.fact1331 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1717 : ¬(T1Space (sp25)) :=
  propLogic22 _ _ _ Shared03.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1718 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact249 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1719 : ¬(T2Space (sp25)) :=
  propLogic22 _ _ _ Shared01.fact261 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1720 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic22 _ _ _ Shared03.fact1322 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1721 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact262 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1722 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1723 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic22 _ _ _ Shared01.fact225 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1724 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic17 _ _ _ Shared03.fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1725 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact226 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1726 : TopologyByExample.CSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic6 _ _ Shared03.fact1215 («conditional_rule.closed-extension-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
private theorem fact1727 : TopologyByExample.CSpace (sp25) :=
  propLogic87 _ _ _ fact1726 Shared03.fact464 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1728 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic87 _ _ _ Shared03.fact1318 Shared03.fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1729 : CompactSpace (sp25) :=
  propLogic87 _ _ _ Shared03.fact1316 Shared03.fact466 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1730 : LocallyCompactSpace (sp25) :=
  propLogic87 _ _ _ Shared01.fact250 Shared03.fact474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1731 : ¬(PrespectralSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact232 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1732 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic87 _ _ _ Shared01.fact229 Shared03.fact465 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1733 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact252 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1734 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic22 _ _ _ Shared01.fact263 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1735 : ¬(Finite (sp25)) :=
  propLogic22 _ _ _ Shared01.fact244 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1736 : Countable (sp25) :=
  propLogic87 _ _ _ Shared03.fact1320 Shared03.fact478 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1737 : FirstCountableTopology (sp25) :=
  propLogic87 _ _ _ Shared03.fact1326 Shared03.fact482 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1738 : SecondCountableTopology (sp25) :=
  propLogic87 _ _ _ Shared03.fact1329 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1739 : BaireSpace (sp25) :=
  propLogic87 _ _ _ Shared03.fact1313 Shared03.fact463 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1740 : T0Space (sp25) :=
  propLogic87 _ _ _ Shared03.fact1333 Shared03.fact476 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1741 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact336 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1742 : ¬(T2Space (sp0)) :=
  propLogic22 _ _ _ Shared01.fact376 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1743 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact380 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1744 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1745 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic22 _ _ _ Shared01.fact268 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1746 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact351 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1747 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact275 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1748 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact280 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1749 : ¬(CompactSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1750 : LocallyCompactSpace (sp0) :=
  propLogic87 _ _ _ Shared01.fact341 fact1623 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1751 : ¬(PrespectralSpace (sp0)) :=
  propLogic17 _ _ _ fact1624 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1752 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact287 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1753 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact346 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1754 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic22 _ _ _ Shared01.fact381 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1755 : ¬(Finite (sp0)) :=
  propLogic22 _ _ _ Shared01.fact328 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1756 : ¬(FirstCountableTopology (sp0)) :=
  propLogic22 _ _ _ Shared01.fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1757 : ¬(SecondCountableTopology (sp0)) :=
  propLogic22 _ _ _ Shared01.fact356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := (sp31)))
private theorem fact1758 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1759 : ¬(T2Space (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1760 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic28 _ _ _ fact1617 («conditional_rule.sum-well-filtered» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1761 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic28 _ _ _ fact1618 («conditional_rule.sum-sober» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1762 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic28 _ _ _ fact1619 («conditional_rule.sum-alexandrov» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1763 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic28 _ _ _ fact1620 («conditional_rule.sum-scott» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1764 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic28 _ _ _ fact1621 («conditional_rule.sum-b-space» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1765 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic28 _ _ _ fact1622 («conditional_rule.sum-c-space» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1766 : ¬(CompactSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1767 : LocallyCompactSpace (sp12) :=
  propLogic83 _ _ _ fact1623 Shared03.fact1031 («conditional_rule.sum-locally-compact» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1768 : ¬(PrespectralSpace (sp12)) :=
  propLogic28 _ _ _ fact1624 («conditional_rule.sum-compact-open-basis» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1769 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic28 _ _ _ fact1625 («conditional_rule.sum-coherent» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1770 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1771 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1772 : ¬(Finite (sp12)) :=
  propLogic32 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (sp31)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1773 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact425 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1774 : ¬(T2Space (sp1)) :=
  propLogic22 _ _ _ Shared03.fact456 («conditional_rule.sum-t2» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1775 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact459 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1776 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact445 («conditional_rule.sum-sober» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1777 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic22 _ _ _ Shared03.fact377 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1778 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1779 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact382 («conditional_rule.sum-b-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1780 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact386 («conditional_rule.sum-c-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1781 : LocallyCompactSpace (sp1) :=
  propLogic87 _ _ _ Shared03.fact429 fact1623 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1782 : ¬(PrespectralSpace (sp1)) :=
  propLogic17 _ _ _ fact1624 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1783 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact391 («conditional_rule.sum-coherent» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1784 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact433 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1785 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic22 _ _ _ Shared03.fact460 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1786 : ¬(Finite (sp1)) :=
  propLogic22 _ _ _ Shared03.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1787 : ¬(FirstCountableTopology (sp1)) :=
  propLogic22 _ _ _ Shared03.fact422 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1788 : ¬(SecondCountableTopology (sp1)) :=
  propLogic22 _ _ _ Shared03.fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := (sp31)))
private theorem fact1789 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic28 _ _ _ fact1678 («conditional_rule.sum-t-d» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1790 : ¬(T1Space (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1067 («conditional_rule.sum-t1» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1791 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1048 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1792 : ¬(T2Space (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1072 («conditional_rule.sum-t2» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1793 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic28 _ _ _ fact1682 («conditional_rule.sum-d-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1794 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic28 _ _ _ fact1683 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1795 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic28 _ _ _ fact1684 («conditional_rule.sum-sober» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1796 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic28 _ _ _ fact1686 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1797 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic28 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1798 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic28 _ _ _ fact1690 («conditional_rule.sum-b-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1799 : TopologyByExample.CSpace (sp2) :=
  propLogic83 _ _ _ fact1692 Shared03.fact1022 («conditional_rule.sum-c-space» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1800 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic83 _ _ _ fact1694 Shared03.fact1033 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1801 : ¬(CompactSpace (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1027 («conditional_rule.sum-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1802 : LocallyCompactSpace (sp2) :=
  propLogic83 _ _ _ fact1698 Shared03.fact1049 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1803 : ¬(PrespectralSpace (sp2)) :=
  propLogic28 _ _ _ fact1700 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1804 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1023 («conditional_rule.sum-coherent» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1805 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1051 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1806 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1075 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1807 : ¬(Finite (sp2)) :=
  propLogic32 _ _ _ Shared03.fact1040 («conditional_rule.sum-finite» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1808 : Countable (sp2) :=
  propLogic83 _ _ _ fact1708 Shared03.fact1036 («conditional_rule.sum-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1809 : FirstCountableTopology (sp2) :=
  propLogic83 _ _ _ fact1710 Shared03.fact1042 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1810 : SecondCountableTopology (sp2) :=
  propLogic83 _ _ _ fact1712 Shared03.fact1055 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1811 : ¬(BaireSpace (sp2)) :=
  propLogic28 _ _ _ fact1713 («conditional_rule.sum-baire» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1812 : T0Space (sp2) :=
  propLogic83 _ _ _ fact1715 Shared03.fact1062 («conditional_rule.sum-t0» (X := (sp23)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1813 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic28 _ _ _ fact1716 («conditional_rule.sum-t-d» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1814 : ¬(T1Space (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1067 («conditional_rule.sum-t1» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1815 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1048 («conditional_rule.sum-kc-space» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1816 : ¬(T2Space (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1072 («conditional_rule.sum-t2» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1817 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic28 _ _ _ fact1720 («conditional_rule.sum-d-space» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1818 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic28 _ _ _ fact1721 («conditional_rule.sum-well-filtered» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1819 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic28 _ _ _ fact1722 («conditional_rule.sum-sober» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1820 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic28 _ _ _ fact1723 («conditional_rule.sum-alexandrov» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1821 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic28 _ _ _ fact1724 («conditional_rule.sum-scott» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1822 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic28 _ _ _ fact1725 («conditional_rule.sum-b-space» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1823 : TopologyByExample.CSpace (sp3) :=
  propLogic83 _ _ _ fact1727 Shared03.fact1022 («conditional_rule.sum-c-space» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1824 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic83 _ _ _ fact1728 Shared03.fact1033 («conditional_rule.sum-core-compact» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1825 : ¬(CompactSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1027 («conditional_rule.sum-compact» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1826 : LocallyCompactSpace (sp3) :=
  propLogic83 _ _ _ fact1730 Shared03.fact1049 («conditional_rule.sum-locally-compact» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1827 : ¬(PrespectralSpace (sp3)) :=
  propLogic28 _ _ _ fact1731 («conditional_rule.sum-compact-open-basis» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1828 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1023 («conditional_rule.sum-coherent» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1829 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1051 («conditional_rule.sum-noetherian» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1830 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1075 («conditional_rule.sum-zero-dimensional» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1831 : ¬(Finite (sp3)) :=
  propLogic32 _ _ _ Shared03.fact1040 («conditional_rule.sum-finite» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1832 : Countable (sp3) :=
  propLogic83 _ _ _ fact1736 Shared03.fact1036 («conditional_rule.sum-countable» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1833 : FirstCountableTopology (sp3) :=
  propLogic83 _ _ _ fact1737 Shared03.fact1042 («conditional_rule.sum-first-countable» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1834 : SecondCountableTopology (sp3) :=
  propLogic83 _ _ _ fact1738 Shared03.fact1055 («conditional_rule.sum-second-countable» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1835 : BaireSpace (sp3) :=
  propLogic83 _ _ _ fact1739 Shared03.fact1018 («conditional_rule.sum-baire» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1836 : T0Space (sp3) :=
  propLogic83 _ _ _ fact1740 Shared03.fact1062 («conditional_rule.sum-t0» (X := (sp25)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1837 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic28 _ _ _ fact1678 («conditional_rule.sum-t-d» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1838 : ¬(T1Space (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1839 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1840 : ¬(T2Space (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1841 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic28 _ _ _ fact1682 («conditional_rule.sum-d-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1842 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic28 _ _ _ fact1683 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1843 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic28 _ _ _ fact1684 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1844 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic28 _ _ _ fact1686 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1845 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic28 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1846 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic28 _ _ _ fact1690 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1847 : TopologyByExample.CSpace (sp6) :=
  propLogic83 _ _ _ fact1692 Shared03.fact1021 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1848 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic83 _ _ _ fact1694 Shared03.fact1032 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1849 : ¬(CompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1850 : LocallyCompactSpace (sp6) :=
  propLogic83 _ _ _ fact1698 Shared03.fact1031 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1851 : ¬(PrespectralSpace (sp6)) :=
  propLogic28 _ _ _ fact1700 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1852 : TopologyByExample.CoherentSpace (sp6) :=
  propLogic83 _ _ _ fact1702 Shared03.fact1360 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1853 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1854 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1855 : ¬(Finite (sp6)) :=
  propLogic32 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1856 : Countable (sp6) :=
  propLogic83 _ _ _ fact1708 Shared03.fact1034 («conditional_rule.sum-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1857 : FirstCountableTopology (sp6) :=
  propLogic83 _ _ _ fact1710 Shared03.fact1041 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1858 : SecondCountableTopology (sp6) :=
  propLogic83 _ _ _ fact1712 Shared03.fact1053 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1859 : ¬(BaireSpace (sp6)) :=
  propLogic28 _ _ _ fact1713 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1860 : T0Space (sp6) :=
  propLogic83 _ _ _ fact1715 Shared03.fact1056 («conditional_rule.sum-t0» (X := (sp23)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1861 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic28 _ _ _ fact1716 («conditional_rule.sum-t-d» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1862 : ¬(T1Space (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1066 («conditional_rule.sum-t1» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1863 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1047 («conditional_rule.sum-kc-space» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1864 : ¬(T2Space (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1071 («conditional_rule.sum-t2» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1865 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic28 _ _ _ fact1720 («conditional_rule.sum-d-space» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1866 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ _ fact1721 («conditional_rule.sum-well-filtered» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1867 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ _ fact1722 («conditional_rule.sum-sober» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1868 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic28 _ _ _ fact1723 («conditional_rule.sum-alexandrov» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1869 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic28 _ _ _ fact1724 («conditional_rule.sum-scott» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1870 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic28 _ _ _ fact1725 («conditional_rule.sum-b-space» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1871 : TopologyByExample.CSpace (sp8) :=
  propLogic83 _ _ _ fact1727 Shared03.fact1021 («conditional_rule.sum-c-space» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1872 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic83 _ _ _ fact1728 Shared03.fact1032 («conditional_rule.sum-core-compact» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1873 : ¬(CompactSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1026 («conditional_rule.sum-compact» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1874 : LocallyCompactSpace (sp8) :=
  propLogic83 _ _ _ fact1730 Shared03.fact1031 («conditional_rule.sum-locally-compact» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1875 : ¬(PrespectralSpace (sp8)) :=
  propLogic28 _ _ _ fact1731 («conditional_rule.sum-compact-open-basis» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1876 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic83 _ _ _ fact1732 Shared03.fact1360 («conditional_rule.sum-coherent» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1877 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1050 («conditional_rule.sum-noetherian» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1878 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1046 («conditional_rule.sum-zero-dimensional» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1879 : ¬(Finite (sp8)) :=
  propLogic32 _ _ _ Shared03.fact1039 («conditional_rule.sum-finite» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1880 : Countable (sp8) :=
  propLogic83 _ _ _ fact1736 Shared03.fact1034 («conditional_rule.sum-countable» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1881 : FirstCountableTopology (sp8) :=
  propLogic83 _ _ _ fact1737 Shared03.fact1041 («conditional_rule.sum-first-countable» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1882 : SecondCountableTopology (sp8) :=
  propLogic83 _ _ _ fact1738 Shared03.fact1053 («conditional_rule.sum-second-countable» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1883 : BaireSpace (sp8) :=
  propLogic83 _ _ _ fact1739 Shared03.fact1016 («conditional_rule.sum-baire» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1884 : T0Space (sp8) :=
  propLogic83 _ _ _ fact1740 Shared03.fact1056 («conditional_rule.sum-t0» (X := (sp25)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1885 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic28 _ _ _ fact1678 («conditional_rule.sum-t-d» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1886 : ¬(T1Space (sp7)) :=
  propLogic32 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1887 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1888 : ¬(T2Space (sp7)) :=
  propLogic32 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1889 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ _ fact1682 («conditional_rule.sum-d-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1890 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ _ fact1683 («conditional_rule.sum-well-filtered» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1891 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ _ fact1684 («conditional_rule.sum-sober» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1892 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic28 _ _ _ fact1686 («conditional_rule.sum-alexandrov» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1893 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic28 _ _ _ fact1688 («conditional_rule.sum-scott» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1894 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic28 _ _ _ fact1690 («conditional_rule.sum-b-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1895 : TopologyByExample.CSpace (sp7) :=
  propLogic83 _ _ _ fact1692 Shared03.fact1133 («conditional_rule.sum-c-space» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1896 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic83 _ _ _ fact1694 Shared03.fact403 («conditional_rule.sum-core-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1897 : CompactSpace (sp7) :=
  propLogic83 _ _ _ fact1696 Shared03.fact392 («conditional_rule.sum-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1898 : LocallyCompactSpace (sp7) :=
  propLogic83 _ _ _ fact1698 Shared03.fact402 («conditional_rule.sum-locally-compact» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1899 : ¬(PrespectralSpace (sp7)) :=
  propLogic28 _ _ _ fact1700 («conditional_rule.sum-compact-open-basis» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1900 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact387 («conditional_rule.sum-coherent» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1901 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact430 («conditional_rule.sum-noetherian» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1902 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic32 _ _ _ Shared03.fact1184 («conditional_rule.sum-zero-dimensional» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1903 : ¬(Finite (sp7)) :=
  propLogic32 _ _ _ Shared03.fact1173 («conditional_rule.sum-finite» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1904 : Countable (sp7) :=
  propLogic83 _ _ _ fact1708 Shared03.fact408 («conditional_rule.sum-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1905 : FirstCountableTopology (sp7) :=
  propLogic83 _ _ _ fact1710 Shared03.fact1152 («conditional_rule.sum-first-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1906 : SecondCountableTopology (sp7) :=
  propLogic83 _ _ _ fact1712 Shared03.fact1703 («conditional_rule.sum-second-countable» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1907 : ¬(BaireSpace (sp7)) :=
  propLogic28 _ _ _ fact1713 («conditional_rule.sum-baire» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1908 : T0Space (sp7) :=
  propLogic83 _ _ _ fact1715 Shared03.fact450 («conditional_rule.sum-t0» (X := (sp23)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1909 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic28 _ _ _ fact1716 («conditional_rule.sum-t-d» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1910 : ¬(T1Space (sp9)) :=
  propLogic32 _ _ _ Shared03.fact1174 («conditional_rule.sum-t1» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1911 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic32 _ _ _ Shared03.fact1155 («conditional_rule.sum-kc-space» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1912 : ¬(T2Space (sp9)) :=
  propLogic32 _ _ _ Shared03.fact1176 («conditional_rule.sum-t2» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1913 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic28 _ _ _ fact1720 («conditional_rule.sum-d-space» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1914 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic28 _ _ _ fact1721 («conditional_rule.sum-well-filtered» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1915 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic28 _ _ _ fact1722 («conditional_rule.sum-sober» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1916 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic28 _ _ _ fact1723 («conditional_rule.sum-alexandrov» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1917 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic28 _ _ _ fact1724 («conditional_rule.sum-scott» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1918 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic28 _ _ _ fact1725 («conditional_rule.sum-b-space» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1919 : TopologyByExample.CSpace (sp9) :=
  propLogic83 _ _ _ fact1727 Shared03.fact1133 («conditional_rule.sum-c-space» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1920 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic83 _ _ _ fact1728 Shared03.fact403 («conditional_rule.sum-core-compact» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1921 : CompactSpace (sp9) :=
  propLogic83 _ _ _ fact1729 Shared03.fact392 («conditional_rule.sum-compact» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1922 : LocallyCompactSpace (sp9) :=
  propLogic83 _ _ _ fact1730 Shared03.fact402 («conditional_rule.sum-locally-compact» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1923 : ¬(PrespectralSpace (sp9)) :=
  propLogic28 _ _ _ fact1731 («conditional_rule.sum-compact-open-basis» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1924 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic32 _ _ _ Shared03.fact387 («conditional_rule.sum-coherent» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1925 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic32 _ _ _ Shared03.fact430 («conditional_rule.sum-noetherian» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1926 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic32 _ _ _ Shared03.fact1184 («conditional_rule.sum-zero-dimensional» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1927 : ¬(Finite (sp9)) :=
  propLogic32 _ _ _ Shared03.fact1173 («conditional_rule.sum-finite» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1928 : Countable (sp9) :=
  propLogic83 _ _ _ fact1736 Shared03.fact408 («conditional_rule.sum-countable» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1929 : FirstCountableTopology (sp9) :=
  propLogic83 _ _ _ fact1737 Shared03.fact1152 («conditional_rule.sum-first-countable» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1930 : SecondCountableTopology (sp9) :=
  propLogic83 _ _ _ fact1738 Shared03.fact1703 («conditional_rule.sum-second-countable» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1931 : BaireSpace (sp9) :=
  propLogic83 _ _ _ fact1739 Shared03.fact1123 («conditional_rule.sum-baire» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1932 : T0Space (sp9) :=
  propLogic83 _ _ _ fact1740 Shared03.fact450 («conditional_rule.sum-t0» (X := (sp25)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact1933 : TopologyByExample.TDSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact71 Shared03.fact1637 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1934 : T1Space (sp64) :=
  propLogic83 _ _ _ Shared03.fact37 Shared03.fact1624 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1935 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact67 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1936 : ¬(T2Space (sp64)) :=
  propLogic28 _ _ _ Shared03.fact39 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1937 : TopologyByExample.DSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact43 Shared03.fact1625 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1938 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact45 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1939 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact46 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1940 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic28 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1941 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact69 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1942 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact48 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1943 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact47 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1944 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact61 Shared03.fact1611 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1945 : ¬(CompactSpace (sp64)) :=
  propLogic32 _ _ _ Shared02.fact187 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1946 : LocallyCompactSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact68 Shared03.fact1610 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1947 : ¬(PrespectralSpace (sp64)) :=
  propLogic32 _ _ _ Shared02.fact190 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1948 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact53 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1949 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact64 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1950 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic28 _ _ _ Shared03.fact75 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1951 : ¬(Finite (sp64)) :=
  propLogic28 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1952 : ¬(Countable (sp64)) :=
  propLogic32 _ _ _ Shared03.fact1619 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1953 : FirstCountableTopology (sp64) :=
  propLogic83 _ _ _ Shared03.fact66 Shared03.fact1630 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1954 : SecondCountableTopology (sp64) :=
  propLogic83 _ _ _ Shared03.fact70 Shared03.fact1629 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1955 : BaireSpace (sp64) :=
  propLogic83 _ _ _ Shared03.fact49 Shared00.fact756 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
private theorem fact1956 : T0Space (sp64) :=
  propLogic83 _ _ _ Shared03.fact73 Shared03.fact1642 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (ℝ)))
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact9, fact10, fact12, fact14, fact16, fact18, fact20, fact22, fact24, fact26, fact27, fact28, fact29, fact31, fact32, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_true fact18) (dec_false fact20) (dec_false fact22) (dec_true fact24) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_true fact31) (dec_false fact32) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact36, realises273⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact37, fact38, fact40, fact39, fact41, fact42, fact43, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact37) (dec_true fact38) (dec_true fact40) (dec_true fact39) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact61)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact62, realises322⟩
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact73, fact75, fact77, fact79, fact80, fact82, fact83, fact85, fact86, fact88, fact90, fact92, fact94, fact95, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact82) (dec_false fact83) (dec_false fact85) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_true fact95) (dec_true fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact99, realises323⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact123, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact124, fact125, fact126, fact127, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact138, fact140, fact142, fact144, fact146, fact148, fact149, fact150, fact152, fact154, fact156, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact152) (dec_true fact154) (dec_true fact156) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact159, realises325⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_true fact181) (dec_false fact182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact183, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_false fact206)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact207, realises327⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_true fact213) (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_true fact228) (dec_true fact229) (dec_false fact230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact231, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact232, fact233, fact234, fact235, fact128, fact236, fact237, fact238, fact239, fact240, fact241, fact137, fact139, fact141, fact143, fact145, fact147, fact242, fact243, fact151, fact153, fact155, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact232) (dec_true fact233) (dec_false fact234) (dec_false fact235) (dec_true fact128) (dec_true fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact242) (dec_false fact243) (dec_false fact151) (dec_true fact153) (dec_true fact155) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact158, realises330⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact245, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact245) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_true fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact269, realises332⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact270, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact270) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_true fact292) (dec_false fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact294, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact295, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact295) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact320, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact322, fact324, fact325, fact326, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact336, fact338, fact340, fact342, fact344, fact346, fact347, fact348, fact350, fact352, fact354, fact355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact322) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact336) (dec_true fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact350) (dec_true fact352) (dec_true fact354) (dec_false fact355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact357, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact358, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact358) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_true fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_true fact379) (dec_true fact380) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact382, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact321, fact323, fact383, fact384, fact327, fact385, fact386, fact387, fact388, fact389, fact390, fact335, fact337, fact339, fact341, fact343, fact345, fact391, fact392, fact349, fact351, fact353, fact393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact321) (dec_false fact323) (dec_false fact383) (dec_false fact384) (dec_true fact327) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact335) (dec_true fact337) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact391) (dec_false fact392) (dec_false fact349) (dec_true fact351) (dec_true fact353) (dec_false fact393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact356, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared01.fact1251, Shared01.fact1254, Shared01.fact1247, Shared01.fact1255, Shared01.fact1245, Shared01.fact1256, Shared01.fact1249, fact72, fact74, fact76, fact78, Shared01.fact1244, fact81, Shared01.fact1248, fact84, Shared01.fact1240, fact87, fact89, fact91, fact93, Shared01.fact1246, fact96, Shared01.fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared01.fact1251) (dec_false Shared01.fact1254) (dec_false Shared01.fact1247) (dec_false Shared01.fact1255) (dec_false Shared01.fact1245) (dec_false Shared01.fact1256) (dec_false Shared01.fact1249) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_true Shared01.fact1244) (dec_false fact81) (dec_true Shared01.fact1248) (dec_false fact84) (dec_false Shared01.fact1240) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_false fact93) (dec_true Shared01.fact1246) (dec_true fact96) (dec_false Shared01.fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact1252, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_true fact404) (dec_true fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_true fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact417, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact418, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact418) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_true fact431) (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact442, realises347⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact443, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact443) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_true fact454) (dec_true fact455) (dec_true fact456) (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_true fact464) (dec_true fact465) (dec_false fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact467, realises354⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_true fact488) (dec_true fact489) (dec_false fact490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact491, realises371⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact492, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact492) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_true fact514) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact516, realises380⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared01.fact1250, Shared01.fact1253, Shared00.fact1190, Shared00.fact1196, Shared02.fact829, Shared02.fact856, Shared02.fact857, Shared00.fact1177, Shared02.fact841, Shared00.fact1179, Shared01.fact1241, Shared01.fact1243, Shared00.fact1183, Shared01.fact1242, Shared00.fact1178, Shared02.fact868, Shared00.fact1191, Shared00.fact1197, Shared00.fact1187, Shared00.fact1176, Shared02.fact833, Shared02.fact832, Shared01.fact1237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared01.fact1250) (dec_false Shared01.fact1253) (dec_false Shared00.fact1190) (dec_false Shared00.fact1196) (dec_false Shared02.fact829) (dec_false Shared02.fact856) (dec_false Shared02.fact857) (dec_false Shared00.fact1177) (dec_true Shared02.fact841) (dec_false Shared00.fact1179) (dec_true Shared01.fact1241) (dec_true Shared01.fact1243) (dec_false Shared00.fact1183) (dec_true Shared01.fact1242) (dec_false Shared00.fact1178) (dec_true Shared02.fact868) (dec_false Shared00.fact1191) (dec_false Shared00.fact1197) (dec_false Shared00.fact1187) (dec_false Shared00.fact1176) (dec_true Shared02.fact833) (dec_true Shared02.fact832) (dec_false Shared01.fact1237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared02.fact855, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_false fact531) (dec_true fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_true fact537) (dec_true fact538) (dec_false fact539)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact540, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact542, fact541, fact544, fact543, fact545, fact546, fact547, fact552, fact553, fact555, fact557, fact558, fact559, fact556, fact554, fact560, fact561, fact562, fact563, fact565, fact566, fact567, fact571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact542) (dec_true fact541) (dec_true fact544) (dec_true fact543) (dec_true fact545) (dec_true fact546) (dec_true fact547) (dec_false fact552) (dec_false fact553) (dec_false fact555) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact556) (dec_false fact554) (dec_true fact560) (dec_false fact561) (dec_true fact562) (dec_false fact563) (dec_false fact565) (dec_true fact566) (dec_true fact567) (dec_false fact571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact572, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_true fact593) (dec_true fact594) (dec_false fact595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact596, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact597, fact598, fact599, fact600, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact611, fact613, fact615, fact617, fact619, fact621, fact622, fact623, fact625, fact627, fact629, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact619) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact625) (dec_true fact627) (dec_true fact629) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact632, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_false fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact656, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_false fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact680, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact681, fact682, fact683, fact684, fact601, fact685, fact686, fact687, fact688, fact689, fact690, fact610, fact612, fact614, fact616, fact618, fact620, fact691, fact692, fact624, fact626, fact628, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact601) (dec_true fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact618) (dec_false fact620) (dec_false fact691) (dec_false fact692) (dec_true fact624) (dec_true fact626) (dec_true fact628) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact631, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact694, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact694) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_true fact715) (dec_true fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact718, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact728, fact730, fact732, fact734, fact736, fact738, fact740, fact742, fact744, fact746, fact747, fact748, fact750, fact752, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact728) (dec_false fact730) (dec_false fact732) (dec_false fact734) (dec_false fact736) (dec_true fact738) (dec_false fact740) (dec_false fact742) (dec_false fact744) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact750) (dec_true fact752) (dec_true fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact757, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact758, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact758) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_false fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact783, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact784, fact786, fact787, fact788, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact784) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact809, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact810, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact810) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact834, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact719, fact785, fact835, fact836, fact789, fact837, fact838, fact727, fact729, fact731, fact733, fact735, fact737, fact739, fact741, fact743, fact745, fact839, fact840, fact749, fact751, fact753, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact719) (dec_false fact785) (dec_false fact835) (dec_false fact836) (dec_true fact789) (dec_true fact837) (dec_true fact838) (dec_false fact727) (dec_false fact729) (dec_false fact731) (dec_false fact733) (dec_false fact735) (dec_true fact737) (dec_false fact739) (dec_false fact741) (dec_false fact743) (dec_false fact745) (dec_false fact839) (dec_false fact840) (dec_true fact749) (dec_true fact751) (dec_true fact753) (dec_false fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact756, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact865, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact889, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact909) (dec_true fact910) (dec_true fact911) (dec_false fact912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact913, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact933) (dec_true fact934) (dec_true fact935) (dec_false fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact937, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact938) (dec_true fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957) (dec_true fact958) (dec_true fact959) (dec_false fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact961, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_true fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact985, realises459⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact986, fact987, fact988, fact989, fact991, fact993, fact995, fact996, fact999, fact1001, fact1003, fact1005, fact1007, fact1009, fact1011, fact1013, fact1015, fact1016, fact1017, fact1020, fact1022, fact1025, fact1027⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact991) (dec_false fact993) (dec_false fact995) (dec_false fact996) (dec_false fact999) (dec_false fact1001) (dec_false fact1003) (dec_false fact1005) (dec_true fact1007) (dec_false fact1009) (dec_false fact1011) (dec_true fact1013) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1020) (dec_true fact1022) (dec_true fact1025) (dec_false fact1027)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1029, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1030, fact1031, fact1032, fact1033, fact990, fact992, fact994, fact1034, fact998, fact1000, fact1002, fact1004, fact1006, fact1008, fact1010, fact1012, fact1014, fact1035, fact1036, fact1019, fact1021, fact1024, fact1026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact990) (dec_false fact992) (dec_false fact994) (dec_false fact1034) (dec_false fact998) (dec_false fact1000) (dec_false fact1002) (dec_false fact1004) (dec_true fact1006) (dec_false fact1008) (dec_false fact1010) (dec_true fact1012) (dec_false fact1014) (dec_false fact1035) (dec_false fact1036) (dec_true fact1019) (dec_true fact1021) (dec_true fact1024) (dec_false fact1026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1028, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1037, fact1038, fact1039, fact1040, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_true fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1061, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1062, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1062) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_true fact1082) (dec_true fact1083) (dec_true fact1084) (dec_false fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1086, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1087, fact1088, fact1089, fact1090, fact1091, fact1093, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_true fact1093) (dec_true fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_true fact1109) (dec_true fact1110) (dec_false fact1111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1112, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact1063, fact1113, fact1114, fact1041, fact1092, fact1094, fact8, fact997, fact11, fact13, fact15, fact17, fact19, fact21, fact23, fact25, fact1115, fact1116, fact1018, fact30, fact1023, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact0) (dec_false fact1063) (dec_false fact1113) (dec_false fact1114) (dec_true fact1041) (dec_true fact1092) (dec_true fact1094) (dec_false fact8) (dec_false fact997) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact17) (dec_false fact19) (dec_false fact21) (dec_true fact23) (dec_false fact25) (dec_false fact1115) (dec_false fact1116) (dec_true fact1018) (dec_true fact30) (dec_true fact1023) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact35, realises467⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1140, realises888⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1164, realises890⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1165, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1165) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_true fact1186) (dec_true fact1187) (dec_true fact1188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1189, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1190, fact1192, fact1194, fact1198, fact1191, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1193, fact1209, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1190) (dec_false fact1192) (dec_false fact1194) (dec_false fact1198) (dec_false fact1191) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1193) (dec_false fact1209) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1218, realises896⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1219, fact1220, fact1222, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1221, fact1238, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1219) (dec_false fact1220) (dec_false fact1222) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1221) (dec_false fact1238) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true fact1245) (dec_true fact1246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1247, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1248, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1248) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_true fact1271) (dec_true fact1272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1273, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_true fact1295) (dec_true fact1296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1297, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1298, fact1300, fact1302, fact1306, fact1299, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1301, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1298) (dec_false fact1300) (dec_false fact1302) (dec_false fact1306) (dec_false fact1299) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1301) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1324, realises915⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1348, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1349, fact1351, fact1353, fact1357, fact1350, fact1352, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1349) (dec_false fact1351) (dec_false fact1353) (dec_false fact1357) (dec_false fact1350) (dec_false fact1352) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_true fact1364) (dec_false fact1365) (dec_false fact1366) (dec_true fact1367) (dec_false fact1368) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1377, realises959⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1401, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1402, fact1403, fact1405, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1404, fact1421, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1402) (dec_false fact1403) (dec_false fact1405) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1404) (dec_false fact1421) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1430, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1431, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1431) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1455, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1456, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1456) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1480, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1481, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1481) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_true fact1501) (dec_true fact1502) (dec_true fact1503) (dec_true fact1504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1505, realises1061⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1506, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1506) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_true fact1529) (dec_true fact1530) (dec_true fact1531)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1532, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1533, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1533) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_true fact1554) (dec_true fact1555) (dec_true fact1556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1557, realises1068⟩
-- 00000000000111000001000: product(product(almost-disjoint-noetherian-nat, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1127 : (¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(FirstCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared03.fact1233, Shared03.fact1238, fact1562, fact1563, Shared03.fact1229, fact1565, fact1567, fact1569, fact1571, fact1573, fact1575, Shared03.fact1219, Shared03.fact1214, fact1577, fact1579, fact1580, fact1581, fact1582, fact1583, Shared03.fact1222, fact1585, fact1587, fact1589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1127 : Core.studyRow (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (538624 : Nat).testBit i.val) :=
  Core.mk_realises 538624 (dec_false Shared03.fact1233) (dec_false Shared03.fact1238) (dec_false fact1562) (dec_false fact1563) (dec_false Shared03.fact1229) (dec_false fact1565) (dec_false fact1567) (dec_false fact1569) (dec_false fact1571) (dec_false fact1573) (dec_false fact1575) (dec_true Shared03.fact1219) (dec_true Shared03.fact1214) (dec_true fact1577) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true Shared03.fact1222) (dec_false fact1585) (dec_false fact1587) (dec_false fact1589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (538624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared03.fact1236, realises1127⟩
-- 00000000000111000001110: product(product(cofinite-naturals, right-order-rational-unit-interval), non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1128 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨Shared00.fact1171, Shared00.fact1173, fact1591, fact1592, Shared00.fact1168, fact1594, fact1596, fact1598, fact1600, fact1602, fact1604, Shared00.fact1165, Shared00.fact1164, fact1606, fact1608, fact1609, fact1610, fact1611, fact1612, Shared00.fact1166, Shared00.fact1169, Shared00.fact1170, fact1614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1128 : Core.studyRow (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  Core.mk_realises 3684352 (dec_false Shared00.fact1171) (dec_false Shared00.fact1173) (dec_false fact1591) (dec_false fact1592) (dec_false Shared00.fact1168) (dec_false fact1594) (dec_false fact1596) (dec_false fact1598) (dec_false fact1600) (dec_false fact1602) (dec_false fact1604) (dec_true Shared00.fact1165) (dec_true Shared00.fact1164) (dec_true fact1606) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true Shared00.fact1166) (dec_true Shared00.fact1169) (dec_true Shared00.fact1170) (dec_false fact1614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3684352 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, Shared00.fact1172, realises1128⟩
-- 00000000000111000001111: sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨Shared03.fact1332, Shared03.fact1336, fact1615, fact1616, Shared03.fact1323, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, Shared03.fact1319, Shared03.fact1317, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, Shared03.fact1321, Shared03.fact1328, Shared03.fact1330, Shared03.fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1129 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  Core.mk_realises 7878656 (dec_false Shared03.fact1332) (dec_false Shared03.fact1336) (dec_false fact1615) (dec_false fact1616) (dec_false Shared03.fact1323) (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true Shared03.fact1319) (dec_true Shared03.fact1317) (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_true Shared03.fact1321) (dec_true Shared03.fact1328) (dec_true Shared03.fact1330) (dec_true Shared03.fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7878656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, Shared03.fact1334, realises1129⟩
-- 00000000000111010001000: sum(almost-disjoint-noetherian-nat, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1130 : (¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1130 : Core.studyRow ((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (571392 : Nat).testBit i.val) :=
  Core.mk_realises 571392 (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_false fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1130 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (571392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlmostDisjointNoetherianNat) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1652, realises1130⟩
-- 00000000000111010001110: sum(cofinite-naturals, right-order-rational-unit-interval)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1131 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))))) := ⟨fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1131 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  Core.mk_realises 3717120 (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_true fact1664) (dec_true fact1665) (dec_true fact1666) (dec_false fact1667) (dec_true fact1668) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_true fact1673) (dec_true fact1674) (dec_false fact1675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3717120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))), inferInstance, fact1676, realises1131⟩
-- 00000000001111010001110: sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1133 : (¬(TopologyByExample.TDSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1686, fact1688, fact1690, fact1692, fact1694, fact1696, fact1698, fact1700, fact1702, fact1704, fact1705, fact1706, fact1708, fact1710, fact1712, fact1713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1133 : Core.studyRow (((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  Core.mk_realises 3718144 (dec_false fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1686) (dec_false fact1688) (dec_false fact1690) (dec_true fact1692) (dec_true fact1694) (dec_true fact1696) (dec_true fact1698) (dec_false fact1700) (dec_true fact1702) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1708) (dec_true fact1710) (dec_true fact1712) (dec_false fact1713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3718144 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact1715, realises1133⟩
-- 00000000001111010001111: sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1134 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1134 : Core.studyRow ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  Core.mk_realises 7912448 (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_false fact1731) (dec_true fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_true fact1736) (dec_true fact1737) (dec_true fact1738) (dec_true fact1739)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7912448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1740, realises1134⟩
-- 00000000000101000001001: sum(closed-extension(sum(nat-top-scott, sum(product(khalimsky-line, non-coherent-alexandrov), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov)))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1143 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared00.fact1309, Shared00.fact1321, fact1741, fact1742, Shared00.fact1306, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, Shared00.fact1293, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, Shared00.fact1302, fact1756, fact1757, Shared00.fact1283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1143 : Core.studyRow ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  Core.mk_realises 4728832 (dec_false Shared00.fact1309) (dec_false Shared00.fact1321) (dec_false fact1741) (dec_false fact1742) (dec_false Shared00.fact1306) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true Shared00.fact1293) (dec_false fact1749) (dec_true fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_false fact1754) (dec_false fact1755) (dec_true Shared00.fact1302) (dec_false fact1756) (dec_false fact1757) (dec_true Shared00.fact1283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1143 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4728832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, Shared00.fact1318, realises1143⟩
-- 00000000000101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1144 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared03.fact1660, Shared03.fact1662, fact1758, fact1759, Shared03.fact1657, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765, Shared03.fact1655, fact1766, fact1767, fact1768, fact1769, fact1770, fact1771, fact1772, Shared03.fact1656, Shared03.fact1658, Shared03.fact1659, Shared03.fact1654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1144 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  Core.mk_realises 7874560 (dec_false Shared03.fact1660) (dec_false Shared03.fact1662) (dec_false fact1758) (dec_false fact1759) (dec_false Shared03.fact1657) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_false fact1763) (dec_false fact1764) (dec_false fact1765) (dec_true Shared03.fact1655) (dec_false fact1766) (dec_true fact1767) (dec_false fact1768) (dec_false fact1769) (dec_false fact1770) (dec_false fact1771) (dec_false fact1772) (dec_true Shared03.fact1656) (dec_true Shared03.fact1658) (dec_true Shared03.fact1659) (dec_true Shared03.fact1654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7874560 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared03.fact1661, realises1144⟩
-- 00000000000111000001001: sum(closed-extension(sum(product(poset-two-zeros, nat-top-scott), product(almost-disjoint-noetherian-nat, nat-upper-alexandrov))), sum(closed-extension(right-order-rational-unit-interval), two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1146 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨Shared00.fact1341, Shared00.fact1348, fact1773, fact1774, Shared00.fact1338, fact1775, fact1776, fact1777, fact1778, fact1779, fact1780, Shared00.fact1332, Shared00.fact1329, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, Shared00.fact1335, fact1787, fact1788, Shared00.fact1323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1146 : Core.studyRow ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  Core.mk_realises 4732928 (dec_false Shared00.fact1341) (dec_false Shared00.fact1348) (dec_false fact1773) (dec_false fact1774) (dec_false Shared00.fact1338) (dec_false fact1775) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_true Shared00.fact1332) (dec_true Shared00.fact1329) (dec_true fact1781) (dec_false fact1782) (dec_false fact1783) (dec_false fact1784) (dec_false fact1785) (dec_false fact1786) (dec_true Shared00.fact1335) (dec_false fact1787) (dec_false fact1788) (dec_true Shared00.fact1323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4732928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, Shared00.fact1344, realises1146⟩
-- 00000000001101000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1148 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1789, fact1790, fact1791, fact1792, fact1793, fact1794, fact1795, fact1796, fact1797, fact1798, fact1799, fact1800, fact1801, fact1802, fact1803, fact1804, fact1805, fact1806, fact1807, fact1808, fact1809, fact1810, fact1811⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1148 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  Core.mk_realises 3681280 (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_false fact1792) (dec_false fact1793) (dec_false fact1794) (dec_false fact1795) (dec_false fact1796) (dec_false fact1797) (dec_false fact1798) (dec_true fact1799) (dec_true fact1800) (dec_false fact1801) (dec_true fact1802) (dec_false fact1803) (dec_false fact1804) (dec_false fact1805) (dec_false fact1806) (dec_false fact1807) (dec_true fact1808) (dec_true fact1809) (dec_true fact1810) (dec_false fact1811)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1148 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3681280 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1812, realises1148⟩
-- 00000000001101000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1149 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1813, fact1814, fact1815, fact1816, fact1817, fact1818, fact1819, fact1820, fact1821, fact1822, fact1823, fact1824, fact1825, fact1826, fact1827, fact1828, fact1829, fact1830, fact1831, fact1832, fact1833, fact1834, fact1835⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1149 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  Core.mk_realises 7875584 (dec_false fact1813) (dec_false fact1814) (dec_false fact1815) (dec_false fact1816) (dec_false fact1817) (dec_false fact1818) (dec_false fact1819) (dec_false fact1820) (dec_false fact1821) (dec_false fact1822) (dec_true fact1823) (dec_true fact1824) (dec_false fact1825) (dec_true fact1826) (dec_false fact1827) (dec_false fact1828) (dec_false fact1829) (dec_false fact1830) (dec_false fact1831) (dec_true fact1832) (dec_true fact1833) (dec_true fact1834) (dec_true fact1835)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7875584 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1836, realises1149⟩
-- 00000000001101010001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1150 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1837, fact1838, fact1839, fact1840, fact1841, fact1842, fact1843, fact1844, fact1845, fact1846, fact1847, fact1848, fact1849, fact1850, fact1851, fact1852, fact1853, fact1854, fact1855, fact1856, fact1857, fact1858, fact1859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1150 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  Core.mk_realises 3714048 (dec_false fact1837) (dec_false fact1838) (dec_false fact1839) (dec_false fact1840) (dec_false fact1841) (dec_false fact1842) (dec_false fact1843) (dec_false fact1844) (dec_false fact1845) (dec_false fact1846) (dec_true fact1847) (dec_true fact1848) (dec_false fact1849) (dec_true fact1850) (dec_false fact1851) (dec_true fact1852) (dec_false fact1853) (dec_false fact1854) (dec_false fact1855) (dec_true fact1856) (dec_true fact1857) (dec_true fact1858) (dec_false fact1859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3714048 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1860, realises1150⟩
-- 00000000001101010001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1151 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨fact1861, fact1862, fact1863, fact1864, fact1865, fact1866, fact1867, fact1868, fact1869, fact1870, fact1871, fact1872, fact1873, fact1874, fact1875, fact1876, fact1877, fact1878, fact1879, fact1880, fact1881, fact1882, fact1883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1151 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  Core.mk_realises 7908352 (dec_false fact1861) (dec_false fact1862) (dec_false fact1863) (dec_false fact1864) (dec_false fact1865) (dec_false fact1866) (dec_false fact1867) (dec_false fact1868) (dec_false fact1869) (dec_false fact1870) (dec_true fact1871) (dec_true fact1872) (dec_false fact1873) (dec_true fact1874) (dec_false fact1875) (dec_true fact1876) (dec_false fact1877) (dec_false fact1878) (dec_false fact1879) (dec_true fact1880) (dec_true fact1881) (dec_true fact1882) (dec_true fact1883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1151 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7908352 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, fact1884, realises1151⟩
-- 00000000001111000001110: sum(sum(sum(closed-ray-bounded-rationals, right-order-rational-unit-interval), nat-upper-alexandrov), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1152 : (¬(TopologyByExample.TDSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact1885, fact1886, fact1887, fact1888, fact1889, fact1890, fact1891, fact1892, fact1893, fact1894, fact1895, fact1896, fact1897, fact1898, fact1899, fact1900, fact1901, fact1902, fact1903, fact1904, fact1905, fact1906, fact1907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1152 : Core.studyRow ((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  Core.mk_realises 3685376 (dec_false fact1885) (dec_false fact1886) (dec_false fact1887) (dec_false fact1888) (dec_false fact1889) (dec_false fact1890) (dec_false fact1891) (dec_false fact1892) (dec_false fact1893) (dec_false fact1894) (dec_true fact1895) (dec_true fact1896) (dec_true fact1897) (dec_true fact1898) (dec_false fact1899) (dec_false fact1900) (dec_false fact1901) (dec_false fact1902) (dec_false fact1903) (dec_true fact1904) (dec_true fact1905) (dec_true fact1906) (dec_false fact1907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1152 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3685376 : Nat).testBit i.val) :=
  ⟨((((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1908, realises1152⟩
-- 00000000001111000001111: sum(sum(closed-extension(right-order-rational-unit-interval), closed-ray-bounded-rationals), poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1153 : (¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (CompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (LocallyCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros))) := ⟨fact1909, fact1910, fact1911, fact1912, fact1913, fact1914, fact1915, fact1916, fact1917, fact1918, fact1919, fact1920, fact1921, fact1922, fact1923, fact1924, fact1925, fact1926, fact1927, fact1928, fact1929, fact1930, fact1931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1153 : Core.studyRow (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  Core.mk_realises 7879680 (dec_false fact1909) (dec_false fact1910) (dec_false fact1911) (dec_false fact1912) (dec_false fact1913) (dec_false fact1914) (dec_false fact1915) (dec_false fact1916) (dec_false fact1917) (dec_false fact1918) (dec_true fact1919) (dec_true fact1920) (dec_true fact1921) (dec_true fact1922) (dec_false fact1923) (dec_false fact1924) (dec_false fact1925) (dec_false fact1926) (dec_false fact1927) (dec_true fact1928) (dec_true fact1929) (dec_true fact1930) (dec_true fact1931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1153 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7879680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact1932, realises1153⟩
-- 11001000000101000000111: sum(alexandroff-duplicate(cofinite-naturals), real-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1239 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (¬(Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)))) ∧ (FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ))) := ⟨fact1933, fact1934, fact1935, fact1936, fact1937, fact1938, fact1939, fact1940, fact1941, fact1942, fact1943, fact1944, fact1945, fact1946, fact1947, fact1948, fact1949, fact1950, fact1951, fact1952, fact1953, fact1954, fact1955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1239 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)) = (fun i ↦ (7350291 : Nat).testBit i.val) :=
  Core.mk_realises 7350291 (dec_true fact1933) (dec_true fact1934) (dec_false fact1935) (dec_false fact1936) (dec_true fact1937) (dec_false fact1938) (dec_false fact1939) (dec_false fact1940) (dec_false fact1941) (dec_false fact1942) (dec_false fact1943) (dec_true fact1944) (dec_false fact1945) (dec_true fact1946) (dec_false fact1947) (dec_false fact1948) (dec_false fact1949) (dec_false fact1950) (dec_false fact1951) (dec_false fact1952) (dec_true fact1953) (dec_true fact1954) (dec_true fact1955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350291 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (ℝ)), inferInstance, fact1956, realises1239⟩
-- 00001000100000000000111: closed-extension(scale-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1253 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo))) := ⟨Shared02.fact84, Shared02.fact86, Shared02.fact75, Shared02.fact87, Shared02.fact69, Shared02.fact89, Shared02.fact82, Shared02.fact52, Shared02.fact80, Shared02.fact56, Shared02.fact58, Shared02.fact67, Shared02.fact62, Shared02.fact77, Shared02.fact65, Shared02.fact60, Shared02.fact79, Shared02.fact90, Shared02.fact71, Shared02.fact68, Shared02.fact73, Shared02.fact81, Shared02.fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1253 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)) = (fun i ↦ (7340304 : Nat).testBit i.val) :=
  Core.mk_realises 7340304 (dec_false Shared02.fact84) (dec_false Shared02.fact86) (dec_false Shared02.fact75) (dec_false Shared02.fact87) (dec_true Shared02.fact69) (dec_false Shared02.fact89) (dec_false Shared02.fact82) (dec_false Shared02.fact52) (dec_true Shared02.fact80) (dec_false Shared02.fact56) (dec_false Shared02.fact58) (dec_false Shared02.fact67) (dec_false Shared02.fact62) (dec_false Shared02.fact77) (dec_false Shared02.fact65) (dec_false Shared02.fact60) (dec_false Shared02.fact79) (dec_false Shared02.fact90) (dec_false Shared02.fact71) (dec_false Shared02.fact68) (dec_true Shared02.fact73) (dec_true Shared02.fact81) (dec_true Shared02.fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ScaleDcpo)), inferInstance, Shared02.fact85, realises1253⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
