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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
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
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.ThomasPlank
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
Generated witness proof shard 15 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp1 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp2 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp3 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp7 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp9 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp10 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp13 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp14 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp22 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))
private noncomputable abbrev sp25 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp27 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp28 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp35 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp37 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp44 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp45 := (TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)
private noncomputable abbrev sp46 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp47 := (TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp48 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp50 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))
private noncomputable abbrev sp52 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp53 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp54 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp55 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp56 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp58 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp61 := (ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp62 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp66 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp67 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)
private noncomputable abbrev sp68 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)
private noncomputable abbrev sp69 := (CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))
private noncomputable abbrev sp70 := (TopologyByExample.TwoLimitSequence) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact984 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact1 : ¬(T1Space (sp33)) :=
  propLogic13 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact982 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact3 : ¬(T2Space (sp33)) :=
  propLogic13 _ _ _ Shared03.fact986 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact499 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic13 _ _ _ Shared03.fact972 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact8 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact488 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact10 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic23 _ _ _ Shared03.fact484 fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact974 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact12 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
private theorem fact13 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic17 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact15 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
private theorem fact16 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic3 _ _ fact16 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact176 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared03.fact980 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact21 : ¬(CompactSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact978 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact22 : LocallyCompactSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact175 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact23 : LocallyCompactSpace (sp33) :=
  propLogic23 _ _ _ Shared03.fact979 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact24 : ¬(PrespectralSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact973 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact25 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic15 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic17 _ _ _ fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact27 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact983 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact28 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact987 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact29 : ¬(Finite (sp33)) :=
  propLogic13 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact30 : ¬(Countable (sp33)) :=
  propLogic13 _ _ _ Shared03.fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact31 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
private theorem fact32 : ¬(FirstCountableTopology (sp60)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact33 : ¬(FirstCountableTopology (sp33)) :=
  propLogic17 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact34 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact35 : ¬(SecondCountableTopology (sp60)) :=
  propLogic25 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact36 : ¬(SecondCountableTopology (sp33)) :=
  propLogic17 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact37 : ¬(BaireSpace (sp33)) :=
  propLogic13 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact38 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
private theorem fact39 : T0Space (sp60) :=
  propLogic62 _ _ _ Shared03.fact239 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact40 : T0Space (sp33) :=
  propLogic23 _ _ _ Shared03.fact497 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact41 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic18 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition42 : Nonempty TopologyByExample.RealScottSpace := by
  have h77 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty (sp33) := by
  have h78 : Nonempty TopologyByExample.RealScottSpace := condition42
  let : Nonempty TopologyByExample.RealScottSpace := h78
  have h76 : Nonempty (sp33) := inferInstance
  exact h76
private theorem fact44 : ¬(T1Space (sp16)) :=
  have _h79 : Nonempty (sp33) := condition43
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact45 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h82 : Nonempty (sp33) := condition43
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact46 : ¬(T2Space (sp16)) :=
  have _h85 : Nonempty (sp33) := condition43
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact47 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic18 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact48 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic18 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact49 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic18 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact50 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic18 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact51 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic24 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact52 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic18 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact53 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic18 _ _ fact14 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact54 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic24 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact55 : CompactSpace (sp16) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact56 : LocallyCompactSpace (sp16) :=
  propLogic24 _ _ fact23 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact57 : ¬(PrespectralSpace (sp16)) :=
  propLogic18 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact58 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic18 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact59 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic18 _ _ fact27 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact60 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h114 : Nonempty (sp33) := condition43
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact61 : ¬(Finite (sp16)) :=
  propLogic18 _ _ fact29 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact62 : ¬(Countable (sp16)) :=
  propLogic18 _ _ fact30 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact63 : ¬(FirstCountableTopology (sp16)) :=
  propLogic18 _ _ fact33 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact64 : ¬(SecondCountableTopology (sp16)) :=
  propLogic18 _ _ fact36 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact65 : ¬(BaireSpace (sp16)) :=
  propLogic18 _ _ fact37 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact66 : T0Space (sp16) :=
  propLogic24 _ _ fact40 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact67 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
private theorem fact68 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic13 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic16 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact70 : ¬(T1Space (sp21)) :=
  propLogic20 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact72 : ¬(T2Space (sp21)) :=
  propLogic20 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact73 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact74 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact75 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact76 : ¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact77 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ _ fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact79 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic23 _ _ _ fact8 Shared03.fact847 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic22 _ _ _ Shared03.fact1060 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact81 : ¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact82 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic13 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic16 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic13 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic16 _ _ _ fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic23 _ _ _ fact18 Shared03.fact838 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact87 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic22 _ _ _ Shared03.fact187 fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact88 : ¬(CompactSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact835 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact89 : ¬(CompactSpace (sp21)) :=
  propLogic16 _ _ _ fact88 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact90 : LocallyCompactSpace (sp47) :=
  propLogic23 _ _ _ fact17 Shared03.fact845 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact91 : LocallyCompactSpace (sp21) :=
  propLogic22 _ _ _ Shared03.fact186 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact92 : PrespectralSpace (sp47) :=
  propLogic23 _ _ _ fact16 Shared03.fact837 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact93 : PrespectralSpace (sp21) :=
  propLogic22 _ _ _ Shared03.fact1037 fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact94 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact834 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic16 _ _ _ fact94 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact846 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic16 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic20 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact99 : ¬(Finite (sp21)) :=
  propLogic20 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact100 : ¬(Countable (sp47)) :=
  propLogic17 _ _ _ Shared03.fact839 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact101 : ¬(Countable (sp21)) :=
  propLogic16 _ _ _ fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact102 : ¬(FirstCountableTopology (sp47)) :=
  propLogic13 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact103 : ¬(FirstCountableTopology (sp21)) :=
  propLogic16 _ _ _ fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact104 : ¬(SecondCountableTopology (sp47)) :=
  propLogic17 _ _ _ Shared03.fact848 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact105 : ¬(SecondCountableTopology (sp21)) :=
  propLogic16 _ _ _ fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact106 : ¬(BaireSpace (sp21)) :=
  propLogic20 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact107 : T0Space (sp47) :=
  propLogic23 _ _ _ fact38 Shared03.fact851 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact108 : T0Space (sp21) :=
  propLogic22 _ _ _ Shared03.fact244 fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact109 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic25 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact110 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic17 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact111 : ¬(T1Space (sp34)) :=
  propLogic13 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact843 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact113 : ¬(T2Space (sp34)) :=
  propLogic13 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact199 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact115 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact1066 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic17 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact1067 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic17 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic25 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic17 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact122 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic62 _ _ _ Shared03.fact1060 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact123 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic23 _ _ _ Shared03.fact488 fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic25 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic17 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic62 _ _ _ Shared03.fact187 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic23 _ _ _ Shared03.fact176 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact130 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact131 : CompactSpace (sp59) :=
  propLogic62 _ _ _ Shared03.fact170 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact132 : CompactSpace (sp34) :=
  propLogic23 _ _ _ Shared03.fact163 fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact133 : LocallyCompactSpace (sp59) :=
  propLogic62 _ _ _ Shared03.fact186 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact134 : LocallyCompactSpace (sp34) :=
  propLogic23 _ _ _ Shared03.fact175 fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact135 : PrespectralSpace (sp59) :=
  propLogic62 _ _ _ Shared03.fact1037 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact136 : PrespectralSpace (sp34) :=
  propLogic23 _ _ _ Shared03.fact836 fact135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic13 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact140 : ¬(Finite (sp34)) :=
  propLogic13 _ _ _ Shared02.fact723 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact141 : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
private theorem fact142 : ¬(Countable (sp59)) :=
  propLogic25 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact143 : ¬(Countable (sp34)) :=
  propLogic17 _ _ _ fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact144 : ¬(FirstCountableTopology (sp59)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact145 : ¬(FirstCountableTopology (sp34)) :=
  propLogic17 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact146 : ¬(SecondCountableTopology (sp59)) :=
  propLogic25 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact147 : ¬(SecondCountableTopology (sp34)) :=
  propLogic17 _ _ _ fact146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact148 : ¬(BaireSpace (sp59)) :=
  propLogic15 _ _ _ Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact149 : ¬(BaireSpace (sp34)) :=
  propLogic17 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact150 : T0Space (sp59) :=
  propLogic62 _ _ _ Shared03.fact244 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact151 : T0Space (sp34) :=
  propLogic23 _ _ _ Shared03.fact239 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact984 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact153 : ¬(T1Space (sp58)) :=
  propLogic15 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact982 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact155 : ¬(T2Space (sp58)) :=
  propLogic15 _ _ _ Shared03.fact986 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact156 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact499 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact159 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic15 _ _ _ Shared03.fact972 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact160 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact484 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact161 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact974 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact162 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact163 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact980 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact164 : ¬(CompactSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact978 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact165 : LocallyCompactSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact979 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact166 : ¬(PrespectralSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact973 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact167 : TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact168 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact977 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact983 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact987 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact171 : ¬(Finite (sp58)) :=
  propLogic15 _ _ _ Shared03.fact981 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact172 : ¬(Countable (sp58)) :=
  propLogic15 _ _ _ Shared03.fact971 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact173 : ¬(FirstCountableTopology (sp58)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact174 : ¬(SecondCountableTopology (sp58)) :=
  propLogic25 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact175 : ¬(BaireSpace (sp58)) :=
  propLogic15 _ _ _ Shared03.fact975 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact176 : T0Space (sp58) :=
  propLogic62 _ _ _ Shared03.fact497 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic18 _ _ fact152 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty (sp58) := by
  have h348 : Nonempty TopologyByExample.RealScottSpace := condition42
  let : Nonempty TopologyByExample.RealScottSpace := h348
  have h347 : Nonempty (sp58) := inferInstance
  exact h347
private theorem fact179 : ¬(T1Space (sp40)) :=
  have _h349 : Nonempty (sp58) := condition178
  propLogic10 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact180 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h352 : Nonempty (sp58) := condition178
  propLogic10 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact181 : ¬(T2Space (sp40)) :=
  have _h355 : Nonempty (sp58) := condition178
  propLogic10 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact182 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic18 _ _ fact156 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact183 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic18 _ _ fact157 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact184 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic18 _ _ fact158 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact185 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic18 _ _ fact159 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact186 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic24 _ _ fact160 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact187 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic18 _ _ fact161 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact188 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic18 _ _ fact162 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact189 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic24 _ _ fact163 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact190 : CompactSpace (sp40) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact191 : LocallyCompactSpace (sp40) :=
  propLogic24 _ _ fact165 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact192 : ¬(PrespectralSpace (sp40)) :=
  propLogic18 _ _ fact166 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic24 _ _ fact168 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic18 _ _ fact169 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h384 : Nonempty (sp58) := condition178
  propLogic10 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact196 : ¬(Finite (sp40)) :=
  propLogic18 _ _ fact171 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact197 : ¬(Countable (sp40)) :=
  propLogic18 _ _ fact172 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact198 : ¬(FirstCountableTopology (sp40)) :=
  propLogic18 _ _ fact173 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact199 : ¬(SecondCountableTopology (sp40)) :=
  propLogic18 _ _ fact174 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact200 : ¬(BaireSpace (sp40)) :=
  propLogic18 _ _ fact175 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact201 : T0Space (sp40) :=
  propLogic24 _ _ fact176 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic17 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact203 : ¬(T1Space (sp59)) :=
  propLogic15 _ _ _ Shared02.fact800 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact204 : ¬(T1Space (sp48)) :=
  propLogic17 _ _ _ fact203 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic15 _ _ _ Shared02.fact785 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic17 _ _ _ fact205 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact207 : ¬(T2Space (sp59)) :=
  propLogic15 _ _ _ Shared02.fact802 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact208 : ¬(T2Space (sp48)) :=
  propLogic17 _ _ _ fact207 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact209 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact210 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact211 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ _ fact118 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact212 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic17 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact213 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact308 fact122 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact214 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact215 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact216 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact301 fact128 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact217 : ¬(CompactSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact218 : LocallyCompactSpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact300 fact133 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact219 : PrespectralSpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact297 fact135 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact220 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic62 _ _ _ Shared01.fact1129 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact221 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic23 _ _ _ Shared03.fact294 fact220 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact222 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic15 _ _ _ Shared02.fact806 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact224 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic17 _ _ _ fact223 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact225 : ¬(Finite (sp48)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact226 : ¬(Countable (sp48)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact227 : ¬(FirstCountableTopology (sp48)) :=
  propLogic17 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact228 : ¬(SecondCountableTopology (sp48)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact229 : ¬(BaireSpace (sp48)) :=
  propLogic17 _ _ _ fact148 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact230 : T0Space (sp48) :=
  propLogic23 _ _ _ Shared03.fact311 fact150 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact231 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic17 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact232 : ¬(T1Space (sp19)) :=
  propLogic13 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic13 _ _ _ Shared01.fact292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact234 : ¬(T2Space (sp19)) :=
  propLogic13 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact235 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic17 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact236 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic17 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact237 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic17 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic17 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact239 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic23 _ _ _ Shared03.fact1008 fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic17 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic17 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact242 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic23 _ _ _ Shared01.fact280 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact243 : CompactSpace (sp19) :=
  propLogic23 _ _ _ Shared01.fact271 fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact244 : LocallyCompactSpace (sp19) :=
  propLogic23 _ _ _ Shared01.fact293 fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact245 : PrespectralSpace (sp19) :=
  propLogic23 _ _ _ Shared01.fact275 fact135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact246 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic23 _ _ _ Shared03.fact988 fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic13 _ _ _ Shared01.fact284 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic13 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact249 : ¬(Finite (sp19)) :=
  propLogic13 _ _ _ Shared01.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact250 : ¬(Countable (sp19)) :=
  propLogic13 _ _ _ Shared01.fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact251 : ¬(FirstCountableTopology (sp19)) :=
  propLogic17 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact252 : ¬(SecondCountableTopology (sp19)) :=
  propLogic13 _ _ _ Shared03.fact1015 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact253 : ¬(BaireSpace (sp19)) :=
  propLogic17 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact254 : T0Space (sp19) :=
  propLogic23 _ _ _ Shared03.fact1023 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact255 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic62 _ _ _ Shared03.fact169 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact256 : ¬(Finite (sp59)) :=
  propLogic15 _ _ _ Shared02.fact780 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact257 : ¬(T1Space (sp38)) :=
  propLogic20 _ _ _ Shared00.fact261 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic20 _ _ _ Shared00.fact260 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact259 : ¬(T2Space (sp38)) :=
  propLogic20 _ _ _ Shared00.fact262 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic20 _ _ _ Shared00.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact261 : TopologyByExample.TDSpace (sp53) :=
  propLogic23 _ _ _ Shared03.fact941 Shared00.fact816 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact262 : T1Space (sp53) :=
  propLogic23 _ _ _ Shared03.fact932 Shared00.fact819 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact263 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact808 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact264 : ¬(T2Space (sp53)) :=
  propLogic17 _ _ _ Shared00.fact820 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact265 : TopologyByExample.DSpace (sp53) :=
  propLogic23 _ _ _ Shared03.fact933 Shared00.fact805 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact821 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact267 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact814 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact268 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic17 _ _ _ Shared00.fact785 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact269 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact812 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact270 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact786 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact271 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact788 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact272 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact273 : ¬(CompactSpace (sp53)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact274 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact275 : ¬(PrespectralSpace (sp53)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact276 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact790 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact811 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact822 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact279 : ¬(Finite (sp53)) :=
  propLogic17 _ _ _ Shared00.fact806 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact280 : Countable (sp53) :=
  propLogic23 _ _ _ Shared03.fact31 Shared00.fact801 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact281 : ¬(FirstCountableTopology (sp53)) :=
  propLogic17 _ _ _ Shared00.fact807 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact282 : ¬(SecondCountableTopology (sp53)) :=
  propLogic17 _ _ _ Shared00.fact813 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact283 : ¬(BaireSpace (sp53)) :=
  propLogic17 _ _ _ Shared00.fact787 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact284 : T0Space (sp53) :=
  propLogic23 _ _ _ Shared03.fact944 Shared00.fact818 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact285 : TopologyByExample.TDSpace (sp61) :=
  propLogic23 _ _ _ Shared03.fact941 Shared02.fact853 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp66)))
private theorem fact286 : ¬(T1Space (sp61)) :=
  propLogic17 _ _ _ Shared02.fact856 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp66)))
private theorem fact287 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact844 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact288 : ¬(T2Space (sp61)) :=
  propLogic17 _ _ _ Shared02.fact857 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp66)))
private theorem fact289 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact843 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact290 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact858 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp66)))
private theorem fact291 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact852 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition292 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h580 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h580
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition293 : Nonempty TopologyByExample.NatUpperSpace := by
  have h582 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h582
private theorem fact294 : ¬(AlexandrovDiscrete (sp66)) :=
  have _h581 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h583 : Nonempty TopologyByExample.NatUpperSpace := condition293
  propLogic20 _ _ _ Shared03.fact1288 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic17 _ _ _ fact294 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp66)))
private theorem fact296 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact851 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp66)))
private theorem fact297 : ¬(TopologyByExample.BSpace (sp66)) :=
  have _h590 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h591 : Nonempty TopologyByExample.NatUpperSpace := condition293
  propLogic20 _ _ _ Shared03.fact1290 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact298 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic17 _ _ _ fact297 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact299 : ¬(TopologyByExample.CSpace (sp66)) :=
  have _h596 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h597 : Nonempty TopologyByExample.NatUpperSpace := condition293
  propLogic20 _ _ _ Shared03.fact1289 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact300 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic17 _ _ _ fact299 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact301 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact965 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact302 : ¬(CompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact958 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact303 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact919 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact304 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact959 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp66)))
private theorem fact305 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact836 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp66)))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h612 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h613 : Nonempty TopologyByExample.NatUpperSpace := condition293
  propLogic20 _ _ _ Shared03.fact1297 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact307 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic17 _ _ _ fact306 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp66)))
private theorem fact308 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact859 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp66)))
private theorem fact309 : ¬(Finite (sp66)) :=
  have _h620 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h621 : Nonempty TopologyByExample.NatUpperSpace := condition293
  propLogic16 _ _ _ Shared02.fact780 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact310 : ¬(Finite (sp61)) :=
  propLogic17 _ _ _ fact309 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp66)))
private theorem fact311 : Countable (sp61) :=
  propLogic23 _ _ _ Shared03.fact31 Shared02.fact842 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact312 : FirstCountableTopology (sp66) :=
  propLogic42 _ _ _ Shared03.fact1296 Shared03.fact1046 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : FirstCountableTopology (sp61) :=
  propLogic23 _ _ _ Shared03.fact33 fact312 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact314 : SecondCountableTopology (sp66) :=
  propLogic42 _ _ _ Shared03.fact926 Shared03.fact1064 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : SecondCountableTopology (sp61) :=
  propLogic23 _ _ _ Shared03.fact34 fact314 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact316 : ¬(BaireSpace (sp61)) :=
  propLogic17 _ _ _ Shared02.fact834 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp66)))
private theorem fact317 : T0Space (sp61) :=
  propLogic23 _ _ _ Shared03.fact944 Shared02.fact855 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp66)))
private theorem fact318 : TopologyByExample.TDSpace (sp69) :=
  propLogic22 _ _ _ Shared03.fact773 Shared03.fact942 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact319 : T1Space (sp69) :=
  propLogic22 _ _ _ Shared03.fact738 Shared03.fact946 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact320 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact768 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact321 : ¬(T2Space (sp69)) :=
  propLogic20 _ _ _ Shared03.fact783 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact322 : TopologyByExample.DSpace (sp69) :=
  propLogic22 _ _ _ Shared03.fact739 Shared03.fact934 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact323 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact740 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact324 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact741 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact325 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic20 _ _ _ Shared03.fact735 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact326 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact774 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact327 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact743 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact328 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact742 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition329 : Nonempty ℚ := by
  have h663 : Nonempty ℚ := inferInstance
  exact h663
private theorem fact330 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  have _h662 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h664 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact965 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact331 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic16 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact332 : ¬(CompactSpace (sp70)) :=
  have _h669 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h670 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact958 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact333 : ¬(CompactSpace (sp69)) :=
  propLogic16 _ _ _ fact332 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact334 : ¬(LocallyCompactSpace (sp70)) :=
  have _h675 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h676 : Nonempty ℚ := condition329
  propLogic83 _ _ _ Shared03.fact919 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact335 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic16 _ _ _ fact334 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact336 : ¬(PrespectralSpace (sp70)) :=
  have _h681 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h682 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact959 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact337 : ¬(PrespectralSpace (sp69)) :=
  propLogic16 _ _ _ fact336 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact338 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact925 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h689 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h690 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact967 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic16 _ _ _ fact339 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact787 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact342 : ¬(Finite (sp69)) :=
  propLogic20 _ _ _ Shared03.fact763 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact343 : Countable (sp69) :=
  propLogic22 _ _ _ Shared03.fact745 Shared03.fact929 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact344 : FirstCountableTopology (sp70) :=
  propLogic21 _ _ _ Shared03.fact1296 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact345 : FirstCountableTopology (sp69) :=
  propLogic22 _ _ _ Shared03.fact766 fact344 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact346 : SecondCountableTopology (sp70) :=
  propLogic21 _ _ _ Shared03.fact926 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact347 : SecondCountableTopology (sp69) :=
  propLogic22 _ _ _ Shared03.fact765 fact346 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact348 : ¬(BaireSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact748 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact349 : T0Space (sp69) :=
  propLogic22 _ _ _ Shared03.fact779 Shared03.fact945 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact350 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h712 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h713 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact953 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact351 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h716 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h717 : Nonempty ℚ := condition329
  propLogic49 _ _ _ _ _ Shared03.fact968 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact352 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h720 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h721 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact955 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact353 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h724 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h725 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact954 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact354 : ¬(Finite (sp70)) :=
  have _h728 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h729 : Nonempty ℚ := condition329
  propLogic25 _ _ _ Shared03.fact966 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact355 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic13 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact356 : ¬(T1Space (sp17)) :=
  propLogic13 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact357 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic13 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact358 : ¬(T2Space (sp17)) :=
  propLogic13 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact359 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact843 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact360 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic17 _ _ _ fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact361 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact858 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact362 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic17 _ _ _ fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact363 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact852 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact364 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic17 _ _ _ fact363 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact365 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic13 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact366 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact851 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact367 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic17 _ _ _ fact366 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact368 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic16 _ _ _ fact297 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic17 _ _ _ fact368 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic16 _ _ _ fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact371 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic17 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic42 _ _ _ Shared03.fact1295 Shared03.fact187 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1040 fact372 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact374 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic23 _ _ _ Shared03.fact180 fact373 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact375 : ¬(CompactSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact376 : ¬(CompactSpace (sp17)) :=
  propLogic17 _ _ _ fact375 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact377 : LocallyCompactSpace (sp66) :=
  propLogic42 _ _ _ Shared03.fact1294 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : LocallyCompactSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1039 fact377 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact379 : LocallyCompactSpace (sp17) :=
  propLogic23 _ _ _ Shared03.fact179 fact378 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact380 : PrespectralSpace (sp66) :=
  propLogic42 _ _ _ Shared03.fact1293 Shared03.fact1037 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : PrespectralSpace (sp46) :=
  propLogic22 _ _ _ Shared03.fact1036 fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact382 : PrespectralSpace (sp17) :=
  propLogic23 _ _ _ Shared03.fact389 fact381 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact383 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact836 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact384 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic17 _ _ _ fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact385 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact386 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic17 _ _ _ fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact387 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic13 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact388 : ¬(Finite (sp17)) :=
  propLogic13 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact389 : Countable (sp46) :=
  propLogic22 _ _ _ Shared03.fact1062 Shared02.fact842 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact390 : Countable (sp17) :=
  propLogic23 _ _ _ Shared03.fact192 fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact391 : FirstCountableTopology (sp46) :=
  propLogic22 _ _ _ Shared03.fact1045 fact312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact392 : FirstCountableTopology (sp17) :=
  propLogic23 _ _ _ Shared03.fact392 fact391 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact393 : SecondCountableTopology (sp46) :=
  propLogic22 _ _ _ Shared03.fact1063 fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact394 : SecondCountableTopology (sp17) :=
  propLogic23 _ _ _ Shared03.fact391 fact393 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact395 : ¬(BaireSpace (sp46)) :=
  propLogic16 _ _ _ Shared02.fact834 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact396 : ¬(BaireSpace (sp17)) :=
  propLogic17 _ _ _ fact395 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact397 : T0Space (sp46) :=
  propLogic22 _ _ _ Shared03.fact1070 Shared02.fact855 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact398 : T0Space (sp17) :=
  propLogic23 _ _ _ Shared03.fact240 fact397 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact399 : TopologyByExample.TDSpace (sp46) :=
  propLogic22 _ _ _ Shared02.fact249 Shared02.fact853 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact400 : ¬(T1Space (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact401 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact402 : ¬(T2Space (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact403 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic16 _ _ _ fact294 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact404 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact405 : ¬(Finite (sp46)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact406 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact234 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact407 : ¬(T1Space (sp42)) :=
  propLogic20 _ _ _ Shared03.fact395 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact408 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact393 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact409 : ¬(T2Space (sp42)) :=
  propLogic20 _ _ _ Shared03.fact396 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact410 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact843 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact411 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact858 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact412 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact852 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact413 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic20 _ _ _ Shared03.fact383 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact851 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact415 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic16 _ _ _ fact297 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact416 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic16 _ _ _ fact299 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact417 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic22 _ _ _ Shared03.fact180 fact372 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact418 : CompactSpace (sp42) :=
  propLogic22 _ _ _ Shared03.fact165 Shared02.fact838 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact419 : LocallyCompactSpace (sp42) :=
  propLogic22 _ _ _ Shared03.fact179 fact377 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact420 : PrespectralSpace (sp42) :=
  propLogic22 _ _ _ Shared03.fact389 fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact421 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact836 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact422 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic16 _ _ _ fact306 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact423 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic20 _ _ _ Shared03.fact398 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact424 : ¬(Finite (sp42)) :=
  propLogic20 _ _ _ Shared03.fact390 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact425 : Countable (sp42) :=
  propLogic22 _ _ _ Shared03.fact192 Shared02.fact842 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact426 : FirstCountableTopology (sp42) :=
  propLogic22 _ _ _ Shared03.fact392 fact312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact427 : SecondCountableTopology (sp42) :=
  propLogic22 _ _ _ Shared03.fact391 fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact428 : ¬(BaireSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact834 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact429 : T0Space (sp42) :=
  propLogic22 _ _ _ Shared03.fact240 Shared02.fact855 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact430 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact911 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact431 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ _ fact430 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact432 : ¬(T1Space (sp2)) :=
  propLogic20 _ _ _ Shared02.fact958 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact433 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact933 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact434 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ Shared02.fact960 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact435 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact928 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact436 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact961 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact437 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact954 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact438 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic17 _ _ _ Shared03.fact885 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact439 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ _ fact438 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact440 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic23 _ _ _ fact8 Shared03.fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact441 : TopologyByExample.ScottTopologySpace (sp2) :=
  propLogic22 _ _ _ Shared02.fact947 fact440 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact442 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact888 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic16 _ _ _ fact442 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic13 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic16 _ _ _ fact444 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact446 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic23 _ _ _ fact18 Shared03.fact901 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact447 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic22 _ _ _ Shared02.fact924 fact446 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact448 : ¬(CompactSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact915 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact449 : LocallyCompactSpace (sp27) :=
  propLogic23 _ _ _ fact17 Shared03.fact905 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact450 : LocallyCompactSpace (sp2) :=
  propLogic22 _ _ _ Shared02.fact934 fact449 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact451 : ¬(PrespectralSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact899 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact452 : ¬(PrespectralSpace (sp2)) :=
  propLogic16 _ _ _ fact451 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact453 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact896 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact454 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic16 _ _ _ fact453 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact455 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact936 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact456 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic20 _ _ _ Shared02.fact964 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact457 : ¬(Finite (sp2)) :=
  propLogic20 _ _ _ Shared02.fact929 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact458 : ¬(Countable (sp2)) :=
  propLogic20 _ _ _ Shared02.fact926 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact459 : ¬(FirstCountableTopology (sp27)) :=
  propLogic13 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact460 : ¬(FirstCountableTopology (sp2)) :=
  propLogic16 _ _ _ fact459 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact461 : ¬(SecondCountableTopology (sp2)) :=
  propLogic20 _ _ _ Shared02.fact950 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact462 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
private theorem fact463 : BaireSpace (sp27) :=
  propLogic23 _ _ _ fact462 Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact464 : BaireSpace (sp2) :=
  propLogic22 _ _ _ Shared02.fact912 fact463 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact465 : T0Space (sp27) :=
  propLogic23 _ _ _ fact38 Shared03.fact912 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact466 : T0Space (sp2) :=
  propLogic22 _ _ _ Shared02.fact956 fact465 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact467 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic17 _ _ _ fact430 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition468 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h958 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h958
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition469 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h960 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h960
private theorem fact470 : ¬(T1Space (sp63)) :=
  have _h959 : Nonempty TopologyByExample.PosetTwoZeros := condition468
  have _h961 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition469
  propLogic15 _ _ _ Shared03.fact855 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact471 : ¬(T1Space (sp27)) :=
  propLogic17 _ _ _ fact470 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact472 : ¬(T1Space (sp13)) :=
  propLogic17 _ _ _ fact471 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact473 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h968 : Nonempty TopologyByExample.PosetTwoZeros := condition468
  have _h969 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition469
  propLogic47 _ _ _ Shared03.fact843 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact474 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic17 _ _ _ fact473 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic17 _ _ _ fact474 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact476 : ¬(T2Space (sp63)) :=
  have _h976 : Nonempty TopologyByExample.PosetTwoZeros := condition468
  have _h977 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition469
  propLogic15 _ _ _ Shared03.fact857 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact477 : ¬(T2Space (sp27)) :=
  propLogic17 _ _ _ fact476 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact478 : ¬(T2Space (sp13)) :=
  propLogic17 _ _ _ fact477 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact479 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
private theorem fact480 : TopologyByExample.DSpace (sp27) :=
  propLogic23 _ _ _ fact479 Shared03.fact902 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact481 : TopologyByExample.DSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact304 fact480 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact482 : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
private theorem fact483 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic3 _ _ fact482 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact484 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic23 _ _ _ fact483 Shared03.fact913 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact485 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact313 fact484 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact486 : TopologyByExample.SoberSpace (sp27) :=
  propLogic23 _ _ _ fact482 Shared03.fact909 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact487 : TopologyByExample.SoberSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact310 fact486 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact488 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic17 _ _ _ fact438 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact489 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact308 fact440 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact490 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic17 _ _ _ fact442 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact491 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic17 _ _ _ fact444 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact492 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact301 fact446 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact493 : ¬(CompactSpace (sp13)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact494 : LocallyCompactSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact300 fact449 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact495 : ¬(PrespectralSpace (sp13)) :=
  propLogic17 _ _ _ fact451 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact496 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic17 _ _ _ fact453 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact497 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact498 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1018 : Nonempty TopologyByExample.PosetTwoZeros := condition468
  have _h1019 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition469
  propLogic15 _ _ _ Shared03.fact862 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact499 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic17 _ _ _ fact498 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact500 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic17 _ _ _ fact499 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact501 : ¬(Finite (sp13)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact502 : ¬(Countable (sp13)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact503 : ¬(FirstCountableTopology (sp13)) :=
  propLogic17 _ _ _ fact459 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact504 : ¬(SecondCountableTopology (sp13)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact505 : BaireSpace (sp13) :=
  propLogic23 _ _ _ Shared03.fact289 fact463 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact506 : T0Space (sp13) :=
  propLogic23 _ _ _ Shared03.fact311 fact465 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact507 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic16 _ _ _ fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact508 : ¬(T1Space (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1173 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact509 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact510 : ¬(T2Space (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1175 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact511 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1146 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact512 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact513 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1169 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact514 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ _ fact438 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact515 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic22 _ _ _ Shared03.fact1159 fact440 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact516 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic16 _ _ _ fact442 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact517 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic16 _ _ _ fact444 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact518 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic22 _ _ _ Shared03.fact1140 fact446 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact519 : CompactSpace (sp27) :=
  propLogic23 _ _ _ fact130 Shared03.fact898 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact520 : CompactSpace (sp5) :=
  propLogic22 _ _ _ Shared03.fact1275 fact519 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact521 : LocallyCompactSpace (sp5) :=
  propLogic22 _ _ _ Shared03.fact1139 fact449 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact522 : ¬(PrespectralSpace (sp5)) :=
  propLogic16 _ _ _ fact451 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact523 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ _ fact453 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic17 _ _ _ Shared03.fact906 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact525 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic16 _ _ _ fact524 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact526 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact527 : ¬(Finite (sp5)) :=
  propLogic20 _ _ _ Shared03.fact1148 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact528 : ¬(Countable (sp63)) :=
  have _h1080 : Nonempty TopologyByExample.PosetTwoZeros := condition468
  have _h1081 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition469
  propLogic25 _ _ _ Shared03.fact882 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact529 : ¬(Countable (sp27)) :=
  propLogic17 _ _ _ fact528 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact530 : ¬(Countable (sp5)) :=
  propLogic16 _ _ _ fact529 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact531 : ¬(FirstCountableTopology (sp5)) :=
  propLogic16 _ _ _ fact459 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact532 : ¬(SecondCountableTopology (sp27)) :=
  propLogic13 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact533 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ _ fact532 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact534 : BaireSpace (sp5) :=
  propLogic22 _ _ _ Shared03.fact1126 fact463 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact535 : T0Space (sp5) :=
  propLogic22 _ _ _ Shared03.fact1167 fact465 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact536 : ¬(Finite (sp63)) :=
  have _h1097 : Nonempty TopologyByExample.PosetTwoZeros := condition468
  have _h1098 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition469
  propLogic15 _ _ _ Shared02.fact723 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact537 : ¬(Finite (sp27)) :=
  propLogic17 _ _ _ fact536 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact538 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic16 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact539 : ¬(T1Space (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1173 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact541 : ¬(T2Space (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1175 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact542 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1146 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact543 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1169 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic16 _ _ _ fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact546 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic22 _ _ _ Shared03.fact1159 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic16 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic16 _ _ _ fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact549 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic22 _ _ _ Shared03.fact1140 fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact550 : ¬(CompactSpace (sp15)) :=
  propLogic16 _ _ _ fact88 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact551 : LocallyCompactSpace (sp15) :=
  propLogic22 _ _ _ Shared03.fact1139 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact552 : PrespectralSpace (sp15) :=
  propLogic22 _ _ _ Shared03.fact1135 fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact553 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic16 _ _ _ fact94 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic16 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact556 : ¬(Finite (sp15)) :=
  propLogic20 _ _ _ Shared03.fact1148 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact557 : ¬(Countable (sp15)) :=
  propLogic16 _ _ _ fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact558 : ¬(FirstCountableTopology (sp15)) :=
  propLogic16 _ _ _ fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact559 : ¬(SecondCountableTopology (sp15)) :=
  propLogic16 _ _ _ fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact560 : BaireSpace (sp47) :=
  propLogic23 _ _ _ fact462 Shared03.fact832 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact561 : BaireSpace (sp15) :=
  propLogic22 _ _ _ Shared03.fact1126 fact560 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact562 : T0Space (sp15) :=
  propLogic22 _ _ _ Shared03.fact1167 fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact563 : ¬(T1Space (sp47)) :=
  propLogic17 _ _ _ Shared03.fact856 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact844 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact565 : ¬(T2Space (sp47)) :=
  propLogic17 _ _ _ Shared03.fact858 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact566 : TopologyByExample.DSpace (sp47) :=
  propLogic23 _ _ _ fact479 Shared03.fact840 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact567 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic23 _ _ _ fact483 Shared03.fact859 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact568 : TopologyByExample.SoberSpace (sp47) :=
  propLogic23 _ _ _ fact482 Shared03.fact850 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic17 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact570 : ¬(Finite (sp47)) :=
  propLogic17 _ _ _ Shared03.fact841 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact571 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic25 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact572 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic17 _ _ _ fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact573 : ¬(T1Space (sp30)) :=
  propLogic13 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact574 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact843 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact575 : ¬(T2Space (sp30)) :=
  propLogic13 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact576 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1146 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact577 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic17 _ _ _ fact576 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact579 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic17 _ _ _ fact578 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact580 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1169 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact581 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic17 _ _ _ fact580 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact582 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic25 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic17 _ _ _ fact582 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact584 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1159 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact585 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact488 fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact586 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic25 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact587 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic17 _ _ _ fact586 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact588 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact589 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic17 _ _ _ fact588 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact590 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1140 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact591 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact176 fact590 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact592 : CompactSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1275 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact593 : CompactSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact163 fact592 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact594 : LocallyCompactSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1139 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact595 : LocallyCompactSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact175 fact594 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact596 : PrespectralSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1135 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact597 : PrespectralSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact836 fact596 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact598 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact157 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact599 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact600 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic13 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact601 : ¬(Finite (sp30)) :=
  propLogic13 _ _ _ Shared02.fact723 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact602 : ¬(Countable (sp56)) :=
  propLogic25 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact603 : ¬(Countable (sp30)) :=
  propLogic17 _ _ _ fact602 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact604 : ¬(FirstCountableTopology (sp56)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact605 : ¬(FirstCountableTopology (sp30)) :=
  propLogic17 _ _ _ fact604 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact606 : ¬(SecondCountableTopology (sp56)) :=
  propLogic25 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact607 : ¬(SecondCountableTopology (sp30)) :=
  propLogic17 _ _ _ fact606 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact608 : BaireSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1126 fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact609 : BaireSpace (sp30) :=
  propLogic23 _ _ _ Shared03.fact830 fact608 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact610 : T0Space (sp56) :=
  propLogic62 _ _ _ Shared03.fact1167 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact611 : T0Space (sp30) :=
  propLogic23 _ _ _ Shared03.fact239 fact610 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact612 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic25 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact613 : ¬(T1Space (sp60)) :=
  propLogic15 _ _ _ Shared03.fact855 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact614 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic15 _ _ _ Shared03.fact843 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact615 : ¬(T2Space (sp60)) :=
  propLogic15 _ _ _ Shared03.fact857 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact616 : TopologyByExample.DSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact487 fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact617 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic62 _ _ _ Shared01.fact1257 fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact618 : TopologyByExample.SoberSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact849 fact482 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact619 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic25 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact620 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic25 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact621 : CompactSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact163 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact622 : PrespectralSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact836 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact623 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic15 _ _ _ Shared03.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact624 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic15 _ _ _ Shared03.fact862 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact625 : ¬(Finite (sp60)) :=
  propLogic15 _ _ _ Shared02.fact723 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact626 : ¬(Countable (sp60)) :=
  propLogic25 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact627 : BaireSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact830 fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1037 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp56)))
private theorem fact629 : ¬(T1Space (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1039 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp56)))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1031 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp56)))
private theorem fact631 : ¬(T2Space (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1041 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp56)))
private theorem fact632 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic16 _ _ _ fact576 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp56)))
private theorem fact633 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ _ fact578 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp56)))
private theorem fact634 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ _ fact580 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp56)))
private theorem fact635 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1003 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp56)))
private theorem fact636 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic22 _ _ _ Shared02.fact1035 fact584 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp56)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1006 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp56)))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic16 _ _ _ fact588 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp56)))
private theorem fact639 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic22 _ _ _ Shared02.fact1022 fact590 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp56)))
private theorem fact640 : ¬(CompactSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1019 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp56)))
private theorem fact641 : LocallyCompactSpace (sp9) :=
  propLogic22 _ _ _ Shared02.fact1032 fact594 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp56)))
private theorem fact642 : ¬(PrespectralSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1020 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp56)))
private theorem fact643 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic62 _ _ _ Shared02.fact1236 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact644 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic22 _ _ _ Shared02.fact1018 fact643 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp56)))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1033 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp56)))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1043 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp56)))
private theorem fact647 : ¬(Finite (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1024 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp56)))
private theorem fact648 : ¬(Countable (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1023 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp56)))
private theorem fact649 : ¬(FirstCountableTopology (sp9)) :=
  propLogic16 _ _ _ fact604 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp56)))
private theorem fact650 : ¬(SecondCountableTopology (sp9)) :=
  propLogic20 _ _ _ Shared02.fact1036 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp56)))
private theorem fact651 : BaireSpace (sp9) :=
  propLogic22 _ _ _ Shared02.fact1013 fact608 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp56)))
private theorem fact652 : T0Space (sp9) :=
  propLogic22 _ _ _ Shared02.fact1038 fact610 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp56)))
private theorem fact653 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic16 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact654 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic17 _ _ _ fact653 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact655 : ¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact656 : ¬(T1Space (sp54)) :=
  propLogic16 _ _ _ fact655 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact657 : ¬(T1Space (sp35)) :=
  propLogic17 _ _ _ fact656 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact658 : ¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact141 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact659 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic32 _ _ _ fact15 fact658 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact660 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic16 _ _ _ fact659 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact661 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic17 _ _ _ fact660 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact662 : ¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact655 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact663 : ¬(T2Space (sp54)) :=
  propLogic16 _ _ _ fact662 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact664 : ¬(T2Space (sp35)) :=
  propLogic17 _ _ _ fact663 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact665 : TopologyByExample.DSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact891 fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact666 : TopologyByExample.DSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact304 fact665 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact667 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact893 fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact668 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact313 fact667 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact669 : TopologyByExample.SoberSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact892 fact482 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact670 : TopologyByExample.SoberSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact310 fact669 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact671 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic16 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact672 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic17 _ _ _ fact671 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact673 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact1122 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact674 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact308 fact673 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact675 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic16 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact676 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic17 _ _ _ fact675 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact677 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic16 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact678 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic17 _ _ _ fact677 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact900 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact680 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact301 fact679 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact681 : ¬(CompactSpace (sp35)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact682 : LocallyCompactSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact890 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact683 : LocallyCompactSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact300 fact682 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact684 : ¬(PrespectralSpace (sp54)) :=
  propLogic20 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact685 : ¬(PrespectralSpace (sp35)) :=
  propLogic17 _ _ _ fact684 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact686 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact1119 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact687 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact294 fact686 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact689 : ¬(TotallySeparatedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic2 _ _ fact662 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact690 : ¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic39 _ _ _ fact38 fact689 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic16 _ _ _ fact690 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact692 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic17 _ _ _ fact691 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact693 : ¬(Finite (sp35)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact694 : ¬(Countable (sp35)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact695 : ¬(FirstCountableTopology (sp54)) :=
  propLogic16 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact696 : ¬(FirstCountableTopology (sp35)) :=
  propLogic17 _ _ _ fact695 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact697 : ¬(SecondCountableTopology (sp35)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact698 : BaireSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact1117 fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact699 : BaireSpace (sp35) :=
  propLogic23 _ _ _ Shared03.fact289 fact698 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact700 : T0Space (sp54) :=
  propLogic22 _ _ _ Shared03.fact880 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact701 : T0Space (sp35) :=
  propLogic23 _ _ _ Shared03.fact311 fact700 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact702 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic17 _ _ _ fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact703 : ¬(T1Space (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1173 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact704 : ¬(T1Space (sp25)) :=
  propLogic17 _ _ _ fact703 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact706 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic17 _ _ _ fact705 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact707 : ¬(T2Space (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1175 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact708 : ¬(T2Space (sp25)) :=
  propLogic17 _ _ _ fact707 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact709 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic17 _ _ _ fact576 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact710 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic17 _ _ _ fact578 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact711 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic17 _ _ _ fact580 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact712 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic17 _ _ _ fact582 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact713 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact1122 fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact714 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic17 _ _ _ fact586 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact715 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic17 _ _ _ fact588 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact716 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact900 fact590 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact717 : CompactSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact897 fact592 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact718 : LocallyCompactSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact890 fact594 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact719 : ¬(PrespectralSpace (sp25)) :=
  propLogic13 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact720 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact1119 fact643 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic13 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact722 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact723 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic17 _ _ _ fact722 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact724 : ¬(Finite (sp56)) :=
  propLogic15 _ _ _ Shared03.fact1148 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact725 : ¬(Finite (sp25)) :=
  propLogic17 _ _ _ fact724 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact726 : ¬(Countable (sp25)) :=
  propLogic17 _ _ _ fact602 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact727 : ¬(FirstCountableTopology (sp25)) :=
  propLogic17 _ _ _ fact604 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact728 : ¬(SecondCountableTopology (sp25)) :=
  propLogic17 _ _ _ fact606 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact729 : BaireSpace (sp25) :=
  propLogic23 _ _ _ Shared03.fact1117 fact608 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact730 : T0Space (sp25) :=
  propLogic23 _ _ _ Shared03.fact880 fact610 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact731 : CompactSpace (sp54) :=
  propLogic22 _ _ _ Shared03.fact897 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic20 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact733 : ¬(Finite (sp54)) :=
  propLogic16 _ _ _ fact658 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact734 : ¬(Countable (sp54)) :=
  propLogic16 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact735 : ¬(SecondCountableTopology (sp54)) :=
  propLogic16 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact736 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic17 _ _ _ fact571 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact737 : ¬(T1Space (sp39)) :=
  propLogic17 _ _ _ fact703 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact738 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic17 _ _ _ fact705 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact739 : ¬(T2Space (sp39)) :=
  propLogic17 _ _ _ fact707 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact740 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic17 _ _ _ fact576 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact741 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic17 _ _ _ fact578 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact742 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic17 _ _ _ fact580 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact743 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic17 _ _ _ fact582 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact744 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact308 fact584 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact745 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic17 _ _ _ fact586 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact746 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic17 _ _ _ fact588 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact747 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact301 fact590 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact748 : ¬(CompactSpace (sp39)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact749 : LocallyCompactSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact300 fact594 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact750 : PrespectralSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact297 fact596 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact751 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact294 fact643 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact752 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact753 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic17 _ _ _ fact722 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact754 : ¬(Finite (sp39)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact755 : ¬(Countable (sp39)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact756 : ¬(FirstCountableTopology (sp39)) :=
  propLogic17 _ _ _ fact604 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact757 : ¬(SecondCountableTopology (sp39)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact758 : BaireSpace (sp39) :=
  propLogic23 _ _ _ Shared03.fact289 fact608 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact759 : T0Space (sp39) :=
  propLogic23 _ _ _ Shared03.fact311 fact610 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact760 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic16 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact761 : ¬(T1Space (sp67)) :=
  propLogic16 _ _ _ fact655 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic16 _ _ _ fact659 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact763 : ¬(T2Space (sp67)) :=
  propLogic16 _ _ _ fact662 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact764 : TopologyByExample.DSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact304 fact479 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact765 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact313 fact483 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact766 : TopologyByExample.SoberSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact310 fact482 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact767 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic16 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact768 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact308 fact8 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact769 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic16 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact770 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic16 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact771 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact301 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact772 : ¬(CompactSpace (sp67)) :=
  propLogic20 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact773 : LocallyCompactSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact300 fact17 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact774 : PrespectralSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact297 fact16 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact775 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact294 fact167 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic20 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic16 _ _ _ fact690 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact778 : ¬(Finite (sp67)) :=
  propLogic20 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact779 : ¬(Countable (sp67)) :=
  propLogic20 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact780 : ¬(FirstCountableTopology (sp67)) :=
  propLogic16 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact781 : ¬(SecondCountableTopology (sp67)) :=
  propLogic20 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact782 : BaireSpace (sp67) :=
  propLogic22 _ _ _ Shared03.fact289 fact462 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact783 : T0Space (sp67) :=
  propLogic22 _ _ _ Shared03.fact311 fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact784 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic17 _ _ _ fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact785 : ¬(T1Space (sp12)) :=
  propLogic13 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact787 : ¬(T2Space (sp12)) :=
  propLogic13 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact788 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic17 _ _ _ fact576 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ _ fact578 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ _ fact580 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact791 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic17 _ _ _ fact582 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact792 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact1008 fact584 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic17 _ _ _ fact586 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic17 _ _ _ fact588 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact795 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic23 _ _ _ Shared01.fact280 fact590 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact796 : CompactSpace (sp12) :=
  propLogic23 _ _ _ Shared01.fact271 fact592 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact797 : LocallyCompactSpace (sp12) :=
  propLogic23 _ _ _ Shared01.fact293 fact594 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact798 : PrespectralSpace (sp12) :=
  propLogic23 _ _ _ Shared01.fact275 fact596 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact799 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic23 _ _ _ Shared03.fact988 fact643 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact284 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact802 : ¬(Finite (sp12)) :=
  propLogic13 _ _ _ Shared01.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact803 : ¬(Countable (sp12)) :=
  propLogic13 _ _ _ Shared01.fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact804 : ¬(FirstCountableTopology (sp12)) :=
  propLogic17 _ _ _ fact604 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact805 : ¬(SecondCountableTopology (sp12)) :=
  propLogic13 _ _ _ Shared03.fact1015 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact806 : BaireSpace (sp12) :=
  propLogic23 _ _ _ Shared01.fact265 fact608 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact807 : T0Space (sp12) :=
  propLogic23 _ _ _ Shared03.fact1023 fact610 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact808 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic25 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact809 : ¬(T1Space (sp44)) :=
  propLogic15 _ _ _ Shared01.fact308 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact292 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact811 : ¬(T2Space (sp44)) :=
  propLogic15 _ _ _ Shared01.fact310 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact812 : TopologyByExample.DSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact283 fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact813 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact314 fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact814 : TopologyByExample.SoberSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact302 fact482 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic25 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact816 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic62 _ _ _ Shared03.fact1008 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic25 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact819 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact280 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact820 : CompactSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact271 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact821 : LocallyCompactSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact293 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact822 : PrespectralSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact275 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact823 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic62 _ _ _ Shared03.fact988 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact284 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic15 _ _ _ Shared01.fact321 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact826 : ¬(Finite (sp44)) :=
  propLogic15 _ _ _ Shared01.fact285 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact827 : ¬(Countable (sp44)) :=
  propLogic15 _ _ _ Shared01.fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact828 : ¬(FirstCountableTopology (sp44)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact829 : ¬(SecondCountableTopology (sp44)) :=
  propLogic15 _ _ _ Shared03.fact1015 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact830 : BaireSpace (sp44) :=
  propLogic62 _ _ _ Shared01.fact265 fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact831 : T0Space (sp44) :=
  propLogic62 _ _ _ Shared03.fact1023 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact832 : TopologicalSpace.NoetherianSpace (sp56) :=
  propLogic62 _ _ _ Shared03.fact1134 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact833 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact990 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact834 : ¬(T1Space (sp3)) :=
  propLogic20 _ _ _ Shared02.fact993 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact835 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact985 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact836 : ¬(T2Space (sp3)) :=
  propLogic20 _ _ _ Shared02.fact995 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic20 _ _ _ Shared02.fact967 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact838 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact970 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact839 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact973 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact840 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact1140 Shared03.fact901 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact841 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact978 fact840 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact842 : ¬(CompactSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact974 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact843 : LocallyCompactSpace (sp32) :=
  propLogic22 _ _ _ Shared03.fact1139 Shared03.fact905 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact844 : LocallyCompactSpace (sp3) :=
  propLogic22 _ _ _ Shared02.fact986 fact843 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact845 : ¬(PrespectralSpace (sp32)) :=
  propLogic16 _ _ _ Shared03.fact899 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact846 : ¬(PrespectralSpace (sp3)) :=
  propLogic16 _ _ _ fact845 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact847 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact987 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact848 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic20 _ _ _ Shared02.fact998 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact849 : ¬(Finite (sp3)) :=
  propLogic20 _ _ _ Shared02.fact980 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact850 : ¬(Countable (sp3)) :=
  propLogic20 _ _ _ Shared02.fact979 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact851 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic17 _ _ _ Shared00.fact1157 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact852 : ¬(T1Space (sp29)) :=
  propLogic17 _ _ _ fact470 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact853 : ¬(T1Space (sp14)) :=
  propLogic17 _ _ _ fact852 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic17 _ _ _ fact473 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact855 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic17 _ _ _ fact854 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact856 : ¬(T2Space (sp29)) :=
  propLogic17 _ _ _ fact476 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact857 : ¬(T2Space (sp14)) :=
  propLogic17 _ _ _ fact856 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact858 : TopologyByExample.DSpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact304 Shared00.fact1144 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact859 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact313 Shared00.fact1162 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact860 : TopologyByExample.SoberSpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact310 Shared00.fact1154 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact861 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic17 _ _ _ Shared00.fact1124 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact862 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact308 Shared00.fact1151 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact863 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic17 _ _ _ Shared00.fact1128 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact864 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic17 _ _ _ Shared00.fact1131 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact865 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact301 Shared00.fact1141 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact866 : ¬(CompactSpace (sp14)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact867 : LocallyCompactSpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact300 Shared00.fact1148 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact868 : ¬(PrespectralSpace (sp14)) :=
  propLogic17 _ _ _ Shared00.fact1138 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact869 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic17 _ _ _ Shared00.fact1133 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact870 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact871 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic17 _ _ _ fact498 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact872 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic17 _ _ _ fact871 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact873 : ¬(Finite (sp14)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact874 : ¬(Countable (sp14)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact875 : FirstCountableTopology (sp14) :=
  propLogic23 _ _ _ Shared03.fact305 Shared00.fact1146 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact876 : ¬(SecondCountableTopology (sp14)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact877 : BaireSpace (sp14) :=
  propLogic23 _ _ _ Shared03.fact289 Shared00.fact1130 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact878 : T0Space (sp14) :=
  propLogic23 _ _ _ Shared03.fact311 Shared00.fact1159 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact879 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic16 _ _ _ Shared03.fact911 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact880 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic17 _ _ _ fact879 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact881 : ¬(T1Space (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1173 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact882 : ¬(T1Space (sp18)) :=
  propLogic17 _ _ _ fact881 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact883 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic17 _ _ _ fact883 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact885 : ¬(T2Space (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1175 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact886 : ¬(T2Space (sp18)) :=
  propLogic17 _ _ _ fact885 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact887 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact1218 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact888 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact1233 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact889 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact1228 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact890 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic16 _ _ _ Shared03.fact885 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic17 _ _ _ fact890 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact892 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact308 Shared03.fact1224 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic16 _ _ _ Shared03.fact888 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact894 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic17 _ _ _ fact893 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact895 : TopologyByExample.CSpace (sp32) :=
  propLogic22 _ _ _ Shared01.fact359 Shared03.fact895 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact896 : TopologyByExample.CSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact290 fact895 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact897 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact301 fact840 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact898 : ¬(CompactSpace (sp18)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact899 : LocallyCompactSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact300 fact843 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact900 : ¬(PrespectralSpace (sp18)) :=
  propLogic17 _ _ _ fact845 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact901 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic17 _ _ _ Shared03.fact1216 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact904 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic17 _ _ _ fact903 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact905 : ¬(Finite (sp18)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact906 : ¬(Countable (sp18)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact907 : FirstCountableTopology (sp18) :=
  propLogic23 _ _ _ Shared03.fact305 Shared03.fact1221 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact908 : ¬(SecondCountableTopology (sp18)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact909 : BaireSpace (sp18) :=
  propLogic23 _ _ _ Shared03.fact289 Shared03.fact1214 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact910 : T0Space (sp18) :=
  propLogic23 _ _ _ Shared03.fact311 Shared03.fact1231 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact911 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact911 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact912 : ¬(T1Space (sp50)) :=
  propLogic17 _ _ _ fact470 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact913 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic17 _ _ _ fact473 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact914 : ¬(T2Space (sp50)) :=
  propLogic17 _ _ _ fact476 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact915 : TopologyByExample.DSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact304 Shared03.fact902 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact916 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact313 Shared03.fact913 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact917 : TopologyByExample.SoberSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact310 Shared03.fact909 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact918 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic17 _ _ _ Shared03.fact885 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact919 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact308 Shared03.fact907 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact920 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact888 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact921 : TopologyByExample.CSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact290 Shared03.fact895 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact922 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact301 Shared03.fact901 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact923 : ¬(CompactSpace (sp50)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact924 : LocallyCompactSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact300 Shared03.fact905 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact925 : ¬(PrespectralSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact899 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact926 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic17 _ _ _ Shared03.fact896 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic17 _ _ _ fact498 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact929 : ¬(Finite (sp50)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact930 : ¬(Countable (sp50)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact931 : FirstCountableTopology (sp50) :=
  propLogic23 _ _ _ Shared03.fact305 Shared03.fact904 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact932 : ¬(SecondCountableTopology (sp50)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact933 : BaireSpace (sp50) :=
  propLogic23 _ _ _ Shared03.fact289 Shared03.fact894 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact934 : T0Space (sp50) :=
  propLogic23 _ _ _ Shared03.fact311 Shared03.fact912 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact935 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic13 _ _ _ Shared03.fact910 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact936 : ¬(T1Space (sp22)) :=
  propLogic17 _ _ _ Shared00.fact588 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact937 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact578 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact938 : ¬(T2Space (sp22)) :=
  propLogic17 _ _ _ Shared00.fact589 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact939 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact574 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact940 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact590 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact941 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact584 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact942 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic13 _ _ _ Shared03.fact883 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact943 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact582 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact944 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic13 _ _ _ Shared03.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact945 : TopologyByExample.CSpace (sp22) :=
  propLogic23 _ _ _ Shared03.fact889 Shared00.fact566 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact946 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic23 _ _ _ Shared03.fact900 Shared00.fact572 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact947 : CompactSpace (sp22) :=
  propLogic23 _ _ _ Shared03.fact897 Shared00.fact569 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact948 : LocallyCompactSpace (sp22) :=
  propLogic23 _ _ _ Shared03.fact890 Shared00.fact579 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact949 : ¬(PrespectralSpace (sp22)) :=
  propLogic13 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact950 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact567 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact951 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact581 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact952 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic17 _ _ _ Shared00.fact591 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact953 : ¬(Finite (sp22)) :=
  propLogic17 _ _ _ Shared00.fact575 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact954 : ¬(Countable (sp22)) :=
  propLogic17 _ _ _ Shared00.fact573 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact955 : FirstCountableTopology (sp22) :=
  propLogic23 _ _ _ Shared03.fact903 Shared00.fact577 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact956 : ¬(SecondCountableTopology (sp22)) :=
  propLogic17 _ _ _ Shared00.fact583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact957 : BaireSpace (sp22) :=
  propLogic23 _ _ _ Shared03.fact1117 Shared00.fact565 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact958 : T0Space (sp22) :=
  propLogic23 _ _ _ Shared03.fact880 Shared00.fact587 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact959 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1037 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact960 : ¬(T1Space (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1039 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact961 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1031 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact962 : ¬(T2Space (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1041 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact963 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1003 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1006 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic16 _ _ _ Shared00.fact1096 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact966 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic22 _ _ _ Shared02.fact1022 Shared00.fact1103 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact967 : ¬(CompactSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1019 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact968 : LocallyCompactSpace (sp10) :=
  propLogic22 _ _ _ Shared02.fact1032 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact969 : ¬(PrespectralSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1020 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1033 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact971 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1043 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact972 : ¬(Finite (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1024 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact973 : ¬(Countable (sp10)) :=
  propLogic20 _ _ _ Shared02.fact1023 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact974 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic17 _ _ _ Shared01.fact1385 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact975 : ¬(T1Space (sp55)) :=
  propLogic16 _ _ _ Shared02.fact992 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact976 : ¬(T1Space (sp37)) :=
  propLogic17 _ _ _ fact975 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact977 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact984 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact978 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic17 _ _ _ fact977 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact979 : ¬(T2Space (sp55)) :=
  propLogic16 _ _ _ Shared02.fact994 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact980 : ¬(T2Space (sp37)) :=
  propLogic17 _ _ _ fact979 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact981 : TopologyByExample.DSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact304 Shared01.fact1378 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact982 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact313 Shared01.fact1388 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact983 : TopologyByExample.SoberSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact310 Shared01.fact1384 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic17 _ _ _ Shared01.fact1363 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact985 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact308 Shared01.fact1382 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact986 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic17 _ _ _ Shared01.fact1364 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact987 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic17 _ _ _ Shared01.fact1367 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact988 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact301 Shared01.fact1376 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact989 : ¬(CompactSpace (sp37)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact990 : LocallyCompactSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact300 Shared01.fact1380 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact991 : ¬(PrespectralSpace (sp37)) :=
  propLogic17 _ _ _ Shared01.fact1374 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact992 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact294 Shared01.fact1369 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact994 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic16 _ _ _ Shared02.fact997 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact995 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic17 _ _ _ fact994 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact996 : ¬(Finite (sp37)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact997 : ¬(Countable (sp37)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact998 : FirstCountableTopology (sp37) :=
  propLogic23 _ _ _ Shared03.fact305 Shared01.fact1379 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact999 : ¬(SecondCountableTopology (sp37)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1000 : BaireSpace (sp37) :=
  propLogic23 _ _ _ Shared03.fact289 Shared01.fact1366 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1001 : T0Space (sp37) :=
  propLogic23 _ _ _ Shared03.fact311 Shared01.fact1386 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1002 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact910 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1003 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic17 _ _ _ fact1002 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1004 : ¬(T1Space (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1173 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1005 : ¬(T1Space (sp43)) :=
  propLogic17 _ _ _ fact1004 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1006 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic17 _ _ _ fact1006 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1008 : ¬(T2Space (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1175 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1009 : ¬(T2Space (sp43)) :=
  propLogic17 _ _ _ fact1008 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1010 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1146 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1011 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic17 _ _ _ fact1010 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1012 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1168 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1013 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic17 _ _ _ fact1012 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1014 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1169 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic17 _ _ _ fact1014 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic20 _ _ _ Shared03.fact883 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1017 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic17 _ _ _ fact1016 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1018 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1122 Shared03.fact1159 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1019 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact308 fact1018 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1021 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic17 _ _ _ fact1020 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1022 : TopologyByExample.CSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact889 Shared01.fact359 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1023 : TopologyByExample.CSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact290 fact1022 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1024 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact900 Shared03.fact1140 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1025 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact301 fact1024 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1026 : ¬(CompactSpace (sp43)) :=
  propLogic13 _ _ _ Shared03.fact296 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1027 : LocallyCompactSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact890 Shared03.fact1139 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1028 : LocallyCompactSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact300 fact1027 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1029 : ¬(PrespectralSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1030 : ¬(PrespectralSpace (sp43)) :=
  propLogic17 _ _ _ fact1029 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1031 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1119 Shared02.fact1236 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1032 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact294 fact1031 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1034 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1179 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic17 _ _ _ fact1034 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1036 : ¬(Finite (sp43)) :=
  propLogic13 _ _ _ Shared03.fact295 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1037 : ¬(Countable (sp43)) :=
  propLogic13 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1038 : FirstCountableTopology (sp57) :=
  propLogic22 _ _ _ Shared03.fact903 Shared03.fact1150 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1039 : FirstCountableTopology (sp43) :=
  propLogic23 _ _ _ Shared03.fact305 fact1038 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1040 : ¬(SecondCountableTopology (sp43)) :=
  propLogic13 _ _ _ Shared03.fact309 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1041 : BaireSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact1117 Shared03.fact1126 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1042 : BaireSpace (sp43) :=
  propLogic23 _ _ _ Shared03.fact289 fact1041 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1043 : T0Space (sp57) :=
  propLogic22 _ _ _ Shared03.fact880 Shared03.fact1167 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1044 : T0Space (sp43) :=
  propLogic23 _ _ _ Shared03.fact311 fact1043 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1045 : TopologyByExample.DSpace (sp68) :=
  propLogic22 _ _ _ Shared03.fact304 Shared03.fact891 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1046 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic22 _ _ _ Shared03.fact313 Shared03.fact893 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1047 : TopologyByExample.SoberSpace (sp68) :=
  propLogic22 _ _ _ Shared03.fact310 Shared03.fact892 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact910 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1049 : ¬(T1Space (sp52)) :=
  propLogic16 _ _ _ Shared03.fact648 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact682 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1051 : ¬(T2Space (sp52)) :=
  propLogic16 _ _ _ Shared03.fact693 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1052 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact621 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact640 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact641 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic20 _ _ _ Shared03.fact883 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact678 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1058 : TopologyByExample.CSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact889 Shared02.fact518 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact900 Shared03.fact616 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1060 : CompactSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact897 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1061 : LocallyCompactSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact890 Shared03.fact615 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1062 : ¬(PrespectralSpace (sp52)) :=
  propLogic20 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1063 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact1119 Shared00.fact186 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic20 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic16 _ _ _ Shared03.fact701 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1066 : ¬(Finite (sp52)) :=
  propLogic16 _ _ _ Shared03.fact679 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1067 : ¬(Countable (sp52)) :=
  propLogic16 _ _ _ Shared03.fact675 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1068 : FirstCountableTopology (sp52) :=
  propLogic22 _ _ _ Shared03.fact903 Shared03.fact625 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1069 : ¬(SecondCountableTopology (sp52)) :=
  propLogic16 _ _ _ Shared03.fact637 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1070 : BaireSpace (sp52) :=
  propLogic22 _ _ _ Shared03.fact1117 Shared03.fact599 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1071 : T0Space (sp52) :=
  propLogic22 _ _ _ Shared03.fact880 Shared03.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1072 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1108 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1073 : ¬(T1Space (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1115 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1097 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1075 : ¬(T2Space (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1120 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1065 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1077 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1068 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1078 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1073 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic62 _ _ _ Shared01.fact1087 fact840 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1080 : ¬(CompactSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1077 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1081 : LocallyCompactSpace (sp1) :=
  propLogic62 _ _ _ Shared01.fact1098 fact843 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1082 : ¬(PrespectralSpace (sp1)) :=
  propLogic25 _ _ _ fact845 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1100 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1121 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1085 : ¬(Finite (sp1)) :=
  propLogic15 _ _ _ Shared01.fact1089 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1086 : ¬(Countable (sp32)) :=
  propLogic16 _ _ _ fact528 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1087 : ¬(Countable (sp1)) :=
  propLogic25 _ _ _ fact1086 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1088 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic16 _ _ _ Shared00.fact1157 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1089 : ¬(T1Space (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1090 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1091 : ¬(T2Space (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1092 : TopologyByExample.DSpace (sp8) :=
  propLogic22 _ _ _ Shared03.fact1058 Shared00.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1093 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic22 _ _ _ Shared02.fact253 Shared00.fact1162 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1094 : TopologyByExample.SoberSpace (sp8) :=
  propLogic22 _ _ _ Shared02.fact247 Shared00.fact1154 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1095 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic16 _ _ _ Shared00.fact1124 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1096 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic22 _ _ _ Shared03.fact1059 Shared00.fact1151 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1097 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic16 _ _ _ Shared00.fact1128 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1098 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic16 _ _ _ Shared00.fact1131 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1099 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic22 _ _ _ Shared03.fact1040 Shared00.fact1141 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1100 : ¬(CompactSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1101 : LocallyCompactSpace (sp8) :=
  propLogic22 _ _ _ Shared03.fact1039 Shared00.fact1148 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1102 : ¬(PrespectralSpace (sp8)) :=
  propLogic16 _ _ _ Shared00.fact1138 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1103 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic16 _ _ _ Shared00.fact1133 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1104 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1105 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1106 : ¬(Finite (sp8)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1107 : ¬(Countable (sp29)) :=
  propLogic17 _ _ _ fact528 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1108 : ¬(Countable (sp8)) :=
  propLogic16 _ _ _ fact1107 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1109 : FirstCountableTopology (sp8) :=
  propLogic22 _ _ _ Shared03.fact1045 Shared00.fact1146 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1110 : SecondCountableTopology (sp29) :=
  propLogic23 _ _ _ Shared03.fact479 Shared03.fact908 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1111 : SecondCountableTopology (sp8) :=
  propLogic22 _ _ _ Shared03.fact1063 fact1110 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1112 : BaireSpace (sp8) :=
  propLogic22 _ _ _ Shared03.fact1116 Shared00.fact1130 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1113 : T0Space (sp8) :=
  propLogic22 _ _ _ Shared03.fact1070 Shared00.fact1159 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1114 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic16 _ _ _ fact879 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1115 : ¬(T1Space (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1116 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1117 : ¬(T2Space (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1118 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic16 _ _ _ Shared03.fact1218 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1119 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic16 _ _ _ Shared03.fact1233 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1120 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic16 _ _ _ Shared03.fact1228 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1121 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic16 _ _ _ fact890 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1122 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic22 _ _ _ Shared03.fact1059 Shared03.fact1224 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1123 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic16 _ _ _ fact893 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1124 : TopologyByExample.CSpace (sp11) :=
  propLogic22 _ _ _ Shared03.fact1057 fact895 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1125 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic22 _ _ _ Shared03.fact1040 fact840 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1126 : ¬(CompactSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1127 : LocallyCompactSpace (sp11) :=
  propLogic22 _ _ _ Shared03.fact1039 fact843 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1128 : ¬(PrespectralSpace (sp11)) :=
  propLogic16 _ _ _ fact845 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1129 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic16 _ _ _ Shared03.fact1216 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1130 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1131 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1132 : ¬(Finite (sp11)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1133 : ¬(Countable (sp11)) :=
  propLogic16 _ _ _ fact1086 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1134 : FirstCountableTopology (sp11) :=
  propLogic22 _ _ _ Shared03.fact1045 Shared03.fact1221 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1135 : SecondCountableTopology (sp11) :=
  propLogic22 _ _ _ Shared03.fact1063 Shared03.fact1281 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1136 : BaireSpace (sp11) :=
  propLogic22 _ _ _ Shared03.fact1116 Shared03.fact1214 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1137 : T0Space (sp11) :=
  propLogic22 _ _ _ Shared03.fact1070 Shared03.fact1231 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1138 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact911 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1139 : ¬(T1Space (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1140 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1141 : ¬(T2Space (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1142 : TopologyByExample.DSpace (sp36) :=
  propLogic22 _ _ _ Shared03.fact1058 Shared03.fact902 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1143 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic22 _ _ _ Shared02.fact253 Shared03.fact913 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1144 : TopologyByExample.SoberSpace (sp36) :=
  propLogic22 _ _ _ Shared02.fact247 Shared03.fact909 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic16 _ _ _ Shared03.fact885 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1146 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic22 _ _ _ Shared03.fact1059 Shared03.fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1147 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact888 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1148 : TopologyByExample.CSpace (sp36) :=
  propLogic22 _ _ _ Shared03.fact1057 Shared03.fact895 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1149 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic22 _ _ _ Shared03.fact1040 Shared03.fact901 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1150 : ¬(CompactSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1151 : LocallyCompactSpace (sp36) :=
  propLogic22 _ _ _ Shared03.fact1039 Shared03.fact905 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1152 : ¬(PrespectralSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact899 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1153 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact896 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1155 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1156 : ¬(Finite (sp36)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1157 : ¬(Countable (sp36)) :=
  propLogic16 _ _ _ fact528 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1158 : FirstCountableTopology (sp36) :=
  propLogic22 _ _ _ Shared03.fact1045 Shared03.fact904 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1159 : SecondCountableTopology (sp36) :=
  propLogic22 _ _ _ Shared03.fact1063 Shared03.fact908 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1160 : BaireSpace (sp36) :=
  propLogic22 _ _ _ Shared03.fact1116 Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1161 : T0Space (sp36) :=
  propLogic22 _ _ _ Shared03.fact1070 Shared03.fact912 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1162 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic17 _ _ _ fact879 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1163 : ¬(T1Space (sp7)) :=
  propLogic17 _ _ _ fact881 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1164 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic17 _ _ _ fact883 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1165 : ¬(T2Space (sp7)) :=
  propLogic17 _ _ _ fact885 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1166 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ _ fact890 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1167 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic17 _ _ _ fact893 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1168 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic13 _ _ _ Shared03.fact707 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1169 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact722 fact840 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1170 : LocallyCompactSpace (sp7) :=
  propLogic23 _ _ _ Shared03.fact712 fact843 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1171 : ¬(PrespectralSpace (sp7)) :=
  propLogic17 _ _ _ fact845 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic16 _ _ _ Shared03.fact906 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic17 _ _ _ fact1172 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic17 _ _ _ fact903 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1175 : ¬(Finite (sp32)) :=
  propLogic20 _ _ _ Shared03.fact1148 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1176 : ¬(Finite (sp7)) :=
  propLogic17 _ _ _ fact1175 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1177 : ¬(Countable (sp7)) :=
  propLogic17 _ _ _ fact1086 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic17 _ _ _ Shared03.fact906 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1179 : ¬(Finite (sp29)) :=
  propLogic17 _ _ _ fact536 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1180 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact910 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1181 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic15 _ _ _ fact1180 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1182 : ¬(T1Space (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1183 : ¬(T1Space (sp6)) :=
  propLogic15 _ _ _ fact1182 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1184 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic15 _ _ _ fact1184 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1186 : ¬(T2Space (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1187 : ¬(T2Space (sp6)) :=
  propLogic15 _ _ _ fact1186 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic25 _ _ _ Shared03.fact883 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1189 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic15 _ _ _ fact1188 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact887 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1191 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic15 _ _ _ fact1190 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1192 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic25 _ _ _ Shared00.fact1096 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1193 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact1040 Shared03.fact900 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1194 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic62 _ _ _ fact1193 Shared00.fact1103 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1195 : ¬(CompactSpace (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1196 : ¬(CompactSpace (sp6)) :=
  propLogic15 _ _ _ fact1195 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1197 : LocallyCompactSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact1039 Shared03.fact890 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1198 : LocallyCompactSpace (sp6) :=
  propLogic62 _ _ _ fact1197 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1199 : ¬(PrespectralSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1200 : ¬(PrespectralSpace (sp6)) :=
  propLogic15 _ _ _ fact1199 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic15 _ _ _ fact1201 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1203 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1204 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic15 _ _ _ fact1203 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1205 : ¬(Finite (sp62)) :=
  propLogic15 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1206 : ¬(Finite (sp6)) :=
  propLogic15 _ _ _ fact1205 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1207 : ¬(Countable (sp62)) :=
  propLogic25 _ _ _ Shared03.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1208 : ¬(Countable (sp6)) :=
  propLogic15 _ _ _ fact1207 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1209 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic16 _ _ _ Shared01.fact1385 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1210 : ¬(T1Space (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1212 : ¬(T2Space (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1213 : TopologyByExample.DSpace (sp28) :=
  propLogic22 _ _ _ Shared03.fact1058 Shared01.fact1378 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1214 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic22 _ _ _ Shared02.fact253 Shared01.fact1388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1215 : TopologyByExample.SoberSpace (sp28) :=
  propLogic22 _ _ _ Shared02.fact247 Shared01.fact1384 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1216 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic16 _ _ _ Shared01.fact1363 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1217 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic22 _ _ _ Shared03.fact1059 Shared01.fact1382 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic16 _ _ _ Shared01.fact1364 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic16 _ _ _ Shared01.fact1367 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1220 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic22 _ _ _ Shared03.fact1040 Shared01.fact1376 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1221 : ¬(CompactSpace (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1222 : LocallyCompactSpace (sp28) :=
  propLogic22 _ _ _ Shared03.fact1039 Shared01.fact1380 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1223 : ¬(PrespectralSpace (sp28)) :=
  propLogic16 _ _ _ Shared01.fact1374 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1224 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic22 _ _ _ Shared03.fact1093 Shared01.fact1369 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1227 : ¬(Finite (sp28)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1228 : ¬(Countable (sp55)) :=
  propLogic20 _ _ _ Shared03.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1229 : ¬(Countable (sp28)) :=
  propLogic16 _ _ _ fact1228 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1230 : FirstCountableTopology (sp28) :=
  propLogic22 _ _ _ Shared03.fact1045 Shared01.fact1379 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1231 : SecondCountableTopology (sp55) :=
  propLogic22 _ _ _ Shared03.fact881 Shared03.fact479 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1232 : SecondCountableTopology (sp28) :=
  propLogic22 _ _ _ Shared03.fact1063 fact1231 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1233 : BaireSpace (sp28) :=
  propLogic22 _ _ _ Shared03.fact1116 Shared01.fact1366 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1234 : T0Space (sp28) :=
  propLogic22 _ _ _ Shared03.fact1070 Shared01.fact1386 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1235 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic16 _ _ _ fact1002 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1236 : ¬(T1Space (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1238 : ¬(T2Space (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1239 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic16 _ _ _ fact1010 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1240 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic16 _ _ _ fact1012 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1241 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic16 _ _ _ fact1014 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic16 _ _ _ fact1016 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1243 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1059 fact1018 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic16 _ _ _ fact1020 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1245 : TopologyByExample.CSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1057 fact1022 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1246 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1040 fact1024 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1247 : ¬(CompactSpace (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1248 : LocallyCompactSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1039 fact1027 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1249 : ¬(PrespectralSpace (sp31)) :=
  propLogic16 _ _ _ fact1029 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1250 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1093 fact1031 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1253 : ¬(Finite (sp31)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1254 : ¬(Countable (sp57)) :=
  propLogic20 _ _ _ Shared03.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(Countable (sp31)) :=
  propLogic16 _ _ _ fact1254 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1256 : FirstCountableTopology (sp31) :=
  propLogic22 _ _ _ Shared03.fact1045 fact1038 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1257 : SecondCountableTopology (sp57) :=
  propLogic22 _ _ _ Shared03.fact881 Shared03.fact1164 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : SecondCountableTopology (sp31) :=
  propLogic22 _ _ _ Shared03.fact1063 fact1257 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1259 : BaireSpace (sp31) :=
  propLogic22 _ _ _ Shared03.fact1116 fact1041 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1260 : T0Space (sp31) :=
  propLogic22 _ _ _ Shared03.fact1070 fact1043 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1261 : TopologyByExample.DSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact1058 Shared03.fact891 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1262 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic62 _ _ _ Shared02.fact253 Shared03.fact893 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1263 : TopologyByExample.SoberSpace (sp62) :=
  propLogic62 _ _ _ Shared02.fact247 Shared03.fact892 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1264 : TopologyByExample.CSpace (sp62) :=
  propLogic62 _ _ _ Shared03.fact1057 Shared03.fact889 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1265 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1112 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1266 : ¬(T1Space (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1114 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1107 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1268 : ¬(T2Space (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1116 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1269 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1094 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1270 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1095 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1271 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1096 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1272 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic23 _ _ _ Shared03.fact900 Shared00.fact1103 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1273 : LocallyCompactSpace (sp26) :=
  propLogic23 _ _ _ Shared03.fact890 Shared00.fact1108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1274 : ¬(PrespectralSpace (sp26)) :=
  propLogic13 _ _ _ Shared03.fact886 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1275 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic13 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1276 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1119 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1277 : ¬(Finite (sp26)) :=
  propLogic17 _ _ _ Shared00.fact1105 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1278 : ¬(Countable (sp26)) :=
  propLogic13 _ _ _ Shared03.fact882 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1279 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic20 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1280 : ¬(Finite (sp55)) :=
  propLogic16 _ _ _ Shared02.fact983 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1281 : CompactSpace (sp57) :=
  propLogic22 _ _ _ Shared03.fact897 Shared03.fact1275 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic20 _ _ _ Shared00.fact1209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1283 : ¬(Finite (sp57)) :=
  propLogic16 _ _ _ Shared03.fact1148 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1284 : ¬(Finite TopologyByExample.UnitIntervalScottSpace) :=
  propLogic2 _ _ Shared03.fact882 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1285 : TopologyByExample.TDSpace (sp51) :=
  propLogic24 _ _ fact318 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1286 : Nonempty (CofiniteTopology ℕ) := by
  have h2600 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2600
  have h2599 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2600
    exact (inferInstance))
  exact h2599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1287 : Nonempty (sp69) := by
  have h2601 : Nonempty (CofiniteTopology ℕ) := condition1286
  let : Nonempty (CofiniteTopology ℕ) := h2601
  have h2598 : Nonempty (sp69) := inferInstance
  exact h2598
private theorem fact1288 : ¬(T1Space (sp51)) :=
  have _h2602 : Nonempty (sp69) := condition1287
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2605 : Nonempty (sp69) := condition1287
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1290 : ¬(T2Space (sp51)) :=
  have _h2608 : Nonempty (sp69) := condition1287
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1291 : TopologyByExample.DSpace (sp51) :=
  propLogic24 _ _ fact322 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic18 _ _ fact323 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic18 _ _ fact324 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic14 _ _ fact325 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic27 _ _ _ fact326 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic18 _ _ fact327 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic18 _ _ fact328 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1298 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic18 _ _ fact331 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1299 : ¬(CompactSpace (sp51)) :=
  propLogic18 _ _ fact333 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1300 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic18 _ _ fact335 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1301 : ¬(PrespectralSpace (sp51)) :=
  propLogic18 _ _ fact337 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1302 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic18 _ _ fact338 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic18 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2637 : Nonempty (sp69) := condition1287
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1305 : ¬(Finite (sp51)) :=
  propLogic18 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1306 : Countable (sp51) :=
  propLogic24 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1307 : FirstCountableTopology (sp51) :=
  propLogic24 _ _ fact345 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1308 : SecondCountableTopology (sp51) :=
  propLogic24 _ _ fact347 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1309 : BaireSpace (sp51) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1310 : T0Space (sp51) :=
  propLogic24 _ _ fact349 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1311 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic18 _ _ fact355 («conditional_rule.closed-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2655 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2655
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1313 : Nonempty (sp17) := by
  have h2656 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  let : Nonempty TopologyByExample.NatTopScottSpace := h2656
  have h2654 : Nonempty (sp17) := inferInstance
  exact h2654
private theorem fact1314 : ¬(T1Space (sp4)) :=
  have _h2657 : Nonempty (sp17) := condition1313
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp17)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2660 : Nonempty (sp17) := condition1313
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp17)))
private theorem fact1316 : ¬(T2Space (sp4)) :=
  have _h2663 : Nonempty (sp17) := condition1313
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp17)))
private theorem fact1317 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic18 _ _ fact360 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1318 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic18 _ _ fact362 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1319 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic18 _ _ fact364 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1320 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ fact365 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1321 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic27 _ _ _ fact367 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1322 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic18 _ _ fact369 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1323 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic18 _ _ fact371 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1324 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic24 _ _ fact374 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1325 : ¬(CompactSpace (sp4)) :=
  propLogic18 _ _ fact376 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1326 : LocallyCompactSpace (sp4) :=
  propLogic24 _ _ fact379 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1327 : PrespectralSpace (sp4) :=
  propLogic24 _ _ fact382 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1328 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic18 _ _ fact384 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1329 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic18 _ _ fact386 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1330 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2692 : Nonempty (sp17) := condition1313
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact1331 : ¬(Finite (sp4)) :=
  propLogic18 _ _ fact388 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1332 : Countable (sp4) :=
  propLogic24 _ _ fact390 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1333 : FirstCountableTopology (sp4) :=
  propLogic24 _ _ fact392 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1334 : SecondCountableTopology (sp4) :=
  propLogic24 _ _ fact394 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1335 : BaireSpace (sp4) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1336 : T0Space (sp4) :=
  propLogic24 _ _ fact398 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1337 : TopologyByExample.TDSpace (sp23) :=
  propLogic24 _ _ fact399 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1338 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2710 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2710
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1339 : Nonempty (sp46) := by
  have h2711 : Nonempty TopologyByExample.KhalimskyLine := condition1338
  let : Nonempty TopologyByExample.KhalimskyLine := h2711
  have h2709 : Nonempty (sp46) := inferInstance
  exact h2709
private theorem fact1340 : ¬(T1Space (sp23)) :=
  have _h2712 : Nonempty (sp46) := condition1339
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2715 : Nonempty (sp46) := condition1339
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1342 : ¬(T2Space (sp23)) :=
  have _h2718 : Nonempty (sp46) := condition1339
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1343 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic18 _ _ fact359 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1344 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic18 _ _ fact361 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic18 _ _ fact363 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic14 _ _ fact403 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic27 _ _ _ fact366 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic18 _ _ fact368 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic18 _ _ fact370 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1350 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic24 _ _ fact373 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1351 : ¬(CompactSpace (sp23)) :=
  propLogic18 _ _ fact375 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1352 : LocallyCompactSpace (sp23) :=
  propLogic24 _ _ fact378 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1353 : PrespectralSpace (sp23) :=
  propLogic24 _ _ fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1354 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic18 _ _ fact383 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic18 _ _ fact385 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2747 : Nonempty (sp46) := condition1339
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1357 : ¬(Finite (sp23)) :=
  propLogic18 _ _ fact405 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1358 : Countable (sp23) :=
  propLogic24 _ _ fact389 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1359 : FirstCountableTopology (sp23) :=
  propLogic24 _ _ fact391 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1360 : SecondCountableTopology (sp23) :=
  propLogic24 _ _ fact393 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1361 : BaireSpace (sp23) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1362 : T0Space (sp23) :=
  propLogic24 _ _ fact397 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1363 : ¬(TopologyByExample.TDSpace (sp64)) :=
  have _h2763 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2764 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic16 _ _ _ Shared03.fact234 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic16 _ _ _ fact1363 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1365 : ¬(T1Space (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1367 : ¬(T2Space (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1368 : TopologyByExample.DSpace (sp64) :=
  propLogic42 _ _ _ Shared03.fact931 Shared03.fact384 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : TopologyByExample.DSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1058 fact1368 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1370 : TopologyByExample.SoberSpace (sp64) :=
  propLogic42 _ _ _ Shared03.fact937 Shared03.fact385 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic3 _ _ fact1370 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact1372 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact253 fact1371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1373 : TopologyByExample.SoberSpace (sp41) :=
  propLogic22 _ _ _ Shared02.fact247 fact1370 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1374 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2787 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2788 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic16 _ _ _ Shared03.fact383 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic16 _ _ _ fact1374 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1376 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2793 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2794 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic57 _ _ _ _ _ Shared03.fact1298 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic16 _ _ _ fact1376 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1378 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2799 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2800 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic20 _ _ _ Shared03.fact1290 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic16 _ _ _ fact1378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2805 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2806 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic20 _ _ _ Shared03.fact1289 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic16 _ _ _ fact1380 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1382 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic42 _ _ _ Shared03.fact1295 Shared03.fact180 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1040 fact1382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1384 : ¬(CompactSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1385 : LocallyCompactSpace (sp64) :=
  propLogic42 _ _ _ Shared03.fact1294 Shared03.fact179 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1386 : LocallyCompactSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1039 fact1385 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1387 : PrespectralSpace (sp64) :=
  propLogic42 _ _ _ Shared03.fact1293 Shared03.fact389 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1388 : PrespectralSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1036 fact1387 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1389 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h2825 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2826 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic59 _ _ _ _ _ Shared03.fact924 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1390 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic16 _ _ _ fact1389 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1391 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1393 : ¬(Finite (sp41)) :=
  propLogic20 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1394 : Countable (sp64) :=
  propLogic42 _ _ _ Shared03.fact928 Shared03.fact192 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1395 : Countable (sp41) :=
  propLogic22 _ _ _ Shared03.fact1062 fact1394 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1396 : FirstCountableTopology (sp64) :=
  propLogic42 _ _ _ Shared03.fact1296 Shared03.fact392 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : FirstCountableTopology (sp41) :=
  propLogic22 _ _ _ Shared03.fact1045 fact1396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1398 : SecondCountableTopology (sp64) :=
  propLogic42 _ _ _ Shared03.fact926 Shared03.fact391 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : SecondCountableTopology (sp41) :=
  propLogic22 _ _ _ Shared03.fact1063 fact1398 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1400 : BaireSpace (sp64) :=
  have _h2849 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h2850 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic86 _ _ _ _ _ _ _ Shared03.fact1291 Shared03.fact179 Shared03.fact386 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : BaireSpace (sp41) :=
  propLogic22 _ _ _ Shared03.fact1116 fact1400 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1402 : T0Space (sp64) :=
  propLogic42 _ _ _ Shared03.fact943 Shared03.fact240 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1403 : T0Space (sp41) :=
  propLogic22 _ _ _ Shared03.fact1070 fact1402 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1404 : TopologyByExample.TDSpace (sp65) :=
  propLogic62 _ _ _ Shared02.fact249 Shared03.fact940 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1405 : ¬(T1Space (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1075 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1406 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1052 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1407 : ¬(T2Space (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1080 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1408 : TopologyByExample.DSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact1058 Shared03.fact931 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1409 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic62 _ _ _ Shared02.fact253 Shared03.fact1299 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1410 : TopologyByExample.SoberSpace (sp65) :=
  propLogic62 _ _ _ Shared02.fact247 Shared03.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1411 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic25 _ _ _ Shared03.fact1288 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1412 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact1298 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1413 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact1290 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1414 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact1289 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact1040 Shared03.fact1295 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : ¬(CompactSpace (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1032 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1417 : LocallyCompactSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact1039 Shared03.fact1294 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1418 : PrespectralSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact1036 Shared03.fact1293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1419 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  propLogic25 _ _ _ Shared03.fact924 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1420 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1055 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1051 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1422 : ¬(Finite (sp65)) :=
  propLogic15 _ _ _ Shared03.fact1043 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1423 : Countable (sp65) :=
  propLogic62 _ _ _ Shared03.fact1062 Shared03.fact928 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1424 : FirstCountableTopology (sp65) :=
  propLogic62 _ _ _ Shared03.fact1045 Shared03.fact1296 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1425 : SecondCountableTopology (sp65) :=
  propLogic62 _ _ _ Shared03.fact1063 Shared03.fact926 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1426 : BaireSpace (sp65) :=
  propLogic62 _ _ _ Shared03.fact1116 Shared03.fact1291 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1427 : T0Space (sp65) :=
  propLogic62 _ _ _ Shared03.fact1070 Shared03.fact943 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1428 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic18 _ _ fact406 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1429 : Nonempty (sp42) := by
  have h2909 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  let : Nonempty TopologyByExample.NatTopScottSpace := h2909
  have h2908 : Nonempty (sp42) := inferInstance
  exact h2908
private theorem fact1430 : ¬(T1Space (sp20)) :=
  have _h2910 : Nonempty (sp42) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1431 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h2913 : Nonempty (sp42) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1432 : ¬(T2Space (sp20)) :=
  have _h2916 : Nonempty (sp42) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1433 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic18 _ _ fact410 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1434 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic18 _ _ fact411 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1435 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic18 _ _ fact412 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1436 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic14 _ _ fact413 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1437 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic27 _ _ _ fact414 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1438 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic18 _ _ fact415 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1439 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic18 _ _ fact416 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1440 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic24 _ _ fact417 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1441 : CompactSpace (sp20) :=
  propLogic24 _ _ fact418 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1442 : LocallyCompactSpace (sp20) :=
  propLogic24 _ _ fact419 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1443 : PrespectralSpace (sp20) :=
  propLogic24 _ _ fact420 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1444 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic18 _ _ fact421 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1445 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic18 _ _ fact422 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1446 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h2945 : Nonempty (sp42) := condition1429
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1447 : ¬(Finite (sp20)) :=
  propLogic18 _ _ fact424 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1448 : Countable (sp20) :=
  propLogic24 _ _ fact425 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1449 : FirstCountableTopology (sp20) :=
  propLogic24 _ _ fact426 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1450 : SecondCountableTopology (sp20) :=
  propLogic24 _ _ fact427 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1451 : BaireSpace (sp20) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1452 : T0Space (sp20) :=
  propLogic24 _ _ fact429 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1453 : TopologyByExample.TDSpace (sp49) :=
  propLogic24 _ _ Shared02.fact853 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1454 : Nonempty (sp66) := by
  have h2963 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  let : Nonempty TopologyByExample.TwoLimitSequence := h2963
  have h2964 : Nonempty TopologyByExample.NatUpperSpace := condition293
  let : Nonempty TopologyByExample.NatUpperSpace := h2964
  have h2962 : Nonempty (sp66) := inferInstance
  exact h2962
private theorem fact1455 : ¬(T1Space (sp49)) :=
  have _h2965 : Nonempty (sp66) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2968 : Nonempty (sp66) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1457 : ¬(T2Space (sp49)) :=
  have _h2971 : Nonempty (sp66) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1458 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic18 _ _ Shared02.fact843 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic18 _ _ Shared02.fact858 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic18 _ _ Shared02.fact852 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic14 _ _ fact294 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic27 _ _ _ Shared02.fact851 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic18 _ _ fact297 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic18 _ _ fact299 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1465 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic24 _ _ fact372 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1466 : CompactSpace (sp49) :=
  propLogic24 _ _ Shared02.fact838 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1467 : LocallyCompactSpace (sp49) :=
  propLogic24 _ _ fact377 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1468 : PrespectralSpace (sp49) :=
  propLogic24 _ _ fact380 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1469 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic18 _ _ Shared02.fact836 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic18 _ _ fact306 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3000 : Nonempty (sp66) := condition1454
  propLogic10 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1472 : ¬(Finite (sp49)) :=
  propLogic18 _ _ fact309 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1473 : Countable (sp49) :=
  propLogic24 _ _ Shared02.fact842 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1474 : FirstCountableTopology (sp49) :=
  propLogic24 _ _ fact312 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1475 : SecondCountableTopology (sp49) :=
  propLogic24 _ _ fact314 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1476 : BaireSpace (sp49) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1477 : T0Space (sp49) :=
  propLogic24 _ _ Shared02.fact855 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1478 : ¬(T1Space (sp64)) :=
  have _h3015 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h3016 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic16 _ _ _ Shared03.fact395 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3019 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h3020 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic56 _ _ _ Shared03.fact393 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1480 : ¬(T2Space (sp64)) :=
  have _h3023 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h3024 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic16 _ _ _ Shared03.fact396 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1481 : CompactSpace (sp64) :=
  propLogic42 _ _ _ Shared03.fact1292 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h3029 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h3030 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic20 _ _ _ Shared03.fact1297 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3033 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h3034 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic16 _ _ _ Shared03.fact398 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1484 : ¬(Finite (sp64)) :=
  have _h3037 : Nonempty TopologyByExample.TwoLimitSequence := condition292
  have _h3038 : Nonempty TopologyByExample.NatTopScottSpace := condition1312
  propLogic16 _ _ _ Shared03.fact390 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1485 : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.scottTopologySpace
private theorem fact1486 : T0Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.t0Space
private theorem fact1487 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.wellFilteredSpace
private theorem fact1488 : ¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_soberSpace
private theorem fact1489 : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic135 _ _ _ _ fact1486 fact1487 fact1488 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1490 : ¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1491 : ¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic35 _ _ _ fact1485 fact1490 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1492 : ¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1491 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1493 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_coherentSpace
private theorem fact1494 : ¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1493 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1495 : ¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1488 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1496 : TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
  propLogic21 _ _ _ fact1486 fact1487 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1497 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic101 _ _ _ _ fact1486 fact1487 fact1488 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1498 : ¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1497 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1499 : ¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1498 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1500 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic101 _ _ _ _ fact1486 fact1487 fact1488 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1501 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_compactSpace
private theorem fact1502 : ¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic1 _ _ fact1497 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1503 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1501 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1504 : ¬(TotallySeparatedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1495 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1505 : ¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic39 _ _ _ fact1486 fact1504 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1506 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1501 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1507 : ¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_countable
private theorem fact1508 : ¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic2 _ _ fact1489 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1509 : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.baireSpace
private theorem fact1510 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1491 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1511 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic7 _ _ fact1510 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1512 : ¬(T1Space (sp24)) :=
  propLogic2 _ _ fact1511 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp24)))
private theorem fact1513 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1493 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1514 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic7 _ _ fact1513 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1515 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic2 _ _ fact1514 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp24)))
private theorem fact1516 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic8 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1517 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := by
  have h3091 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := inferInstance
  exact h3091
private theorem fact1518 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  have _h3092 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := condition1517
  propLogic10 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1519 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic5 _ _ fact1518 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1520 : ¬(T2Space (sp24)) :=
  propLogic35 _ _ _ fact1516 fact1519 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1521 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic9 _ _ fact1496 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1522 : TopologyByExample.DSpace (sp24) :=
  propLogic9 _ _ fact1521 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1523 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic9 _ _ fact1487 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1524 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic9 _ _ fact1523 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1488 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1526 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic7 _ _ fact1525 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1527 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1490 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic5 _ _ fact1527 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1529 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic9 _ _ fact1485 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1530 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic11 _ _ _ fact1529 fact1521 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1531 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1499 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic7 _ _ fact1531 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1533 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1498 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic7 _ _ fact1533 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1535 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1500 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1536 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic7 _ _ fact1535 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1537 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic8 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1538 : CompactSpace (sp24) :=
  propLogic9 _ _ fact1537 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1539 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1497 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic7 _ _ fact1539 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1541 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1502 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1542 : ¬(PrespectralSpace (sp24)) :=
  propLogic7 _ _ fact1541 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1503 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1544 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic7 _ _ fact1543 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1545 : LocallyPathConnectedSpace (sp24) :=
  propLogic8 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1546 : LocallyConnectedSpace (sp24) :=
  propLogic0 _ _ fact1545 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact1547 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic8 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1548 : CountablyCompactSpace (sp24) :=
  propLogic9 _ _ fact1547 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1549 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1489 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1550 : ¬(FirstCountableTopology (sp24)) :=
  propLogic7 _ _ fact1549 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1551 : ¬(PerfectlyNormalSpace (sp24)) :=
  propLogic38 _ _ _ fact1548 fact1550 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp24)))
private theorem fact1552 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic38 _ _ _ fact1546 fact1551 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp24)))
private theorem fact1553 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1506 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1554 : ¬(Finite (sp24)) :=
  propLogic7 _ _ fact1553 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1555 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1507 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1556 : ¬(Countable (sp24)) :=
  propLogic7 _ _ fact1555 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1557 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic7 _ _ fact1508 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1558 : ¬(SecondCountableTopology (sp24)) :=
  propLogic7 _ _ fact1557 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1559 : BaireSpace (sp24) :=
  propLogic8 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1560 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic9 _ _ fact1486 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1561 : T0Space (sp24) :=
  propLogic9 _ _ fact1560 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1562 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact79 («conditional_rule.sum-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1563 : ¬(T1Space (sp45)) :=
  propLogic20 _ _ _ Shared01.fact1017 («conditional_rule.sum-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1564 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic20 _ _ _ Shared01.fact1019 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1565 : ¬(T2Space (sp45)) :=
  propLogic20 _ _ _ Shared01.fact1021 («conditional_rule.sum-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1566 : TopologyByExample.DSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact91 fact1496 («conditional_rule.sum-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1567 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact90 fact1487 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1568 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic16 _ _ _ fact1488 («conditional_rule.sum-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1569 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic20 _ _ _ Shared03.fact37 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1570 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic22 _ _ _ Shared03.fact78 fact1485 («conditional_rule.sum-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1571 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1572 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1573 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact43 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1574 : ¬(CompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact67 («conditional_rule.sum-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1575 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact44 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1576 : ¬(PrespectralSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact58 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1577 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic16 _ _ _ fact1493 («conditional_rule.sum-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1578 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic20 _ _ _ Shared03.fact74 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1579 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic20 _ _ _ Shared01.fact1023 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1580 : ¬(Finite (sp45)) :=
  propLogic20 _ _ _ Shared03.fact68 («conditional_rule.sum-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1581 : ¬(Countable (sp45)) :=
  propLogic20 _ _ _ Shared03.fact36 («conditional_rule.sum-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1582 : ¬(FirstCountableTopology (sp45)) :=
  propLogic16 _ _ _ fact1489 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1583 : ¬(SecondCountableTopology (sp45)) :=
  propLogic16 _ _ _ fact1508 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1584 : ¬(BaireSpace (sp45)) :=
  propLogic20 _ _ _ Shared02.fact376 («conditional_rule.sum-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1585 : T0Space (sp45) :=
  propLogic22 _ _ _ Shared03.fact30 fact1486 («conditional_rule.sum-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1586 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic15 _ _ _ fact1511 («conditional_rule.sum-t-d» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1587 : ¬(T1Space (sp0)) :=
  propLogic15 _ _ _ fact1512 («conditional_rule.sum-t1» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1588 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic15 _ _ _ fact1515 («conditional_rule.sum-kc-space» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1589 : ¬(T2Space (sp0)) :=
  propLogic15 _ _ _ fact1520 («conditional_rule.sum-t2» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1590 : TopologyByExample.DSpace (sp0) :=
  propLogic62 _ _ _ fact1522 Shared03.fact92 («conditional_rule.sum-d-space» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1591 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic62 _ _ _ fact1524 Shared02.fact407 («conditional_rule.sum-well-filtered» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1592 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic15 _ _ _ fact1526 («conditional_rule.sum-sober» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1593 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic15 _ _ _ fact1528 («conditional_rule.sum-alexandrov» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1594 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic62 _ _ _ fact1530 Shared03.fact87 («conditional_rule.sum-scott» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1595 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic15 _ _ _ fact1532 («conditional_rule.sum-b-space» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1596 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic15 _ _ _ fact1534 («conditional_rule.sum-c-space» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1597 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic15 _ _ _ fact1536 («conditional_rule.sum-core-compact» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1598 : CompactSpace (sp0) :=
  propLogic62 _ _ _ fact1538 Shared03.fact56 («conditional_rule.sum-compact» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1599 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic15 _ _ _ fact1540 («conditional_rule.sum-locally-compact» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1600 : ¬(PrespectralSpace (sp0)) :=
  propLogic15 _ _ _ fact1542 («conditional_rule.sum-compact-open-basis» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1601 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic15 _ _ _ fact1514 («conditional_rule.sum-coherent» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1602 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic15 _ _ _ fact1544 («conditional_rule.sum-noetherian» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1603 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic15 _ _ _ fact1552 («conditional_rule.sum-zero-dimensional» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1604 : ¬(Finite (sp0)) :=
  propLogic15 _ _ _ fact1554 («conditional_rule.sum-finite» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1605 : ¬(Countable (sp0)) :=
  propLogic15 _ _ _ fact1556 («conditional_rule.sum-countable» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1606 : ¬(FirstCountableTopology (sp0)) :=
  propLogic15 _ _ _ fact1550 («conditional_rule.sum-first-countable» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1607 : ¬(SecondCountableTopology (sp0)) :=
  propLogic15 _ _ _ fact1558 («conditional_rule.sum-second-countable» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1608 : ¬(BaireSpace (sp0)) :=
  propLogic25 _ _ _ Shared02.fact377 («conditional_rule.sum-baire» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
private theorem fact1609 : T0Space (sp0) :=
  propLogic62 _ _ _ fact1561 Shared03.fact94 («conditional_rule.sum-t0» (X := (sp24)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
-- 00000000100101000000000: sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness32 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact10, fact11, fact14, fact20, fact21, fact23, fact24, fact26, fact27, fact28, fact29, fact30, fact33, fact36, fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises32 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (10496 : Nat).testBit i.val) :=
  Core.mk_realises 10496 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_true fact10) (dec_false fact11) (dec_false fact14) (dec_true fact20) (dec_false fact21) (dec_true fact23) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact33) (dec_false fact36) (dec_false fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow32 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10496 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact40, realises32⟩
-- 00000000100111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, two-omega-one-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness40 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))))) := ⟨fact41, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises40 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) = (fun i ↦ (14592 : Nat).testBit i.val) :=
  Core.mk_realises 14592 (dec_false fact41) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_true fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow40 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))), inferInstance, fact66, realises40⟩
-- 00000000100101100000000: sum(nat-upper-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness48 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact78, fact80, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact98, fact99, fact101, fact103, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises48 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (26880 : Nat).testBit i.val) :=
  Core.mk_realises 26880 (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact78) (dec_true fact80) (dec_false fact83) (dec_false fact85) (dec_true fact87) (dec_false fact89) (dec_true fact91) (dec_true fact93) (dec_false fact95) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow48 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact108, realises48⟩
-- 00000000100111100000000: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact110, fact111, fact112, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact132, fact134, fact136, fact137, fact138, fact139, fact140, fact143, fact145, fact147, fact149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (30976 : Nat).testBit i.val) :=
  Core.mk_realises 30976 (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_true fact123) (dec_false fact125) (dec_false fact127) (dec_true fact129) (dec_true fact132) (dec_true fact134) (dec_true fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30976 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact151, realises56⟩
-- 00000000100101010000000: sum(real-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness95 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises95 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (43264 : Nat).testBit i.val) :=
  Core.mk_realises 43264 (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_true fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow95 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (43264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact176, realises95⟩
-- 00000000100111010000000: open-extension(sum(real-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness103 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact177, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises103 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (47360 : Nat).testBit i.val) :=
  Core.mk_realises 47360 (dec_false fact177) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_true fact189) (dec_true fact190) (dec_true fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact201, realises103⟩
-- 00000000100101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact202, fact204, fact206, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact221, fact222, fact224, fact225, fact226, fact227, fact228, fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (59648 : Nat).testBit i.val) :=
  Core.mk_realises 59648 (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_true fact218) (dec_true fact219) (dec_true fact221) (dec_false fact222) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59648 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact230, realises111⟩
-- 00000000100111110000000: sum(either-or, sum(nat-upper-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness119 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) := ⟨fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises119 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (63744 : Nat).testBit i.val) :=
  Core.mk_realises 63744 (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_true fact243) (dec_true fact244) (dec_true fact245) (dec_true fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (63744 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact254, realises119⟩
-- 00000000100111111000000: sum(nat-upper-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness127 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact109, fact203, fact205, fact207, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact131, fact133, fact135, fact220, fact255, fact223, fact256, fact142, fact144, fact146, fact148⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises127 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (129280 : Nat).testBit i.val) :=
  Core.mk_realises 129280 (dec_false fact109) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_true fact122) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_true fact131) (dec_true fact133) (dec_true fact135) (dec_true fact220) (dec_true fact255) (dec_false fact223) (dec_false fact256) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow127 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact150, realises127⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1077, fact257, fact258, fact259, Shared02.fact1064, Shared02.fact1080, Shared02.fact1075, Shared02.fact1046, Shared02.fact1071, Shared02.fact1051, Shared02.fact1054, Shared02.fact1062, Shared02.fact1057, Shared02.fact1068, Shared02.fact1061, Shared02.fact1055, Shared02.fact1070, fact260, Shared02.fact1066, Shared02.fact1063, Shared02.fact1067, Shared02.fact1072, Shared02.fact1053⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false Shared02.fact1077) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false Shared02.fact1064) (dec_false Shared02.fact1080) (dec_false Shared02.fact1075) (dec_false Shared02.fact1046) (dec_false Shared02.fact1071) (dec_false Shared02.fact1051) (dec_false Shared02.fact1054) (dec_false Shared02.fact1062) (dec_false Shared02.fact1057) (dec_false Shared02.fact1068) (dec_false Shared02.fact1061) (dec_false Shared02.fact1055) (dec_false Shared02.fact1070) (dec_false fact260) (dec_false Shared02.fact1066) (dec_true Shared02.fact1063) (dec_false Shared02.fact1067) (dec_false Shared02.fact1072) (dec_false Shared02.fact1053)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1079, realises131⟩
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact284, realises135⟩
-- 10000000000000000001110: sum(rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness421 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact295, fact296, fact298, fact300, fact301, fact302, fact303, fact304, fact305, fact307, fact308, fact310, fact311, fact313, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises421 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  Core.mk_realises 3670017 (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact295) (dec_false fact296) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact307) (dec_false fact308) (dec_false fact310) (dec_true fact311) (dec_true fact313) (dec_true fact315) (dec_false fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact317, realises421⟩
-- 11001000000000000001110: sum(cofinite-naturals, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness424 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact331, fact333, fact335, fact337, fact338, fact340, fact341, fact342, fact343, fact345, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises424 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  Core.mk_realises 3670035 (dec_true fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact331) (dec_false fact333) (dec_false fact335) (dec_false fact337) (dec_false fact338) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_true fact343) (dec_true fact345) (dec_true fact347) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact349, realises424⟩
-- 11001110000000000001110: product(two-limit-sequence, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness427 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) := ⟨Shared03.fact942, Shared03.fact946, Shared03.fact936, Shared03.fact948, Shared03.fact934, Shared03.fact949, Shared03.fact939, fact350, fact351, fact352, fact353, fact330, fact332, fact334, fact336, Shared03.fact925, fact339, Shared03.fact952, fact354, Shared03.fact929, fact344, fact346, Shared03.fact923⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises427 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (ℚ)) = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  Core.mk_realises 3670131 (dec_true Shared03.fact942) (dec_true Shared03.fact946) (dec_false Shared03.fact936) (dec_false Shared03.fact948) (dec_true Shared03.fact934) (dec_true Shared03.fact949) (dec_true Shared03.fact939) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact330) (dec_false fact332) (dec_false fact334) (dec_false fact336) (dec_false Shared03.fact925) (dec_false fact339) (dec_false Shared03.fact952) (dec_false fact354) (dec_true Shared03.fact929) (dec_true fact344) (dec_true fact346) (dec_false Shared03.fact923)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow427 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (ℚ)), inferInstance, Shared03.fact945, realises427⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact355, fact356, fact357, fact358, fact360, fact362, fact364, fact365, fact367, fact369, fact371, fact374, fact376, fact379, fact382, fact384, fact386, fact387, fact388, fact390, fact392, fact394, fact396⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_false fact364) (dec_false fact365) (dec_false fact367) (dec_false fact369) (dec_false fact371) (dec_true fact374) (dec_false fact376) (dec_true fact379) (dec_true fact382) (dec_false fact384) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact390) (dec_true fact392) (dec_true fact394) (dec_false fact396)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact398, realises434⟩
-- 10000000000101100001110: sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness435 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact399, fact400, fact401, fact402, fact359, fact361, fact363, fact403, fact366, fact368, fact370, fact373, fact375, fact378, fact381, fact383, fact385, fact404, fact405, fact389, fact391, fact393, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises435 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  Core.mk_realises 3696641 (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact359) (dec_false fact361) (dec_false fact363) (dec_false fact403) (dec_false fact366) (dec_false fact368) (dec_false fact370) (dec_true fact373) (dec_false fact375) (dec_true fact378) (dec_true fact381) (dec_false fact383) (dec_false fact385) (dec_false fact404) (dec_false fact405) (dec_true fact389) (dec_true fact391) (dec_true fact393) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow435 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact397, realises435⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact417) (dec_true fact418) (dec_true fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_false fact428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact429, realises444⟩
-- 10000000000111100001110: product(two-limit-sequence, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness445 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact853, Shared02.fact856, Shared02.fact844, Shared02.fact857, Shared02.fact843, Shared02.fact858, Shared02.fact852, fact294, Shared02.fact851, fact297, fact299, fact372, Shared02.fact838, fact377, fact380, Shared02.fact836, fact306, Shared02.fact859, fact309, Shared02.fact842, fact312, fact314, Shared02.fact834⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises445 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  Core.mk_realises 3700737 (dec_true Shared02.fact853) (dec_false Shared02.fact856) (dec_false Shared02.fact844) (dec_false Shared02.fact857) (dec_false Shared02.fact843) (dec_false Shared02.fact858) (dec_false Shared02.fact852) (dec_false fact294) (dec_false Shared02.fact851) (dec_false fact297) (dec_false fact299) (dec_true fact372) (dec_true Shared02.fact838) (dec_true fact377) (dec_true fact380) (dec_false Shared02.fact836) (dec_false fact306) (dec_false Shared02.fact859) (dec_false fact309) (dec_true Shared02.fact842) (dec_true fact312) (dec_true fact314) (dec_false Shared02.fact834)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow445 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact855, realises445⟩
-- 00000000100101000000001: sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness534 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact439, fact441, fact443, fact445, fact447, fact448, fact450, fact452, fact454, fact455, fact456, fact457, fact458, fact460, fact461, fact464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises534 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  Core.mk_realises 4204800 (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact439) (dec_true fact441) (dec_false fact443) (dec_false fact445) (dec_true fact447) (dec_false fact448) (dec_true fact450) (dec_false fact452) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact460) (dec_false fact461) (dec_true fact464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow534 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact466, realises534⟩
-- 00001110100101000000001: sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness535 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact467, fact472, fact475, fact478, fact481, fact485, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact500, fact501, fact502, fact503, fact504, fact505⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises535 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  Core.mk_realises 4204912 (dec_false fact467) (dec_false fact472) (dec_false fact475) (dec_false fact478) (dec_true fact481) (dec_true fact485) (dec_true fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491) (dec_true fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow535 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact506, realises535⟩
-- 00000000100111000000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness547 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact520, fact521, fact522, fact523, fact525, fact526, fact527, fact530, fact531, fact533, fact534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises547 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  Core.mk_realises 4208896 (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_true fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact530) (dec_false fact531) (dec_false fact533) (dec_true fact534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow547 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact535, realises547⟩
-- 00001110100111000000001: sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness548 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact430, fact471, fact474, fact477, fact480, fact484, fact486, fact438, fact440, fact442, fact444, fact446, fact519, fact449, fact451, fact453, fact524, fact499, fact537, fact529, fact459, fact532, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises548 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  Core.mk_realises 4209008 (dec_false fact430) (dec_false fact471) (dec_false fact474) (dec_false fact477) (dec_true fact480) (dec_true fact484) (dec_true fact486) (dec_false fact438) (dec_true fact440) (dec_false fact442) (dec_false fact444) (dec_true fact446) (dec_true fact519) (dec_true fact449) (dec_false fact451) (dec_false fact453) (dec_false fact524) (dec_false fact499) (dec_false fact537) (dec_false fact529) (dec_false fact459) (dec_false fact532) (dec_true fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow548 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact465, realises548⟩
-- 00000000100101100000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness560 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises560 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  Core.mk_realises 4221184 (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_true fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow560 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact562, realises560⟩
-- 00001110100101100000001: sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness561 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact68, fact563, fact564, fact565, fact566, fact567, fact568, fact77, fact79, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact569, fact570, fact100, fact102, fact104, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises561 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  Core.mk_realises 4221296 (dec_false fact68) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_true fact566) (dec_true fact567) (dec_true fact568) (dec_false fact77) (dec_true fact79) (dec_false fact82) (dec_false fact84) (dec_true fact86) (dec_false fact88) (dec_true fact90) (dec_true fact92) (dec_false fact94) (dec_false fact96) (dec_false fact569) (dec_false fact570) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_true fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow561 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact107, realises561⟩
-- 00000000100111100000001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness573 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact572, fact573, fact574, fact575, fact577, fact579, fact581, fact583, fact585, fact587, fact589, fact591, fact593, fact595, fact597, fact598, fact599, fact600, fact601, fact603, fact605, fact607, fact609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises573 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  Core.mk_realises 4225280 (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact577) (dec_false fact579) (dec_false fact581) (dec_false fact583) (dec_true fact585) (dec_false fact587) (dec_false fact589) (dec_true fact591) (dec_true fact593) (dec_true fact595) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow573 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact611, realises573⟩
-- 00001110100111100000001: sum(poset-two-zeros, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness574 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact9, fact620, fact13, fact19, fact621, fact22, fact622, fact25, fact623, fact624, fact625, fact626, fact32, fact35, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises574 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  Core.mk_realises 4225392 (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_true fact617) (dec_true fact618) (dec_false fact619) (dec_true fact9) (dec_false fact620) (dec_false fact13) (dec_true fact19) (dec_true fact621) (dec_true fact22) (dec_true fact622) (dec_false fact25) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact32) (dec_false fact35) (dec_true fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow574 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact39, realises574⟩
-- 00000000100101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness617 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises617 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  Core.mk_realises 4237568 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_false fact640) (dec_true fact641) (dec_false fact642) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow617 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact652, realises617⟩
-- 00001110100101010000001: sum(discrete-reals, sum(unit-interval-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness618 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact654, fact657, fact661, fact664, fact666, fact668, fact670, fact672, fact674, fact676, fact678, fact680, fact681, fact683, fact685, fact687, fact688, fact692, fact693, fact694, fact696, fact697, fact699⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises618 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  Core.mk_realises 4237680 (dec_false fact654) (dec_false fact657) (dec_false fact661) (dec_false fact664) (dec_true fact666) (dec_true fact668) (dec_true fact670) (dec_false fact672) (dec_true fact674) (dec_false fact676) (dec_false fact678) (dec_true fact680) (dec_false fact681) (dec_true fact683) (dec_false fact685) (dec_true fact687) (dec_false fact688) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact696) (dec_false fact697) (dec_true fact699)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow618 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact701, realises618⟩
-- 00000000100111010000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness630 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact702, fact704, fact706, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact723, fact725, fact726, fact727, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises630 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  Core.mk_realises 4241664 (dec_false fact702) (dec_false fact704) (dec_false fact706) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact723) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow630 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact730, realises630⟩
-- 00001110100111010000001: sum(unit-interval-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness631 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact653, fact656, fact660, fact663, fact665, fact667, fact669, fact671, fact673, fact675, fact677, fact679, fact731, fact682, fact684, fact686, fact732, fact691, fact733, fact734, fact695, fact735, fact698⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises631 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  Core.mk_realises 4241776 (dec_false fact653) (dec_false fact656) (dec_false fact660) (dec_false fact663) (dec_true fact665) (dec_true fact667) (dec_true fact669) (dec_false fact671) (dec_true fact673) (dec_false fact675) (dec_false fact677) (dec_true fact679) (dec_true fact731) (dec_true fact682) (dec_false fact684) (dec_true fact686) (dec_false fact732) (dec_false fact691) (dec_false fact733) (dec_false fact734) (dec_false fact695) (dec_false fact735) (dec_true fact698)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow631 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact700, realises631⟩
-- 00000000100101110000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness642 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises642 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  Core.mk_realises 4253952 (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_true fact749) (dec_true fact750) (dec_true fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow642 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact759, realises642⟩
-- 00001110100101110000001: sum(discrete-reals, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness643 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises643 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  Core.mk_realises 4254064 (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_true fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_true fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow643 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact783, realises643⟩
-- 00000000100111110000001: sum(either-or, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness654 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises654 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  Core.mk_realises 4258048 (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow654 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact807, realises654⟩
-- 00001110100111110000001: sum(either-or, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness655 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises655 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  Core.mk_realises 4258160 (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow655 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact831, realises655⟩
-- 00000000100111111000001: sum(nat-two-tops-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness665 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact571, fact703, fact705, fact707, fact576, fact578, fact580, fact582, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact643, fact832, fact722, fact724, fact602, fact604, fact606, fact608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises665 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  Core.mk_realises 4323584 (dec_false fact571) (dec_false fact703) (dec_false fact705) (dec_false fact707) (dec_false fact576) (dec_false fact578) (dec_false fact580) (dec_false fact582) (dec_true fact584) (dec_false fact586) (dec_false fact588) (dec_true fact590) (dec_true fact592) (dec_true fact594) (dec_true fact596) (dec_true fact643) (dec_true fact832) (dec_false fact722) (dec_false fact724) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_true fact608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow665 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact610, realises665⟩
-- 00001110100111111000001: two-omega-one-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness666 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace) := ⟨fact67, fact655, fact659, fact662, fact479, fact483, fact482, fact76, fact8, fact81, fact12, fact18, fact130, fact17, fact16, fact167, fact15, fact690, fact658, fact141, fact31, fact34, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises666 : Core.studyRow (TopologyByExample.TwoOmegaOneTopScottSpace) = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  Core.mk_realises 4323696 (dec_false fact67) (dec_false fact655) (dec_false fact659) (dec_false fact662) (dec_true fact479) (dec_true fact483) (dec_true fact482) (dec_false fact76) (dec_true fact8) (dec_false fact81) (dec_false fact12) (dec_true fact18) (dec_true fact130) (dec_true fact17) (dec_true fact16) (dec_true fact167) (dec_true fact15) (dec_false fact690) (dec_false fact658) (dec_false fact141) (dec_false fact31) (dec_false fact34) (dec_true fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow666 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoOmegaOneTopScottSpace), inferInstance, fact38, realises666⟩
-- 00000000100101000000101: sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness763 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact833, fact834, fact835, fact836, Shared03.fact1219, Shared03.fact1234, Shared03.fact1229, fact837, Shared03.fact1225, fact838, fact839, fact841, fact842, fact844, fact846, Shared03.fact1217, fact847, fact848, fact849, fact850, Shared03.fact1222, Shared03.fact1227, Shared03.fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises763 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  Core.mk_realises 5253376 (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false Shared03.fact1219) (dec_false Shared03.fact1234) (dec_false Shared03.fact1229) (dec_false fact837) (dec_true Shared03.fact1225) (dec_false fact838) (dec_false fact839) (dec_true fact841) (dec_false fact842) (dec_true fact844) (dec_false fact846) (dec_false Shared03.fact1217) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true Shared03.fact1222) (dec_false Shared03.fact1227) (dec_true Shared03.fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow763 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared03.fact1232, realises763⟩
-- 00001110100101000000101: sum(discrete-reals, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness764 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact851, fact853, fact855, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact872, fact873, fact874, fact875, fact876, fact877⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises764 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  Core.mk_realises 5253488 (dec_false fact851) (dec_false fact853) (dec_false fact855) (dec_false fact857) (dec_true fact858) (dec_true fact859) (dec_true fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_true fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_true fact877)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow764 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact878, realises764⟩
-- 00000000101101000000101: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness766 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact880, fact882, fact884, fact886, fact887, fact888, fact889, fact891, fact892, fact894, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact904, fact905, fact906, fact907, fact908, fact909⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises766 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  Core.mk_realises 5254400 (dec_false fact880) (dec_false fact882) (dec_false fact884) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact891) (dec_true fact892) (dec_false fact894) (dec_true fact896) (dec_true fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_true fact909)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow766 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact910, realises766⟩
-- 00001110101101000000101: sum(discrete-reals, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness767 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises767 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  Core.mk_realises 5254512 (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_true fact921) (dec_true fact922) (dec_false fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_true fact933)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow767 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact934, realises767⟩
-- 00000000001111000000101: sum(unit-interval-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness777 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises777 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  Core.mk_realises 5258240 (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_true fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_false fact956) (dec_true fact957)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow777 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact958, realises777⟩
-- 00000000100101010000101: sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness832 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact959, fact960, fact961, fact962, Shared00.fact1067, Shared00.fact1093, Shared00.fact1087, fact963, Shared00.fact1080, fact964, fact965, fact966, fact967, fact968, fact969, Shared00.fact1064, fact970, fact971, fact972, fact973, Shared00.fact1074, Shared00.fact1082, Shared00.fact1056⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises832 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  Core.mk_realises 5286144 (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false Shared00.fact1067) (dec_false Shared00.fact1093) (dec_false Shared00.fact1087) (dec_false fact963) (dec_true Shared00.fact1080) (dec_false fact964) (dec_false fact965) (dec_true fact966) (dec_false fact967) (dec_true fact968) (dec_false fact969) (dec_true Shared00.fact1064) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true Shared00.fact1074) (dec_false Shared00.fact1082) (dec_true Shared00.fact1056)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow832 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared00.fact1091, realises832⟩
-- 00001110100101010000101: sum(discrete-reals, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness833 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact974, fact976, fact978, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact995, fact996, fact997, fact998, fact999, fact1000⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises833 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  Core.mk_realises 5286256 (dec_false fact974) (dec_false fact976) (dec_false fact978) (dec_false fact980) (dec_true fact981) (dec_true fact982) (dec_true fact983) (dec_false fact984) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_true fact990) (dec_false fact991) (dec_true fact992) (dec_false fact993) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow833 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1001, realises833⟩
-- 00000000101101010000101: sum(discrete-reals, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness835 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1003, fact1005, fact1007, fact1009, fact1011, fact1013, fact1015, fact1017, fact1019, fact1021, fact1023, fact1025, fact1026, fact1028, fact1030, fact1032, fact1033, fact1035, fact1036, fact1037, fact1039, fact1040, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises835 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  Core.mk_realises 5287168 (dec_false fact1003) (dec_false fact1005) (dec_false fact1007) (dec_false fact1009) (dec_false fact1011) (dec_false fact1013) (dec_false fact1015) (dec_false fact1017) (dec_true fact1019) (dec_false fact1021) (dec_true fact1023) (dec_true fact1025) (dec_false fact1026) (dec_true fact1028) (dec_false fact1030) (dec_true fact1032) (dec_false fact1033) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1039) (dec_false fact1040) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow835 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1044, realises835⟩
-- 00001110101101010000101: sum(discrete-reals, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness836 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared02.fact1037, Shared02.fact1039, Shared02.fact1031, Shared02.fact1041, fact1045, fact1046, fact1047, Shared02.fact1003, Shared02.fact1035, Shared02.fact1006, Shared02.fact1014, Shared02.fact1022, Shared02.fact1019, Shared02.fact1032, Shared02.fact1020, Shared02.fact1018, Shared02.fact1033, Shared02.fact1043, Shared02.fact1024, Shared02.fact1023, Shared02.fact1026, Shared02.fact1036, Shared02.fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises836 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  Core.mk_realises 5287280 (dec_false Shared02.fact1037) (dec_false Shared02.fact1039) (dec_false Shared02.fact1031) (dec_false Shared02.fact1041) (dec_true fact1045) (dec_true fact1046) (dec_true fact1047) (dec_false Shared02.fact1003) (dec_true Shared02.fact1035) (dec_false Shared02.fact1006) (dec_true Shared02.fact1014) (dec_true Shared02.fact1022) (dec_false Shared02.fact1019) (dec_true Shared02.fact1032) (dec_false Shared02.fact1020) (dec_true Shared02.fact1018) (dec_false Shared02.fact1033) (dec_false Shared02.fact1043) (dec_false Shared02.fact1024) (dec_false Shared02.fact1023) (dec_true Shared02.fact1026) (dec_false Shared02.fact1036) (dec_true Shared02.fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow836 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared02.fact1038, realises836⟩
-- 00000000001111010000101: sum(unit-interval-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness846 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises846 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  Core.mk_realises 5291008 (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow846 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1071, realises846⟩
-- 00000000100101000000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness910 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1072, fact1073, fact1074, fact1075, Shared01.fact1341, Shared01.fact1362, Shared01.fact1356, fact1076, Shared01.fact1351, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, Shared01.fact1339, fact1083, fact1084, fact1085, fact1087, Shared01.fact1346, Shared01.fact1354, Shared01.fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises910 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  Core.mk_realises 7350528 (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false Shared01.fact1341) (dec_false Shared01.fact1362) (dec_false Shared01.fact1356) (dec_false fact1076) (dec_true Shared01.fact1351) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false Shared01.fact1339) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1087) (dec_true Shared01.fact1346) (dec_true Shared01.fact1354) (dec_true Shared01.fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow910 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared01.fact1360, realises910⟩
-- 00001110100101000000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness911 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1108, fact1109, fact1111, fact1112⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises911 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  Core.mk_realises 7350640 (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1108) (dec_true fact1109) (dec_true fact1111) (dec_true fact1112)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow911 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1113, realises911⟩
-- 00000000101101000000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness913 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises913 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  Core.mk_realises 7351552 (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_true fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow913 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1137, realises913⟩
-- 00001110101101000000111: sum(khalimsky-line, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness914 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises914 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  Core.mk_realises 7351664 (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_true fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_true fact1160)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow914 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1161, realises914⟩
-- 00000000100111000000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness922 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1162, fact1163, fact1164, fact1165, Shared03.fact1278, Shared03.fact1285, Shared03.fact1283, fact1166, Shared03.fact1280, fact1167, fact1168, fact1169, Shared03.fact1277, fact1170, fact1171, Shared03.fact1274, fact1173, fact1174, fact1176, fact1177, Shared03.fact1279, Shared03.fact1282, Shared03.fact1273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises922 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  Core.mk_realises 7354624 (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false Shared03.fact1278) (dec_false Shared03.fact1285) (dec_false Shared03.fact1283) (dec_false fact1166) (dec_true Shared03.fact1280) (dec_false fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true Shared03.fact1277) (dec_true fact1170) (dec_false fact1171) (dec_false Shared03.fact1274) (dec_false fact1173) (dec_false fact1174) (dec_false fact1176) (dec_false fact1177) (dec_true Shared03.fact1279) (dec_true Shared03.fact1282) (dec_true Shared03.fact1273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow922 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared03.fact1284, realises922⟩
-- 00001110100111000000111: sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness923 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨Shared00.fact1157, fact852, fact854, fact856, Shared00.fact1144, Shared00.fact1162, Shared00.fact1154, Shared00.fact1124, Shared00.fact1151, Shared00.fact1128, Shared00.fact1131, Shared00.fact1141, Shared00.fact1136, Shared00.fact1148, Shared00.fact1138, Shared00.fact1133, fact1178, fact871, fact1179, fact1107, Shared00.fact1146, fact1110, Shared00.fact1130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises923 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  Core.mk_realises 7354736 (dec_false Shared00.fact1157) (dec_false fact852) (dec_false fact854) (dec_false fact856) (dec_true Shared00.fact1144) (dec_true Shared00.fact1162) (dec_true Shared00.fact1154) (dec_false Shared00.fact1124) (dec_true Shared00.fact1151) (dec_false Shared00.fact1128) (dec_false Shared00.fact1131) (dec_true Shared00.fact1141) (dec_true Shared00.fact1136) (dec_true Shared00.fact1148) (dec_false Shared00.fact1138) (dec_false Shared00.fact1133) (dec_false fact1178) (dec_false fact871) (dec_false fact1179) (dec_false fact1107) (dec_true Shared00.fact1146) (dec_true fact1110) (dec_true Shared00.fact1130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow923 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared00.fact1159, realises923⟩
-- 00000000101111000000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness925 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact879, fact881, fact883, fact885, Shared03.fact1218, Shared03.fact1233, Shared03.fact1228, fact890, Shared03.fact1224, fact893, fact895, fact840, Shared03.fact1276, fact843, fact845, Shared03.fact1216, fact1172, fact903, fact1175, fact1086, Shared03.fact1221, Shared03.fact1281, Shared03.fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises925 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  Core.mk_realises 7355648 (dec_false fact879) (dec_false fact881) (dec_false fact883) (dec_false fact885) (dec_false Shared03.fact1218) (dec_false Shared03.fact1233) (dec_false Shared03.fact1228) (dec_false fact890) (dec_true Shared03.fact1224) (dec_false fact893) (dec_true fact895) (dec_true fact840) (dec_true Shared03.fact1276) (dec_true fact843) (dec_false fact845) (dec_false Shared03.fact1216) (dec_false fact1172) (dec_false fact903) (dec_false fact1175) (dec_false fact1086) (dec_true Shared03.fact1221) (dec_true Shared03.fact1281) (dec_true Shared03.fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow925 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared03.fact1231, realises925⟩
-- 00001110101111000000111: product(poset-two-zeros, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness926 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared03.fact911, fact470, fact473, fact476, Shared03.fact902, Shared03.fact913, Shared03.fact909, Shared03.fact885, Shared03.fact907, Shared03.fact888, Shared03.fact895, Shared03.fact901, Shared03.fact898, Shared03.fact905, Shared03.fact899, Shared03.fact896, Shared03.fact906, fact498, fact536, fact528, Shared03.fact904, Shared03.fact908, Shared03.fact894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises926 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  Core.mk_realises 7355760 (dec_false Shared03.fact911) (dec_false fact470) (dec_false fact473) (dec_false fact476) (dec_true Shared03.fact902) (dec_true Shared03.fact913) (dec_true Shared03.fact909) (dec_false Shared03.fact885) (dec_true Shared03.fact907) (dec_false Shared03.fact888) (dec_true Shared03.fact895) (dec_true Shared03.fact901) (dec_true Shared03.fact898) (dec_true Shared03.fact905) (dec_false Shared03.fact899) (dec_false Shared03.fact896) (dec_false Shared03.fact906) (dec_false fact498) (dec_false fact536) (dec_false fact528) (dec_true Shared03.fact904) (dec_true Shared03.fact908) (dec_true Shared03.fact894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow926 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact912, realises926⟩
-- 00000000100101010000111: sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness973 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1181, fact1183, fact1185, fact1187, Shared02.fact1240, Shared02.fact1256, Shared02.fact1251, fact1189, Shared02.fact1246, fact1191, fact1192, fact1194, fact1196, fact1198, fact1200, Shared02.fact1238, fact1202, fact1204, fact1206, fact1208, Shared02.fact1243, Shared02.fact1249, Shared02.fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises973 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  Core.mk_realises 7383296 (dec_false fact1181) (dec_false fact1183) (dec_false fact1185) (dec_false fact1187) (dec_false Shared02.fact1240) (dec_false Shared02.fact1256) (dec_false Shared02.fact1251) (dec_false fact1189) (dec_true Shared02.fact1246) (dec_false fact1191) (dec_false fact1192) (dec_true fact1194) (dec_false fact1196) (dec_true fact1198) (dec_false fact1200) (dec_true Shared02.fact1238) (dec_false fact1202) (dec_false fact1204) (dec_false fact1206) (dec_false fact1208) (dec_true Shared02.fact1243) (dec_true Shared02.fact1249) (dec_true Shared02.fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow973 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared02.fact1254, realises973⟩
-- 00001110100101010000111: sum(khalimsky-line, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness974 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1229, fact1230, fact1232, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises974 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  Core.mk_realises 7383408 (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_true fact1214) (dec_true fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1229) (dec_true fact1230) (dec_true fact1232) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow974 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1234, realises974⟩
-- 00000000101101010000111: sum(khalimsky-line, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness976 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1255, fact1256, fact1258, fact1259⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises976 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  Core.mk_realises 7384320 (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_false fact1244) (dec_true fact1245) (dec_true fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1255) (dec_true fact1256) (dec_true fact1258) (dec_true fact1259)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow976 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1260, realises976⟩
-- 00001110101101010000111: sum(khalimsky-line, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness977 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1180, fact1182, fact1184, fact1186, fact1261, fact1262, fact1263, fact1188, Shared03.fact1123, fact1190, fact1264, fact1193, fact1195, fact1197, fact1199, Shared03.fact1120, fact1201, fact1203, fact1205, fact1207, Shared03.fact1121, Shared03.fact1124, Shared03.fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises977 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  Core.mk_realises 7384432 (dec_false fact1180) (dec_false fact1182) (dec_false fact1184) (dec_false fact1186) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1188) (dec_true Shared03.fact1123) (dec_false fact1190) (dec_true fact1264) (dec_true fact1193) (dec_false fact1195) (dec_true fact1197) (dec_false fact1199) (dec_true Shared03.fact1120) (dec_false fact1201) (dec_false fact1203) (dec_false fact1205) (dec_false fact1207) (dec_true Shared03.fact1121) (dec_true Shared03.fact1124) (dec_true Shared03.fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow977 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact1125, realises977⟩
-- 00000000100111010000111: sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness985 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1265, fact1266, fact1267, fact1268, Shared00.fact1166, Shared00.fact1172, Shared00.fact1170, fact1269, Shared00.fact1168, fact1270, fact1271, fact1272, Shared00.fact1165, fact1273, fact1274, Shared00.fact1164, fact1275, fact1276, fact1277, fact1278, Shared00.fact1167, Shared00.fact1169, Shared00.fact1163⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises985 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  Core.mk_realises 7387392 (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false Shared00.fact1166) (dec_false Shared00.fact1172) (dec_false Shared00.fact1170) (dec_false fact1269) (dec_true Shared00.fact1168) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_true Shared00.fact1165) (dec_true fact1273) (dec_false fact1274) (dec_true Shared00.fact1164) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_true Shared00.fact1167) (dec_true Shared00.fact1169) (dec_true Shared00.fact1163)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow985 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared00.fact1171, realises985⟩
-- 00001110100111010000111: sum(unit-interval-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness986 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared01.fact1385, fact975, fact977, fact979, Shared01.fact1378, Shared01.fact1388, Shared01.fact1384, Shared01.fact1363, Shared01.fact1382, Shared01.fact1364, Shared01.fact1367, Shared01.fact1376, Shared01.fact1372, Shared01.fact1380, Shared01.fact1374, Shared01.fact1369, fact1279, fact994, fact1280, fact1228, Shared01.fact1379, fact1231, Shared01.fact1366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises986 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  Core.mk_realises 7387504 (dec_false Shared01.fact1385) (dec_false fact975) (dec_false fact977) (dec_false fact979) (dec_true Shared01.fact1378) (dec_true Shared01.fact1388) (dec_true Shared01.fact1384) (dec_false Shared01.fact1363) (dec_true Shared01.fact1382) (dec_false Shared01.fact1364) (dec_false Shared01.fact1367) (dec_true Shared01.fact1376) (dec_true Shared01.fact1372) (dec_true Shared01.fact1380) (dec_false Shared01.fact1374) (dec_true Shared01.fact1369) (dec_false fact1279) (dec_false fact994) (dec_false fact1280) (dec_false fact1228) (dec_true Shared01.fact1379) (dec_true fact1231) (dec_true Shared01.fact1366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow986 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared01.fact1386, realises986⟩
-- 00000000101111010000111: sum(unit-interval-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness988 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1002, fact1004, fact1006, fact1008, fact1010, fact1012, fact1014, fact1016, fact1018, fact1020, fact1022, fact1024, fact1281, fact1027, fact1029, fact1031, fact1282, fact1034, fact1283, fact1254, fact1038, fact1257, fact1041⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises988 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  Core.mk_realises 7388416 (dec_false fact1002) (dec_false fact1004) (dec_false fact1006) (dec_false fact1008) (dec_false fact1010) (dec_false fact1012) (dec_false fact1014) (dec_false fact1016) (dec_true fact1018) (dec_false fact1020) (dec_true fact1022) (dec_true fact1024) (dec_true fact1281) (dec_true fact1027) (dec_false fact1029) (dec_true fact1031) (dec_false fact1282) (dec_false fact1034) (dec_false fact1283) (dec_false fact1254) (dec_true fact1038) (dec_true fact1257) (dec_true fact1041)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow988 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1043, realises988⟩
-- 00001110101111010000111: unit-interval-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness989 : (¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T1Space TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T2Space TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (CompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Finite TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Countable TopologyByExample.UnitIntervalScottSpace)) ∧ (FirstCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (SecondCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (BaireSpace TopologyByExample.UnitIntervalScottSpace) := ⟨Shared03.fact910, Shared02.fact1028, Shared02.fact1030, Shared02.fact1040, Shared03.fact891, Shared03.fact893, Shared03.fact892, Shared03.fact883, Shared03.fact1122, Shared03.fact887, Shared03.fact889, Shared03.fact900, Shared03.fact897, Shared03.fact890, Shared03.fact886, Shared03.fact1119, Shared00.fact1209, Shared02.fact1042, fact1284, Shared03.fact882, Shared03.fact903, Shared03.fact881, Shared03.fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises989 : Core.studyRow (TopologyByExample.UnitIntervalScottSpace) = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  Core.mk_realises 7388528 (dec_false Shared03.fact910) (dec_false Shared02.fact1028) (dec_false Shared02.fact1030) (dec_false Shared02.fact1040) (dec_true Shared03.fact891) (dec_true Shared03.fact893) (dec_true Shared03.fact892) (dec_false Shared03.fact883) (dec_true Shared03.fact1122) (dec_false Shared03.fact887) (dec_true Shared03.fact889) (dec_true Shared03.fact900) (dec_true Shared03.fact897) (dec_true Shared03.fact890) (dec_false Shared03.fact886) (dec_true Shared03.fact1119) (dec_false Shared00.fact1209) (dec_false Shared02.fact1042) (dec_false fact1284) (dec_false Shared03.fact882) (dec_true Shared03.fact903) (dec_true Shared03.fact881) (dec_true Shared03.fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow989 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UnitIntervalScottSpace), inferInstance, Shared03.fact880, realises989⟩
-- 10001000000000000001111: closed-extension(sum(cofinite-naturals, product(two-limit-sequence, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1018 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact1285, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1018 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  Core.mk_realises 7864337 (dec_true fact1285) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1018 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))), inferInstance, fact1310, realises1018⟩
-- 00000000000101100001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1028 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1311, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1028 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  Core.mk_realises 7890944 (dec_false fact1311) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_true fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_true fact1335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1028 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1336, realises1028⟩
-- 10000000000101100001111: closed-extension(sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1029 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1337, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1029 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  Core.mk_realises 7890945 (dec_true fact1337) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1029 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1362, realises1029⟩
-- 00001110000101100001111: sum(khalimsky-line, product(two-limit-sequence, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1032 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1364, fact1365, fact1366, fact1367, fact1369, fact1372, fact1373, fact1375, fact1377, fact1379, fact1381, fact1383, fact1384, fact1386, fact1388, fact1390, fact1391, fact1392, fact1393, fact1395, fact1397, fact1399, fact1401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1032 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  Core.mk_realises 7891056 (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1369) (dec_true fact1372) (dec_true fact1373) (dec_false fact1375) (dec_false fact1377) (dec_false fact1379) (dec_false fact1381) (dec_true fact1383) (dec_false fact1384) (dec_true fact1386) (dec_true fact1388) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1395) (dec_true fact1397) (dec_true fact1399) (dec_true fact1401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1032 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1403, realises1032⟩
-- 10001110000101100001111: sum(khalimsky-line, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1033 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1033 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  Core.mk_realises 7891057 (dec_true fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1415) (dec_false fact1416) (dec_true fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1033 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1427, realises1033⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1428, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false fact1428) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1452, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1453, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true fact1453) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_true fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1477, realises1044⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1363, fact1478, fact1479, fact1480, fact1368, fact1371, fact1370, fact1374, fact1376, fact1378, fact1380, fact1382, fact1481, fact1385, fact1387, fact1389, fact1482, fact1483, fact1484, fact1394, fact1396, fact1398, fact1400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false fact1363) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1368) (dec_true fact1371) (dec_true fact1370) (dec_false fact1374) (dec_false fact1376) (dec_false fact1378) (dec_false fact1380) (dec_true fact1382) (dec_true fact1481) (dec_true fact1385) (dec_true fact1387) (dec_false fact1389) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1394) (dec_true fact1396) (dec_true fact1398) (dec_true fact1400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1402, realises1047⟩
-- 00001100100000000000001: uncountable-johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1118 : (¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := ⟨fact1491, fact1492, fact1494, fact1495, fact1496, fact1487, fact1488, fact1490, fact1485, fact1499, fact1498, fact1500, fact1501, fact1497, fact1502, fact1493, fact1503, fact1505, fact1506, fact1507, fact1489, fact1508, fact1509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1118 : Core.studyRow (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  Core.mk_realises 4194608 (dec_false fact1491) (dec_false fact1492) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_true fact1487) (dec_false fact1488) (dec_false fact1490) (dec_true fact1485) (dec_false fact1499) (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_false fact1497) (dec_false fact1502) (dec_false fact1493) (dec_false fact1503) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1489) (dec_false fact1508) (dec_true fact1509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo), inferInstance, fact1486, realises1118⟩
-- 00001100100010000000001: closed-extension(open-extension(uncountable-johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1119 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1511, fact1512, fact1515, fact1520, fact1522, fact1524, fact1526, fact1528, fact1530, fact1532, fact1534, fact1536, fact1538, fact1540, fact1542, fact1514, fact1544, fact1552, fact1554, fact1556, fact1550, fact1558, fact1559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1119 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  Core.mk_realises 4198704 (dec_false fact1511) (dec_false fact1512) (dec_false fact1515) (dec_false fact1520) (dec_true fact1522) (dec_true fact1524) (dec_false fact1526) (dec_false fact1528) (dec_true fact1530) (dec_false fact1532) (dec_false fact1534) (dec_false fact1536) (dec_true fact1538) (dec_false fact1540) (dec_false fact1542) (dec_false fact1514) (dec_false fact1544) (dec_false fact1552) (dec_false fact1554) (dec_false fact1556) (dec_false fact1550) (dec_false fact1558) (dec_true fact1559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))), inferInstance, fact1561, realises1119⟩
-- 00001100100000000000000: sum(smyth-powerdomain-rationals, uncountable-johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1137 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T1Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T2Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(CompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Finite ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Countable ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(BaireSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1137 : Core.studyRow ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) = (fun i ↦ (304 : Nat).testBit i.val) :=
  Core.mk_realises 304 (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)), inferInstance, fact1585, realises1137⟩
-- 00001100100010000000000: sum(closed-extension(open-extension(uncountable-johnstone-dcpo)), open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1169 : (¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) := ⟨fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1169 : Core.studyRow ((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (4400 : Nat).testBit i.val) :=
  Core.mk_realises 4400 (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_true fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1169 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4400 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1609, realises1169⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
