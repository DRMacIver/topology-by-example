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
private noncomputable abbrev sp0 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp1 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp2 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp4 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp5 := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp6 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp8 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp9 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp10 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp12 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp13 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp17 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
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
  propLogic67 _ _ _ Shared02.fact1121 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact1 : ¬(T1Space (sp33)) :=
  propLogic67 _ _ _ Shared00.fact902 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic67 _ _ _ Shared00.fact967 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact3 : ¬(T2Space (sp33)) :=
  propLogic67 _ _ _ Shared00.fact970 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic67 _ _ _ Shared03.fact507 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic67 _ _ _ Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic67 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic67 _ _ _ Shared02.fact1092 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact8 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
private theorem fact9 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic68 _ _ _ Shared02.fact1082 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact10 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic66 _ _ _ Shared03.fact516 fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact1095 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact12 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
private theorem fact13 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic65 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact15 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
private theorem fact16 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic5 _ _ fact16 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1076 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic66 _ _ _ Shared02.fact1110 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact21 : ¬(CompactSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact1105 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact22 : LocallyCompactSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1075 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact23 : LocallyCompactSpace (sp33) :=
  propLogic66 _ _ _ Shared02.fact1109 fact22 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact24 : ¬(PrespectralSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact1094 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact25 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact1066 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact26 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic65 _ _ _ fact25 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact27 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic67 _ _ _ Shared00.fact968 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact28 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic67 _ _ _ Shared00.fact971 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact29 : ¬(Finite (sp33)) :=
  propLogic67 _ _ _ Shared00.fact966 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact30 : ¬(Countable (sp33)) :=
  propLogic67 _ _ _ Shared02.fact1091 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact31 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
private theorem fact32 : ¬(FirstCountableTopology (sp60)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact33 : ¬(FirstCountableTopology (sp33)) :=
  propLogic65 _ _ _ fact32 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact34 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic10 _ _ fact31 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact35 : ¬(SecondCountableTopology (sp60)) :=
  propLogic20 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact36 : ¬(SecondCountableTopology (sp33)) :=
  propLogic65 _ _ _ fact35 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact37 : ¬(BaireSpace (sp33)) :=
  propLogic67 _ _ _ Shared02.fact1097 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact38 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
private theorem fact39 : T0Space (sp60) :=
  propLogic68 _ _ _ Shared03.fact1100 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact40 : T0Space (sp33) :=
  propLogic66 _ _ _ Shared03.fact522 fact39 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp60)))
private theorem fact41 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic2 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp33)))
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
private theorem fact44 : ¬(T1Space (sp15)) :=
  have _h79 : Nonempty (sp33) := condition43
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact45 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h82 : Nonempty (sp33) := condition43
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact46 : ¬(T2Space (sp15)) :=
  have _h85 : Nonempty (sp33) := condition43
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact47 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic2 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact48 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic2 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact49 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic2 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact50 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic2 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact51 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic4 _ _ fact10 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact52 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic2 _ _ fact11 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact53 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic2 _ _ fact14 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact54 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic4 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact55 : CompactSpace (sp15) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact56 : LocallyCompactSpace (sp15) :=
  propLogic4 _ _ fact23 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact57 : ¬(PrespectralSpace (sp15)) :=
  propLogic2 _ _ fact24 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact58 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic2 _ _ fact26 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact59 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic2 _ _ fact27 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact60 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h114 : Nonempty (sp33) := condition43
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact61 : ¬(Finite (sp15)) :=
  propLogic2 _ _ fact29 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact62 : ¬(Countable (sp15)) :=
  propLogic2 _ _ fact30 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact63 : ¬(FirstCountableTopology (sp15)) :=
  propLogic2 _ _ fact33 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact64 : ¬(SecondCountableTopology (sp15)) :=
  propLogic2 _ _ fact36 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact65 : ¬(BaireSpace (sp15)) :=
  propLogic2 _ _ fact37 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact66 : T0Space (sp15) :=
  propLogic4 _ _ fact40 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact67 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
private theorem fact68 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic67 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact69 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic14 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact70 : ¬(T1Space (sp21)) :=
  propLogic16 _ _ _ Shared03.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact71 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact854 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact72 : ¬(T2Space (sp21)) :=
  propLogic16 _ _ _ Shared03.fact870 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact73 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact74 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact863 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact75 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact76 : ¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact77 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic67 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact78 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic14 _ _ _ fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact79 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic66 _ _ _ fact8 Shared03.fact1236 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact80 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact987 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact81 : ¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact82 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic67 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic14 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic67 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact85 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic14 _ _ _ fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact86 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic66 _ _ _ fact18 Shared02.fact696 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact87 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact118 fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact88 : ¬(CompactSpace (sp47)) :=
  propLogic65 _ _ _ Shared02.fact692 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact89 : ¬(CompactSpace (sp21)) :=
  propLogic14 _ _ _ fact88 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact90 : LocallyCompactSpace (sp47) :=
  propLogic66 _ _ _ fact17 Shared02.fact701 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact91 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact117 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact92 : PrespectralSpace (sp47) :=
  propLogic66 _ _ _ fact16 Shared02.fact694 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact93 : PrespectralSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact641 fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact94 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic65 _ _ _ Shared03.fact1227 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact95 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic14 _ _ _ fact94 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic65 _ _ _ Shared02.fact703 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic14 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact874 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact99 : ¬(Finite (sp21)) :=
  propLogic16 _ _ _ Shared03.fact851 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact100 : ¬(Countable (sp47)) :=
  propLogic65 _ _ _ Shared02.fact697 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact101 : ¬(Countable (sp21)) :=
  propLogic14 _ _ _ fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact102 : ¬(FirstCountableTopology (sp47)) :=
  propLogic67 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact103 : ¬(FirstCountableTopology (sp21)) :=
  propLogic14 _ _ _ fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact104 : ¬(SecondCountableTopology (sp47)) :=
  propLogic65 _ _ _ Shared03.fact1239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact105 : ¬(SecondCountableTopology (sp21)) :=
  propLogic14 _ _ _ fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact106 : ¬(BaireSpace (sp21)) :=
  propLogic16 _ _ _ Shared03.fact628 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact107 : T0Space (sp47) :=
  propLogic66 _ _ _ fact38 Shared03.fact1243 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact108 : T0Space (sp21) :=
  propLogic19 _ _ _ Shared03.fact177 fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact109 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic20 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact110 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic65 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact111 : ¬(T1Space (sp34)) :=
  propLogic67 _ _ _ Shared02.fact673 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic67 _ _ _ Shared02.fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact113 : ¬(T2Space (sp34)) :=
  propLogic67 _ _ _ Shared02.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact115 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic65 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact863 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic20 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic65 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact122 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact987 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact123 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic66 _ _ _ Shared02.fact1082 fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic20 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic65 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact118 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact1076 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact130 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact131 : CompactSpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact638 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact132 : CompactSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact1069 fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact133 : LocallyCompactSpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact117 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact134 : LocallyCompactSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact1075 fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact135 : PrespectralSpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact641 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact136 : PrespectralSpace (sp34) :=
  propLogic66 _ _ _ Shared03.fact1072 fact135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic67 _ _ _ Shared03.fact1066 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic67 _ _ _ Shared02.fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic67 _ _ _ Shared02.fact713 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact140 : ¬(Finite (sp34)) :=
  propLogic67 _ _ _ Shared00.fact531 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact141 : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
private theorem fact142 : ¬(Countable (sp59)) :=
  propLogic20 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact143 : ¬(Countable (sp34)) :=
  propLogic65 _ _ _ fact142 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact144 : ¬(FirstCountableTopology (sp59)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact145 : ¬(FirstCountableTopology (sp34)) :=
  propLogic65 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact146 : ¬(SecondCountableTopology (sp59)) :=
  propLogic20 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact147 : ¬(SecondCountableTopology (sp34)) :=
  propLogic65 _ _ _ fact146 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact148 : ¬(BaireSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact628 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact149 : ¬(BaireSpace (sp34)) :=
  propLogic65 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact150 : T0Space (sp59) :=
  propLogic68 _ _ _ Shared03.fact177 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact151 : T0Space (sp34) :=
  propLogic66 _ _ _ Shared03.fact1100 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp59)))
private theorem fact152 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1121 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact153 : ¬(T1Space (sp58)) :=
  propLogic13 _ _ _ Shared00.fact902 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact154 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic13 _ _ _ Shared00.fact967 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact155 : ¬(T2Space (sp58)) :=
  propLogic13 _ _ _ Shared00.fact970 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact156 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact507 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact158 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic13 _ _ _ Shared03.fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact159 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1092 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact160 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic68 _ _ _ Shared03.fact516 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact161 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1095 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact162 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact163 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic68 _ _ _ Shared02.fact1110 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact164 : ¬(CompactSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1105 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact165 : LocallyCompactSpace (sp58) :=
  propLogic68 _ _ _ Shared02.fact1109 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact166 : ¬(PrespectralSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1094 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact167 : TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact15 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact168 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic68 _ _ _ Shared03.fact501 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact169 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic13 _ _ _ Shared00.fact968 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact170 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic13 _ _ _ Shared00.fact971 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact171 : ¬(Finite (sp58)) :=
  propLogic13 _ _ _ Shared00.fact966 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact172 : ¬(Countable (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1091 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact173 : ¬(FirstCountableTopology (sp58)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact174 : ¬(SecondCountableTopology (sp58)) :=
  propLogic20 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact175 : ¬(BaireSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact1097 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact176 : T0Space (sp58) :=
  propLogic68 _ _ _ Shared03.fact522 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact177 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic2 _ _ fact152 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition178 : Nonempty (sp58) := by
  have h348 : Nonempty TopologyByExample.RealScottSpace := condition42
  let : Nonempty TopologyByExample.RealScottSpace := h348
  have h347 : Nonempty (sp58) := inferInstance
  exact h347
private theorem fact179 : ¬(T1Space (sp40)) :=
  have _h349 : Nonempty (sp58) := condition178
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact180 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h352 : Nonempty (sp58) := condition178
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact181 : ¬(T2Space (sp40)) :=
  have _h355 : Nonempty (sp58) := condition178
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact182 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic2 _ _ fact156 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact183 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic2 _ _ fact157 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact184 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic2 _ _ fact158 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact185 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic2 _ _ fact159 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact186 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic4 _ _ fact160 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact187 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic2 _ _ fact161 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact188 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic2 _ _ fact162 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact189 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic4 _ _ fact163 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact190 : CompactSpace (sp40) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact191 : LocallyCompactSpace (sp40) :=
  propLogic4 _ _ fact165 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact192 : ¬(PrespectralSpace (sp40)) :=
  propLogic2 _ _ fact166 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic4 _ _ fact168 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic2 _ _ fact169 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h384 : Nonempty (sp58) := condition178
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact196 : ¬(Finite (sp40)) :=
  propLogic2 _ _ fact171 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact197 : ¬(Countable (sp40)) :=
  propLogic2 _ _ fact172 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact198 : ¬(FirstCountableTopology (sp40)) :=
  propLogic2 _ _ fact173 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact199 : ¬(SecondCountableTopology (sp40)) :=
  propLogic2 _ _ fact174 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact200 : ¬(BaireSpace (sp40)) :=
  propLogic2 _ _ fact175 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact201 : T0Space (sp40) :=
  propLogic4 _ _ fact176 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic65 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact203 : ¬(T1Space (sp59)) :=
  propLogic13 _ _ _ Shared03.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact204 : ¬(T1Space (sp48)) :=
  propLogic65 _ _ _ fact203 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact854 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic65 _ _ _ fact205 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact207 : ¬(T2Space (sp59)) :=
  propLogic13 _ _ _ Shared03.fact870 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact208 : ¬(T2Space (sp48)) :=
  propLogic65 _ _ _ fact207 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact209 : ¬(TopologyByExample.DSpace (sp48)) :=
  propLogic65 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact210 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact211 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact212 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic65 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact213 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact243 fact122 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact214 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact215 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic65 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact216 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact236 fact128 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact217 : ¬(CompactSpace (sp48)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact218 : LocallyCompactSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact235 fact133 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact219 : PrespectralSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact232 fact135 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact220 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact1111 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact221 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact229 fact220 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact222 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact223 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact874 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact224 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic65 _ _ _ fact223 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact225 : ¬(Finite (sp48)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact226 : ¬(Countable (sp48)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact227 : ¬(FirstCountableTopology (sp48)) :=
  propLogic65 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact228 : ¬(SecondCountableTopology (sp48)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact229 : ¬(BaireSpace (sp48)) :=
  propLogic65 _ _ _ fact148 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact230 : T0Space (sp48) :=
  propLogic66 _ _ _ Shared03.fact246 fact150 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact231 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic65 _ _ _ fact109 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact232 : ¬(T1Space (sp18)) :=
  propLogic67 _ _ _ Shared02.fact239 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact233 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic67 _ _ _ Shared02.fact219 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact234 : ¬(T2Space (sp18)) :=
  propLogic67 _ _ _ Shared02.fact241 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact235 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic65 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact236 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact237 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic65 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact239 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic66 _ _ _ Shared02.fact224 fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic65 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact242 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic66 _ _ _ Shared02.fact204 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact243 : CompactSpace (sp18) :=
  propLogic66 _ _ _ Shared02.fact195 fact131 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact244 : LocallyCompactSpace (sp18) :=
  propLogic66 _ _ _ Shared02.fact220 fact133 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact245 : PrespectralSpace (sp18) :=
  propLogic66 _ _ _ Shared02.fact199 fact135 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact246 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic66 _ _ _ Shared02.fact192 fact220 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact247 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic67 _ _ _ Shared02.fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact248 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic67 _ _ _ Shared02.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact249 : ¬(Finite (sp18)) :=
  propLogic67 _ _ _ Shared02.fact209 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact250 : ¬(Countable (sp18)) :=
  propLogic67 _ _ _ Shared02.fact206 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact251 : ¬(FirstCountableTopology (sp18)) :=
  propLogic65 _ _ _ fact144 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact252 : ¬(SecondCountableTopology (sp18)) :=
  propLogic67 _ _ _ Shared02.fact226 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact253 : ¬(BaireSpace (sp18)) :=
  propLogic65 _ _ _ fact148 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact254 : T0Space (sp18) :=
  propLogic66 _ _ _ Shared02.fact238 fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp59)))
private theorem fact255 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic68 _ _ _ Shared03.fact94 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact256 : ¬(Finite (sp59)) :=
  propLogic13 _ _ _ Shared03.fact851 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact257 : ¬(T1Space (sp38)) :=
  propLogic16 _ _ _ Shared03.fact282 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact281 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact259 : ¬(T2Space (sp38)) :=
  propLogic16 _ _ _ Shared03.fact283 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact260 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact261 : ¬(BaireSpace (sp38)) :=
  propLogic16 _ _ _ Shared03.fact280 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp66)))
private theorem fact262 : TopologyByExample.TDSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact492 Shared01.fact849 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact263 : T1Space (sp53) :=
  propLogic66 _ _ _ Shared03.fact472 Shared01.fact852 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact264 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact841 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact265 : ¬(T2Space (sp53)) :=
  propLogic65 _ _ _ Shared01.fact853 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact266 : TopologyByExample.DSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact473 Shared01.fact838 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact267 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact854 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact847 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact269 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic65 _ _ _ Shared01.fact819 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact845 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact271 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact820 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact272 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact822 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact273 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic67 _ _ _ Shared03.fact461 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact274 : ¬(CompactSpace (sp53)) :=
  propLogic67 _ _ _ Shared03.fact483 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact275 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic67 _ _ _ Shared03.fact454 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact276 : ¬(PrespectralSpace (sp53)) :=
  propLogic67 _ _ _ Shared03.fact455 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact277 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact824 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact278 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact844 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact279 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact855 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact280 : ¬(Finite (sp53)) :=
  propLogic65 _ _ _ Shared01.fact839 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact281 : Countable (sp53) :=
  propLogic66 _ _ _ Shared03.fact487 Shared01.fact835 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact282 : ¬(FirstCountableTopology (sp53)) :=
  propLogic65 _ _ _ Shared01.fact840 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact283 : ¬(SecondCountableTopology (sp53)) :=
  propLogic65 _ _ _ Shared01.fact846 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact284 : ¬(BaireSpace (sp53)) :=
  propLogic65 _ _ _ Shared01.fact821 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
private theorem fact285 : T0Space (sp53) :=
  propLogic66 _ _ _ Shared03.fact496 Shared01.fact851 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h568 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nonempty (sp38) := by
  have h569 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition286
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h569
  have h567 : Nonempty (sp38) := inferInstance
  exact h567
private theorem fact288 : ¬(T1Space (sp20)) :=
  have _h570 : Nonempty (sp38) := condition287
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact289 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h573 : Nonempty (sp38) := condition287
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact290 : ¬(T2Space (sp20)) :=
  have _h576 : Nonempty (sp38) := condition287
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h579 : Nonempty (sp38) := condition287
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact292 : ¬(BaireSpace (sp20)) :=
  propLogic2 _ _ fact261 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact293 : TopologyByExample.TDSpace (sp61) :=
  propLogic66 _ _ _ Shared03.fact492 Shared00.fact917 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp66)))
private theorem fact294 : ¬(T1Space (sp61)) :=
  propLogic65 _ _ _ Shared00.fact919 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp66)))
private theorem fact295 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic65 _ _ _ Shared00.fact912 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact296 : ¬(T2Space (sp61)) :=
  propLogic65 _ _ _ Shared00.fact921 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp66)))
private theorem fact297 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic65 _ _ _ Shared01.fact1001 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact298 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic65 _ _ _ Shared00.fact922 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp66)))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic65 _ _ _ Shared00.fact915 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition300 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h599 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty TopologyByExample.NatUpperSpace := by
  have h601 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h601
private theorem fact302 : ¬(AlexandrovDiscrete (sp66)) :=
  have _h600 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h602 : Nonempty TopologyByExample.NatUpperSpace := condition301
  propLogic16 _ _ _ Shared03.fact1299 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact303 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic65 _ _ _ fact302 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp66)))
private theorem fact304 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic65 _ _ _ Shared01.fact1013 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp66)))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp66)) :=
  have _h609 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h610 : Nonempty TopologyByExample.NatUpperSpace := condition301
  propLogic16 _ _ _ Shared03.fact1302 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact306 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic65 _ _ _ fact305 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact307 : ¬(TopologyByExample.CSpace (sp66)) :=
  have _h615 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h616 : Nonempty TopologyByExample.NatUpperSpace := condition301
  propLogic16 _ _ _ Shared03.fact1301 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic65 _ _ _ fact307 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp66)))
private theorem fact309 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact461 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact310 : ¬(CompactSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact483 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact311 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact454 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp66)))
private theorem fact312 : ¬(PrespectralSpace (sp61)) :=
  propLogic67 _ _ _ Shared03.fact455 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp66)))
private theorem fact313 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  propLogic65 _ _ _ Shared01.fact990 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp66)))
private theorem fact314 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h631 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h632 : Nonempty TopologyByExample.NatUpperSpace := condition301
  propLogic16 _ _ _ Shared03.fact1315 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic65 _ _ _ fact314 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp66)))
private theorem fact316 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic65 _ _ _ Shared00.fact925 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp66)))
private theorem fact317 : ¬(Finite (sp66)) :=
  have _h639 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h640 : Nonempty TopologyByExample.NatUpperSpace := condition301
  propLogic14 _ _ _ Shared03.fact851 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact318 : ¬(Finite (sp61)) :=
  propLogic65 _ _ _ fact317 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp66)))
private theorem fact319 : Countable (sp61) :=
  propLogic66 _ _ _ Shared03.fact487 Shared01.fact999 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact320 : FirstCountableTopology (sp66) :=
  propLogic17 _ _ _ Shared03.fact1313 Shared03.fact655 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact321 : FirstCountableTopology (sp61) :=
  propLogic66 _ _ _ Shared03.fact478 fact320 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact322 : SecondCountableTopology (sp66) :=
  propLogic17 _ _ _ Shared03.fact1310 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact323 : SecondCountableTopology (sp61) :=
  propLogic66 _ _ _ Shared03.fact488 fact322 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp66)))
private theorem fact324 : ¬(BaireSpace (sp61)) :=
  propLogic65 _ _ _ Shared00.fact907 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp66)))
private theorem fact325 : T0Space (sp61) :=
  propLogic66 _ _ _ Shared03.fact496 Shared01.fact1022 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp66)))
private theorem fact326 : TopologyByExample.TDSpace (sp69) :=
  propLogic19 _ _ _ Shared03.fact758 Shared00.fact950 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact327 : T1Space (sp69) :=
  propLogic19 _ _ _ Shared03.fact718 Shared00.fact953 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact328 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact755 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact329 : ¬(T2Space (sp69)) :=
  propLogic16 _ _ _ Shared03.fact768 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact330 : TopologyByExample.DSpace (sp69) :=
  propLogic19 _ _ _ Shared03.fact719 Shared00.fact943 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact331 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact720 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact332 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact721 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact333 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic16 _ _ _ Shared03.fact715 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact334 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact759 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact335 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact723 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact336 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact722 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition337 : Nonempty ℚ := by
  have h682 : Nonempty ℚ := inferInstance
  exact h682
private theorem fact338 : ¬(TopologyByExample.CoreCompactSpace (sp70)) :=
  have _h681 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h683 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact461 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact339 : ¬(TopologyByExample.CoreCompactSpace (sp69)) :=
  propLogic14 _ _ _ fact338 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact340 : ¬(CompactSpace (sp70)) :=
  have _h688 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h689 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact483 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact341 : ¬(CompactSpace (sp69)) :=
  propLogic14 _ _ _ fact340 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact342 : ¬(LocallyCompactSpace (sp70)) :=
  have _h694 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h695 : Nonempty ℚ := condition337
  propLogic48 _ _ _ Shared03.fact454 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact343 : ¬(LocallyCompactSpace (sp69)) :=
  propLogic14 _ _ _ fact342 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact344 : ¬(PrespectralSpace (sp70)) :=
  have _h700 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h701 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact455 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact345 : ¬(PrespectralSpace (sp69)) :=
  propLogic14 _ _ _ fact344 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact346 : ¬(TopologyByExample.CoherentSpace (sp69)) :=
  propLogic14 _ _ _ Shared00.fact938 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact347 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  have _h708 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h709 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact484 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact348 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic14 _ _ _ fact347 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact772 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact350 : ¬(Finite (sp69)) :=
  propLogic16 _ _ _ Shared03.fact748 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact351 : Countable (sp69) :=
  propLogic19 _ _ _ Shared03.fact725 Shared00.fact939 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact352 : FirstCountableTopology (sp70) :=
  propLogic18 _ _ _ Shared03.fact1313 Shared03.fact478 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact353 : FirstCountableTopology (sp69) :=
  propLogic19 _ _ _ Shared03.fact751 fact352 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact354 : SecondCountableTopology (sp70) :=
  propLogic18 _ _ _ Shared03.fact1310 Shared03.fact488 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact355 : SecondCountableTopology (sp69) :=
  propLogic19 _ _ _ Shared03.fact750 fact354 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact356 : ¬(BaireSpace (sp69)) :=
  propLogic16 _ _ _ Shared03.fact728 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact357 : T0Space (sp69) :=
  propLogic19 _ _ _ Shared03.fact764 Shared00.fact952 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp70)))
private theorem fact358 : ¬(AlexandrovDiscrete (sp70)) :=
  have _h731 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h732 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact876 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact359 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  have _h735 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h736 : Nonempty ℚ := condition337
  propLogic43 _ _ _ _ _ Shared03.fact891 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact360 : ¬(TopologyByExample.BSpace (sp70)) :=
  have _h739 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h740 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact879 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact361 : ¬(TopologyByExample.CSpace (sp70)) :=
  have _h743 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h744 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact878 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact362 : ¬(Finite (sp70)) :=
  have _h747 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h748 : Nonempty ℚ := condition337
  propLogic20 _ _ _ Shared03.fact889 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
private theorem fact363 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic67 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact364 : ¬(T1Space (sp16)) :=
  propLogic67 _ _ _ Shared03.fact766 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact365 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact342 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact366 : ¬(T2Space (sp16)) :=
  propLogic67 _ _ _ Shared02.fact345 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact367 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic14 _ _ _ Shared01.fact1001 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact368 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic65 _ _ _ fact367 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact369 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic14 _ _ _ Shared00.fact922 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact370 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic65 _ _ _ fact369 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact371 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic14 _ _ _ Shared00.fact915 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact372 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic65 _ _ _ fact371 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact373 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic67 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact374 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic14 _ _ _ Shared01.fact1013 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact375 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic65 _ _ _ fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact376 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic14 _ _ _ fact305 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact377 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic65 _ _ _ fact376 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact378 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic14 _ _ _ fact307 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact379 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic65 _ _ _ fact378 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact380 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic17 _ _ _ Shared03.fact1309 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic19 _ _ _ Shared03.fact112 fact380 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact382 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact109 fact381 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact383 : ¬(CompactSpace (sp46)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact384 : ¬(CompactSpace (sp16)) :=
  propLogic65 _ _ _ fact383 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact385 : LocallyCompactSpace (sp66) :=
  propLogic17 _ _ _ Shared03.fact1308 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : LocallyCompactSpace (sp46) :=
  propLogic19 _ _ _ Shared03.fact111 fact385 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact387 : LocallyCompactSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact108 fact386 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact388 : PrespectralSpace (sp66) :=
  propLogic17 _ _ _ Shared03.fact1307 Shared03.fact641 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : PrespectralSpace (sp46) :=
  propLogic19 _ _ _ Shared03.fact968 fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact390 : PrespectralSpace (sp16) :=
  propLogic66 _ _ _ Shared03.fact738 fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact391 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic14 _ _ _ Shared01.fact990 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact392 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic65 _ _ _ fact391 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic65 _ _ _ fact393 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic67 _ _ _ Shared02.fact347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact396 : ¬(Finite (sp16)) :=
  propLogic67 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact397 : Countable (sp46) :=
  propLogic19 _ _ _ Shared03.fact124 Shared01.fact999 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact398 : Countable (sp16) :=
  propLogic66 _ _ _ Shared03.fact123 fact397 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact399 : FirstCountableTopology (sp46) :=
  propLogic19 _ _ _ Shared03.fact974 fact320 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact400 : FirstCountableTopology (sp16) :=
  propLogic66 _ _ _ Shared03.fact753 fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact401 : SecondCountableTopology (sp46) :=
  propLogic19 _ _ _ Shared03.fact989 fact322 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact402 : SecondCountableTopology (sp16) :=
  propLogic66 _ _ _ Shared03.fact752 fact401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact403 : ¬(BaireSpace (sp46)) :=
  propLogic14 _ _ _ Shared00.fact907 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact404 : ¬(BaireSpace (sp16)) :=
  propLogic65 _ _ _ fact403 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact405 : T0Space (sp46) :=
  propLogic19 _ _ _ Shared03.fact174 Shared01.fact1022 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact406 : T0Space (sp16) :=
  propLogic66 _ _ _ Shared03.fact72 fact405 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp46)))
private theorem fact407 : TopologyByExample.TDSpace (sp46) :=
  propLogic19 _ _ _ Shared02.fact290 Shared00.fact917 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact408 : ¬(T1Space (sp46)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact409 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact410 : ¬(T2Space (sp46)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact411 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic14 _ _ _ fact302 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact412 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact413 : ¬(Finite (sp46)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp66)))
private theorem fact414 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic16 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact415 : ¬(T1Space (sp42)) :=
  propLogic16 _ _ _ Shared03.fact766 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact416 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact342 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact417 : ¬(T2Space (sp42)) :=
  propLogic16 _ _ _ Shared02.fact345 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact418 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic14 _ _ _ Shared01.fact1001 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact419 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact922 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact420 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact915 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact421 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic16 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact422 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic14 _ _ _ Shared01.fact1013 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact423 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic14 _ _ _ fact305 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact424 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic14 _ _ _ fact307 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact425 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact109 fact380 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact426 : CompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact735 Shared00.fact909 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact427 : LocallyCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact108 fact385 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact428 : PrespectralSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact738 fact388 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact429 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic14 _ _ _ Shared01.fact990 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic14 _ _ _ fact314 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic16 _ _ _ Shared02.fact347 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact432 : ¬(Finite (sp42)) :=
  propLogic16 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact433 : Countable (sp42) :=
  propLogic19 _ _ _ Shared03.fact123 Shared01.fact999 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact434 : FirstCountableTopology (sp42) :=
  propLogic19 _ _ _ Shared03.fact753 fact320 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact435 : SecondCountableTopology (sp42) :=
  propLogic19 _ _ _ Shared03.fact752 fact322 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact436 : ¬(BaireSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact907 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact437 : T0Space (sp42) :=
  propLogic19 _ _ _ Shared03.fact72 Shared01.fact1022 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp66)))
private theorem fact438 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic65 _ _ _ Shared02.fact1179 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact439 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic14 _ _ _ fact438 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact440 : ¬(T1Space (sp1)) :=
  propLogic16 _ _ _ Shared01.fact974 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact949 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact442 : ¬(T2Space (sp1)) :=
  propLogic16 _ _ _ Shared01.fact976 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact443 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact944 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact444 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact977 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact445 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact970 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact446 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic65 _ _ _ Shared02.fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact447 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic14 _ _ _ fact446 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact448 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic66 _ _ _ fact8 Shared03.fact1157 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact449 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic19 _ _ _ Shared01.fact963 fact448 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact450 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic65 _ _ _ Shared02.fact1159 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact451 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic14 _ _ _ fact450 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact452 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic67 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact453 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic14 _ _ _ fact452 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact454 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic66 _ _ _ fact18 Shared02.fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact455 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic19 _ _ _ Shared01.fact940 fact454 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact456 : ¬(CompactSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact931 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact457 : LocallyCompactSpace (sp27) :=
  propLogic66 _ _ _ fact17 Shared02.fact1173 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact458 : LocallyCompactSpace (sp1) :=
  propLogic19 _ _ _ Shared01.fact950 fact457 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact459 : ¬(PrespectralSpace (sp27)) :=
  propLogic65 _ _ _ Shared02.fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact460 : ¬(PrespectralSpace (sp1)) :=
  propLogic14 _ _ _ fact459 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact461 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic65 _ _ _ Shared03.fact1139 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact462 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic14 _ _ _ fact461 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact463 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact952 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic16 _ _ _ Shared01.fact980 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact465 : ¬(Finite (sp1)) :=
  propLogic16 _ _ _ Shared01.fact945 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact466 : ¬(Countable (sp1)) :=
  propLogic16 _ _ _ Shared01.fact942 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact467 : ¬(FirstCountableTopology (sp27)) :=
  propLogic67 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact468 : ¬(FirstCountableTopology (sp1)) :=
  propLogic14 _ _ _ fact467 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact469 : ¬(SecondCountableTopology (sp1)) :=
  propLogic16 _ _ _ Shared01.fact966 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact470 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
private theorem fact471 : BaireSpace (sp27) :=
  propLogic66 _ _ _ fact470 Shared03.fact1137 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact472 : BaireSpace (sp1) :=
  propLogic19 _ _ _ Shared01.fact928 fact471 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact473 : T0Space (sp27) :=
  propLogic66 _ _ _ fact38 Shared03.fact1167 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact474 : T0Space (sp1) :=
  propLogic19 _ _ _ Shared01.fact972 fact473 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := (sp27)))
private theorem fact475 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic65 _ _ _ fact438 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition476 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h977 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h977
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition477 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h979 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h979
private theorem fact478 : ¬(T1Space (sp63)) :=
  have _h978 : Nonempty TopologyByExample.PosetTwoZeros := condition476
  have _h980 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition477
  propLogic13 _ _ _ Shared02.fact673 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact479 : ¬(T1Space (sp27)) :=
  propLogic65 _ _ _ fact478 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact480 : ¬(T1Space (sp12)) :=
  propLogic65 _ _ _ fact479 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h987 : Nonempty TopologyByExample.PosetTwoZeros := condition476
  have _h988 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition477
  propLogic49 _ _ _ Shared02.fact699 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact482 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic65 _ _ _ fact481 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact483 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic65 _ _ _ fact482 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact484 : ¬(T2Space (sp63)) :=
  have _h995 : Nonempty TopologyByExample.PosetTwoZeros := condition476
  have _h996 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition477
  propLogic13 _ _ _ Shared02.fact708 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact485 : ¬(T2Space (sp27)) :=
  propLogic65 _ _ _ fact484 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact486 : ¬(T2Space (sp12)) :=
  propLogic65 _ _ _ fact485 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact487 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
private theorem fact488 : TopologyByExample.DSpace (sp27) :=
  propLogic66 _ _ _ fact487 Shared03.fact1156 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact489 : TopologyByExample.DSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact239 fact488 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact490 : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
private theorem fact491 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic5 _ _ fact490 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact492 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic66 _ _ _ fact491 Shared02.fact1183 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact493 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact248 fact492 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact494 : TopologyByExample.SoberSpace (sp27) :=
  propLogic66 _ _ _ fact490 Shared02.fact1177 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact495 : TopologyByExample.SoberSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact245 fact494 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact496 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic65 _ _ _ fact446 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact497 : TopologyByExample.ScottTopologySpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact243 fact448 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact498 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic65 _ _ _ fact450 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact499 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic65 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact500 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact236 fact454 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact501 : ¬(CompactSpace (sp12)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact502 : LocallyCompactSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact235 fact457 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact503 : ¬(PrespectralSpace (sp12)) :=
  propLogic65 _ _ _ fact459 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact504 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic65 _ _ _ fact461 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact505 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact506 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1037 : Nonempty TopologyByExample.PosetTwoZeros := condition476
  have _h1038 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition477
  propLogic13 _ _ _ Shared02.fact713 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic65 _ _ _ fact506 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic65 _ _ _ fact507 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact509 : ¬(Finite (sp12)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact510 : ¬(Countable (sp12)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact511 : ¬(FirstCountableTopology (sp12)) :=
  propLogic65 _ _ _ fact467 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact512 : ¬(SecondCountableTopology (sp12)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact513 : BaireSpace (sp12) :=
  propLogic66 _ _ _ Shared03.fact224 fact471 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact514 : T0Space (sp12) :=
  propLogic66 _ _ _ Shared03.fact246 fact473 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp27)))
private theorem fact515 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic14 _ _ _ fact438 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact516 : ¬(T1Space (sp4)) :=
  propLogic16 _ _ _ Shared03.fact345 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact517 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic16 _ _ _ Shared03.fact338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact518 : ¬(T2Space (sp4)) :=
  propLogic16 _ _ _ Shared03.fact346 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact519 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic16 _ _ _ Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact520 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic16 _ _ _ Shared03.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact521 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic16 _ _ _ Shared03.fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact522 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic14 _ _ _ fact446 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact523 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic19 _ _ _ Shared03.fact339 fact448 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact524 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic14 _ _ _ fact450 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact525 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic14 _ _ _ fact452 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact526 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic19 _ _ _ Shared03.fact333 fact454 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact527 : CompactSpace (sp27) :=
  propLogic66 _ _ _ fact130 Shared03.fact1144 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact528 : CompactSpace (sp4) :=
  propLogic19 _ _ _ Shared03.fact330 fact527 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact529 : LocallyCompactSpace (sp4) :=
  propLogic19 _ _ _ Shared03.fact332 fact457 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact530 : ¬(PrespectralSpace (sp4)) :=
  propLogic14 _ _ _ fact459 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact531 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic14 _ _ _ fact461 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact809 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact533 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic14 _ _ _ fact532 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact534 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic16 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact535 : ¬(Finite (sp4)) :=
  propLogic16 _ _ _ Shared03.fact336 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact536 : ¬(Countable (sp63)) :=
  have _h1099 : Nonempty TopologyByExample.PosetTwoZeros := condition476
  have _h1100 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition477
  propLogic20 _ _ _ Shared02.fact864 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact537 : ¬(Countable (sp27)) :=
  propLogic65 _ _ _ fact536 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact538 : ¬(Countable (sp4)) :=
  propLogic14 _ _ _ fact537 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact539 : ¬(FirstCountableTopology (sp4)) :=
  propLogic14 _ _ _ fact467 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact540 : ¬(SecondCountableTopology (sp27)) :=
  propLogic67 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact541 : ¬(SecondCountableTopology (sp4)) :=
  propLogic14 _ _ _ fact540 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact542 : BaireSpace (sp4) :=
  propLogic19 _ _ _ Shared03.fact326 fact471 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact543 : T0Space (sp4) :=
  propLogic19 _ _ _ Shared03.fact341 fact473 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp27)))
private theorem fact544 : ¬(Finite (sp63)) :=
  have _h1116 : Nonempty TopologyByExample.PosetTwoZeros := condition476
  have _h1117 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition477
  propLogic13 _ _ _ Shared00.fact531 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact545 : ¬(Finite (sp27)) :=
  propLogic65 _ _ _ fact544 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := (sp63)))
private theorem fact546 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic14 _ _ _ fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact547 : ¬(T1Space (sp14)) :=
  propLogic16 _ _ _ Shared03.fact345 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact548 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic16 _ _ _ Shared03.fact338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact549 : ¬(T2Space (sp14)) :=
  propLogic16 _ _ _ Shared03.fact346 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact550 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic16 _ _ _ Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact551 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic16 _ _ _ Shared03.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact552 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic16 _ _ _ Shared03.fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact553 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic14 _ _ _ fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact554 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic19 _ _ _ Shared03.fact339 fact79 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact555 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic14 _ _ _ fact82 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact556 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic14 _ _ _ fact84 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic19 _ _ _ Shared03.fact333 fact86 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact558 : ¬(CompactSpace (sp14)) :=
  propLogic14 _ _ _ fact88 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact559 : LocallyCompactSpace (sp14) :=
  propLogic19 _ _ _ Shared03.fact332 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact560 : PrespectralSpace (sp14) :=
  propLogic19 _ _ _ Shared03.fact331 fact92 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact561 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic14 _ _ _ fact94 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact562 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic14 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact563 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic16 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact564 : ¬(Finite (sp14)) :=
  propLogic16 _ _ _ Shared03.fact336 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact565 : ¬(Countable (sp14)) :=
  propLogic14 _ _ _ fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact566 : ¬(FirstCountableTopology (sp14)) :=
  propLogic14 _ _ _ fact102 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact567 : ¬(SecondCountableTopology (sp14)) :=
  propLogic14 _ _ _ fact104 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact568 : BaireSpace (sp47) :=
  propLogic66 _ _ _ fact470 Shared02.fact689 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact569 : BaireSpace (sp14) :=
  propLogic19 _ _ _ Shared03.fact326 fact568 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact570 : T0Space (sp14) :=
  propLogic19 _ _ _ Shared03.fact341 fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp47)))
private theorem fact571 : ¬(T1Space (sp47)) :=
  propLogic65 _ _ _ Shared02.fact707 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact572 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic65 _ _ _ Shared02.fact700 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact573 : ¬(T2Space (sp47)) :=
  propLogic65 _ _ _ Shared02.fact709 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact574 : TopologyByExample.DSpace (sp47) :=
  propLogic66 _ _ _ fact487 Shared03.fact1235 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact575 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic66 _ _ _ fact491 Shared02.fact710 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact576 : TopologyByExample.SoberSpace (sp47) :=
  propLogic66 _ _ _ fact490 Shared02.fact706 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic65 _ _ _ Shared02.fact714 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact578 : ¬(Finite (sp47)) :=
  propLogic65 _ _ _ Shared02.fact698 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact579 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic20 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact580 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic65 _ _ _ fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact581 : ¬(T1Space (sp30)) :=
  propLogic67 _ _ _ Shared02.fact673 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact582 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic67 _ _ _ Shared02.fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact583 : ¬(T2Space (sp30)) :=
  propLogic67 _ _ _ Shared02.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact584 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic13 _ _ _ Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact585 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic65 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic13 _ _ _ Shared03.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact587 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic65 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact588 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic13 _ _ _ Shared03.fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact589 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic65 _ _ _ fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact590 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic20 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact591 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic65 _ _ _ fact590 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact592 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact339 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact593 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic66 _ _ _ Shared02.fact1082 fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact594 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic20 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic65 _ _ _ fact594 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact596 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic65 _ _ _ fact596 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact598 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact333 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1076 fact598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact600 : CompactSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact330 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact601 : CompactSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1069 fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact602 : LocallyCompactSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact332 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact603 : LocallyCompactSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1075 fact602 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact604 : PrespectralSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact331 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact605 : PrespectralSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1072 fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact606 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic67 _ _ _ Shared03.fact1066 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic67 _ _ _ Shared02.fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic67 _ _ _ Shared02.fact713 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact609 : ¬(Finite (sp30)) :=
  propLogic67 _ _ _ Shared00.fact531 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact610 : ¬(Countable (sp56)) :=
  propLogic20 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact611 : ¬(Countable (sp30)) :=
  propLogic65 _ _ _ fact610 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact612 : ¬(FirstCountableTopology (sp56)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact613 : ¬(FirstCountableTopology (sp30)) :=
  propLogic65 _ _ _ fact612 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact614 : ¬(SecondCountableTopology (sp56)) :=
  propLogic20 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact615 : ¬(SecondCountableTopology (sp30)) :=
  propLogic65 _ _ _ fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact616 : BaireSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact326 fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact617 : BaireSpace (sp30) :=
  propLogic66 _ _ _ Shared03.fact1130 fact616 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact618 : T0Space (sp56) :=
  propLogic68 _ _ _ Shared03.fact341 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact619 : T0Space (sp30) :=
  propLogic66 _ _ _ Shared03.fact1100 fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact620 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic20 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact621 : ¬(T1Space (sp60)) :=
  propLogic13 _ _ _ Shared02.fact673 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact623 : ¬(T2Space (sp60)) :=
  propLogic13 _ _ _ Shared02.fact708 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact624 : TopologyByExample.DSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1089 fact487 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact625 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1224 fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact626 : TopologyByExample.SoberSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1223 fact490 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact627 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic20 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact628 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic20 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact629 : CompactSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1069 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact630 : PrespectralSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1072 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact631 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact632 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact713 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact633 : ¬(Finite (sp60)) :=
  propLogic13 _ _ _ Shared00.fact531 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact634 : ¬(Countable (sp60)) :=
  propLogic20 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact635 : BaireSpace (sp60) :=
  propLogic68 _ _ _ Shared03.fact1130 fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact636 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact902 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp56)))
private theorem fact637 : ¬(T1Space (sp8)) :=
  propLogic16 _ _ _ Shared02.fact904 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp56)))
private theorem fact638 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact895 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp56)))
private theorem fact639 : ¬(T2Space (sp8)) :=
  propLogic16 _ _ _ Shared02.fact906 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp56)))
private theorem fact640 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic14 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp56)))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp56)))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ _ fact588 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp56)))
private theorem fact643 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic16 _ _ _ Shared02.fact866 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp56)))
private theorem fact644 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact900 fact592 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp56)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact869 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp56)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ _ fact596 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp56)))
private theorem fact647 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact886 fact598 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp56)))
private theorem fact648 : ¬(CompactSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact883 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp56)))
private theorem fact649 : LocallyCompactSpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact896 fact602 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp56)))
private theorem fact650 : ¬(PrespectralSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact884 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp56)))
private theorem fact651 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact329 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact652 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact882 fact651 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp56)))
private theorem fact653 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact897 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp56)))
private theorem fact654 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic16 _ _ _ Shared02.fact908 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp56)))
private theorem fact655 : ¬(Finite (sp8)) :=
  propLogic16 _ _ _ Shared02.fact888 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp56)))
private theorem fact656 : ¬(Countable (sp8)) :=
  propLogic16 _ _ _ Shared02.fact887 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp56)))
private theorem fact657 : ¬(FirstCountableTopology (sp8)) :=
  propLogic14 _ _ _ fact612 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp56)))
private theorem fact658 : ¬(SecondCountableTopology (sp8)) :=
  propLogic16 _ _ _ Shared02.fact901 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp56)))
private theorem fact659 : BaireSpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact878 fact616 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp56)))
private theorem fact660 : T0Space (sp8) :=
  propLogic19 _ _ _ Shared02.fact903 fact618 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp56)))
private theorem fact661 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic14 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact662 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic65 _ _ _ fact661 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact663 : ¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic10 _ _ fact67 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact664 : ¬(T1Space (sp54)) :=
  propLogic14 _ _ _ fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact665 : ¬(T1Space (sp35)) :=
  propLogic65 _ _ _ fact664 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact666 : ¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic10 _ _ fact141 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact667 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic28 _ _ _ fact15 fact666 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic14 _ _ _ fact667 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact669 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic65 _ _ _ fact668 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact670 : ¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic10 _ _ fact663 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact671 : ¬(T2Space (sp54)) :=
  propLogic14 _ _ _ fact670 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact672 : ¬(T2Space (sp35)) :=
  propLogic65 _ _ _ fact671 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact673 : TopologyByExample.DSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1133 fact487 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact674 : TopologyByExample.DSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact239 fact673 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact675 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1135 fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact676 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact248 fact675 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact677 : TopologyByExample.SoberSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1134 fact490 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact678 : TopologyByExample.SoberSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact245 fact677 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic14 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic65 _ _ _ fact679 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact681 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1278 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact682 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact243 fact681 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic14 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic65 _ _ _ fact683 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact685 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic14 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact686 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic65 _ _ _ fact685 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact687 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic19 _ _ _ Shared02.fact885 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact688 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact236 fact687 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact689 : ¬(CompactSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact690 : LocallyCompactSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1132 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact691 : LocallyCompactSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact235 fact690 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact692 : ¬(PrespectralSpace (sp54)) :=
  propLogic16 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact693 : ¬(PrespectralSpace (sp35)) :=
  propLogic65 _ _ _ fact692 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact694 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1269 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact229 fact694 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact696 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact697 : ¬(TotallySeparatedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic10 _ _ fact670 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact698 : ¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic34 _ _ _ fact38 fact697 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic14 _ _ _ fact698 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic65 _ _ _ fact699 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact701 : ¬(Finite (sp35)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact702 : ¬(Countable (sp35)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact703 : ¬(FirstCountableTopology (sp54)) :=
  propLogic14 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact704 : ¬(FirstCountableTopology (sp35)) :=
  propLogic65 _ _ _ fact703 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact705 : ¬(SecondCountableTopology (sp35)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact706 : BaireSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1266 fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact707 : BaireSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact224 fact706 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact708 : T0Space (sp54) :=
  propLogic19 _ _ _ Shared03.fact1166 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact709 : T0Space (sp35) :=
  propLogic66 _ _ _ Shared03.fact246 fact708 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact710 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic65 _ _ _ fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact711 : ¬(T1Space (sp56)) :=
  propLogic13 _ _ _ Shared03.fact345 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact712 : ¬(T1Space (sp25)) :=
  propLogic65 _ _ _ fact711 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact713 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic13 _ _ _ Shared03.fact338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact714 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic65 _ _ _ fact713 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact715 : ¬(T2Space (sp56)) :=
  propLogic13 _ _ _ Shared03.fact346 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact716 : ¬(T2Space (sp25)) :=
  propLogic65 _ _ _ fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact717 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic65 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact718 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic65 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact719 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic65 _ _ _ fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact720 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic65 _ _ _ fact590 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact721 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1278 fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact722 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic65 _ _ _ fact594 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact723 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic65 _ _ _ fact596 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact724 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic66 _ _ _ Shared02.fact885 fact598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact725 : CompactSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1143 fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact726 : LocallyCompactSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1132 fact602 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact727 : ¬(PrespectralSpace (sp25)) :=
  propLogic67 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact728 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1269 fact651 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact729 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic67 _ _ _ Shared01.fact1171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact730 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic13 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic65 _ _ _ fact730 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact732 : ¬(Finite (sp56)) :=
  propLogic13 _ _ _ Shared03.fact336 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact733 : ¬(Finite (sp25)) :=
  propLogic65 _ _ _ fact732 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact734 : ¬(Countable (sp25)) :=
  propLogic65 _ _ _ fact610 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact735 : ¬(FirstCountableTopology (sp25)) :=
  propLogic65 _ _ _ fact612 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact736 : ¬(SecondCountableTopology (sp25)) :=
  propLogic65 _ _ _ fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact737 : BaireSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1266 fact616 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact738 : T0Space (sp25) :=
  propLogic66 _ _ _ Shared03.fact1166 fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp56)))
private theorem fact739 : CompactSpace (sp54) :=
  propLogic19 _ _ _ Shared03.fact1143 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic16 _ _ _ Shared01.fact1171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact741 : ¬(Finite (sp54)) :=
  propLogic14 _ _ _ fact666 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact742 : ¬(Countable (sp54)) :=
  propLogic14 _ _ _ fact141 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact743 : ¬(SecondCountableTopology (sp54)) :=
  propLogic14 _ _ _ fact34 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact744 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic65 _ _ _ fact579 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact745 : ¬(T1Space (sp39)) :=
  propLogic65 _ _ _ fact711 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact746 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic65 _ _ _ fact713 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact747 : ¬(T2Space (sp39)) :=
  propLogic65 _ _ _ fact715 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact748 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic65 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact749 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic65 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact750 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic65 _ _ _ fact588 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact751 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic65 _ _ _ fact590 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact752 : TopologyByExample.ScottTopologySpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact243 fact592 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact753 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic65 _ _ _ fact594 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact754 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic65 _ _ _ fact596 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact755 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact236 fact598 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact756 : ¬(CompactSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact757 : LocallyCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact235 fact602 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact758 : PrespectralSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact232 fact604 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact759 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact229 fact651 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact760 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact761 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic65 _ _ _ fact730 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact762 : ¬(Finite (sp39)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact763 : ¬(Countable (sp39)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact764 : ¬(FirstCountableTopology (sp39)) :=
  propLogic65 _ _ _ fact612 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact765 : ¬(SecondCountableTopology (sp39)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact766 : BaireSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact224 fact616 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact767 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared03.fact246 fact618 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact768 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic14 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact769 : ¬(T1Space (sp67)) :=
  propLogic14 _ _ _ fact663 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact770 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic14 _ _ _ fact667 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact771 : ¬(T2Space (sp67)) :=
  propLogic14 _ _ _ fact670 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact772 : TopologyByExample.DSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact239 fact487 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact773 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact248 fact491 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact774 : TopologyByExample.SoberSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact245 fact490 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact775 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact776 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact243 fact8 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact777 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact778 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact779 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact236 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact780 : ¬(CompactSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact781 : LocallyCompactSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact235 fact17 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact782 : PrespectralSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact232 fact16 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact783 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact229 fact167 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact784 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic16 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact785 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic14 _ _ _ fact698 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact786 : ¬(Finite (sp67)) :=
  propLogic16 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact787 : ¬(Countable (sp67)) :=
  propLogic16 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact788 : ¬(FirstCountableTopology (sp67)) :=
  propLogic14 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact789 : ¬(SecondCountableTopology (sp67)) :=
  propLogic16 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact790 : BaireSpace (sp67) :=
  propLogic19 _ _ _ Shared03.fact224 fact470 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact791 : T0Space (sp67) :=
  propLogic19 _ _ _ Shared03.fact246 fact38 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact792 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic65 _ _ _ fact579 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact793 : ¬(T1Space (sp11)) :=
  propLogic67 _ _ _ Shared02.fact239 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact794 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic67 _ _ _ Shared02.fact219 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact795 : ¬(T2Space (sp11)) :=
  propLogic67 _ _ _ Shared02.fact241 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact796 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic65 _ _ _ fact584 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact797 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic65 _ _ _ fact586 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact798 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic65 _ _ _ fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact799 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic65 _ _ _ fact590 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact800 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact224 fact592 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact801 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic65 _ _ _ fact594 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact802 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic65 _ _ _ fact596 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact803 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact204 fact598 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact804 : CompactSpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact195 fact600 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact805 : LocallyCompactSpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact220 fact602 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact806 : PrespectralSpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact199 fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact807 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact192 fact651 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic67 _ _ _ Shared02.fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic67 _ _ _ Shared02.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact810 : ¬(Finite (sp11)) :=
  propLogic67 _ _ _ Shared02.fact209 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact811 : ¬(Countable (sp11)) :=
  propLogic67 _ _ _ Shared02.fact206 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact812 : ¬(FirstCountableTopology (sp11)) :=
  propLogic65 _ _ _ fact612 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact813 : ¬(SecondCountableTopology (sp11)) :=
  propLogic67 _ _ _ Shared02.fact226 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact814 : BaireSpace (sp11) :=
  propLogic66 _ _ _ Shared02.fact188 fact616 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact815 : T0Space (sp11) :=
  propLogic66 _ _ _ Shared02.fact238 fact618 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp56)))
private theorem fact816 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic20 _ _ _ fact67 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact817 : ¬(T1Space (sp44)) :=
  propLogic13 _ _ _ Shared02.fact239 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact818 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic13 _ _ _ Shared02.fact219 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact819 : ¬(T2Space (sp44)) :=
  propLogic13 _ _ _ Shared02.fact241 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact820 : TopologyByExample.DSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact207 fact487 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact821 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact245 fact491 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact822 : TopologyByExample.SoberSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact231 fact490 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact823 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic20 _ _ _ fact76 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact824 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact224 fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact825 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic20 _ _ _ fact81 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact826 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic20 _ _ _ fact12 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact827 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact204 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact828 : CompactSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact195 fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact829 : LocallyCompactSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact220 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact830 : PrespectralSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact199 fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact831 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact192 fact167 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact832 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic13 _ _ _ Shared02.fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact833 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic13 _ _ _ Shared02.fact252 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact834 : ¬(Finite (sp44)) :=
  propLogic13 _ _ _ Shared02.fact209 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact835 : ¬(Countable (sp44)) :=
  propLogic13 _ _ _ Shared02.fact206 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact836 : ¬(FirstCountableTopology (sp44)) :=
  propLogic20 _ _ _ fact31 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact837 : ¬(SecondCountableTopology (sp44)) :=
  propLogic13 _ _ _ Shared02.fact226 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact838 : BaireSpace (sp44) :=
  propLogic68 _ _ _ Shared02.fact188 fact470 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact839 : T0Space (sp44) :=
  propLogic68 _ _ _ Shared02.fact238 fact38 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact840 : TopologicalSpace.NoetherianSpace (sp56) :=
  propLogic68 _ _ _ Shared03.fact328 fact15 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
private theorem fact841 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1037 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact842 : ¬(T1Space (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1041 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact843 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1019 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact844 : ¬(T2Space (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1043 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact845 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ _ Shared00.fact987 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact846 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact990 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact847 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact996 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact848 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact333 Shared02.fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact849 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic19 _ _ _ Shared00.fact1009 fact848 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact850 : ¬(CompactSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact999 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact851 : LocallyCompactSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact332 Shared02.fact1173 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact852 : LocallyCompactSpace (sp2) :=
  propLogic19 _ _ _ Shared00.fact1020 fact851 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact853 : ¬(PrespectralSpace (sp32)) :=
  propLogic14 _ _ _ Shared02.fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact854 : ¬(PrespectralSpace (sp2)) :=
  propLogic14 _ _ _ fact853 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact855 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1022 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact856 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1046 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact857 : ¬(Finite (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1012 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact858 : ¬(Countable (sp2)) :=
  propLogic16 _ _ _ Shared00.fact1011 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact859 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic65 _ _ _ Shared02.fact1180 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact860 : ¬(T1Space (sp29)) :=
  propLogic65 _ _ _ fact478 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact861 : ¬(T1Space (sp13)) :=
  propLogic65 _ _ _ fact860 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic65 _ _ _ fact481 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic65 _ _ _ fact862 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact864 : ¬(T2Space (sp29)) :=
  propLogic65 _ _ _ fact484 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact865 : ¬(T2Space (sp13)) :=
  propLogic65 _ _ _ fact864 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact866 : TopologyByExample.DSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact239 Shared02.fact1171 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact867 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact248 Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact868 : TopologyByExample.SoberSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact245 Shared02.fact1178 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact869 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic65 _ _ _ Shared02.fact1158 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact870 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact243 Shared02.fact1175 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact871 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic65 _ _ _ Shared02.fact1160 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact872 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic65 _ _ _ Shared02.fact1162 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact873 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact236 Shared02.fact1169 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact874 : ¬(CompactSpace (sp13)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact875 : LocallyCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact235 Shared02.fact1174 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact876 : ¬(PrespectralSpace (sp13)) :=
  propLogic65 _ _ _ Shared02.fact1167 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact877 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic65 _ _ _ Shared02.fact1163 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact878 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact879 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic65 _ _ _ fact506 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact880 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic65 _ _ _ fact879 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact881 : ¬(Finite (sp13)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact882 : ¬(Countable (sp13)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact883 : FirstCountableTopology (sp13) :=
  propLogic66 _ _ _ Shared03.fact240 Shared02.fact1172 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact884 : ¬(SecondCountableTopology (sp13)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact885 : BaireSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact224 Shared02.fact1161 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact886 : T0Space (sp13) :=
  propLogic66 _ _ _ Shared03.fact246 Shared02.fact1181 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp29)))
private theorem fact887 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ _ Shared02.fact1179 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact888 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic65 _ _ _ fact887 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact889 : ¬(T1Space (sp32)) :=
  propLogic16 _ _ _ Shared03.fact345 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact890 : ¬(T1Space (sp17)) :=
  propLogic65 _ _ _ fact889 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact891 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic16 _ _ _ Shared03.fact338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact892 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic65 _ _ _ fact891 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact893 : ¬(T2Space (sp32)) :=
  propLogic16 _ _ _ Shared03.fact346 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact894 : ¬(T2Space (sp17)) :=
  propLogic65 _ _ _ fact893 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact895 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic65 _ _ _ Shared03.fact1251 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact896 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic65 _ _ _ Shared03.fact1264 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact897 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic65 _ _ _ Shared03.fact1260 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact898 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic14 _ _ _ Shared02.fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact899 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic65 _ _ _ fact898 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact900 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic66 _ _ _ Shared03.fact243 Shared03.fact1255 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact901 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic14 _ _ _ Shared02.fact1159 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic65 _ _ _ fact901 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact903 : TopologyByExample.CSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact327 Shared03.fact1155 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact904 : TopologyByExample.CSpace (sp17) :=
  propLogic66 _ _ _ Shared03.fact225 fact903 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact905 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic66 _ _ _ Shared03.fact236 fact848 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact906 : ¬(CompactSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact907 : LocallyCompactSpace (sp17) :=
  propLogic66 _ _ _ Shared03.fact235 fact851 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact908 : ¬(PrespectralSpace (sp17)) :=
  propLogic65 _ _ _ fact853 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact909 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic65 _ _ _ Shared03.fact1249 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic16 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic65 _ _ _ fact911 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact913 : ¬(Finite (sp17)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact914 : ¬(Countable (sp17)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact915 : FirstCountableTopology (sp17) :=
  propLogic66 _ _ _ Shared03.fact240 Shared03.fact1253 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact916 : ¬(SecondCountableTopology (sp17)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact917 : BaireSpace (sp17) :=
  propLogic66 _ _ _ Shared03.fact224 Shared03.fact1247 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact918 : T0Space (sp17) :=
  propLogic66 _ _ _ Shared03.fact246 Shared03.fact1262 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp32)))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic65 _ _ _ Shared02.fact1179 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact920 : ¬(T1Space (sp50)) :=
  propLogic65 _ _ _ fact478 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic65 _ _ _ fact481 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact922 : ¬(T2Space (sp50)) :=
  propLogic65 _ _ _ fact484 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact923 : TopologyByExample.DSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact239 Shared03.fact1156 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact924 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact248 Shared02.fact1183 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact925 : TopologyByExample.SoberSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact245 Shared02.fact1177 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic65 _ _ _ Shared02.fact1157 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact927 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact243 Shared03.fact1157 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic65 _ _ _ Shared02.fact1159 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact929 : TopologyByExample.CSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact225 Shared03.fact1155 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact930 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact236 Shared02.fact1168 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact931 : ¬(CompactSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact932 : LocallyCompactSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact235 Shared02.fact1173 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact933 : ¬(PrespectralSpace (sp50)) :=
  propLogic65 _ _ _ Shared02.fact1166 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  propLogic65 _ _ _ Shared03.fact1139 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic65 _ _ _ fact506 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact937 : ¬(Finite (sp50)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact938 : ¬(Countable (sp50)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact939 : FirstCountableTopology (sp50) :=
  propLogic66 _ _ _ Shared03.fact240 Shared03.fact1152 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact940 : ¬(SecondCountableTopology (sp50)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact941 : BaireSpace (sp50) :=
  propLogic66 _ _ _ Shared03.fact224 Shared03.fact1137 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact942 : T0Space (sp50) :=
  propLogic66 _ _ _ Shared03.fact246 Shared03.fact1167 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact943 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic67 _ _ _ Shared02.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact944 : ¬(T1Space (sp22)) :=
  propLogic65 _ _ _ Shared01.fact660 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact646 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact946 : ¬(T2Space (sp22)) :=
  propLogic65 _ _ _ Shared01.fact662 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact947 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact636 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact948 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact663 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact949 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact654 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact950 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic67 _ _ _ Shared02.fact865 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact650 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic67 _ _ _ Shared02.fact868 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact953 : TopologyByExample.CSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact1131 Shared01.fact620 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact954 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic66 _ _ _ Shared02.fact885 Shared01.fact631 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact955 : CompactSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact1143 Shared01.fact624 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact956 : LocallyCompactSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact1132 Shared01.fact647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact957 : ¬(PrespectralSpace (sp22)) :=
  propLogic67 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact958 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact621 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact959 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact649 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic65 _ _ _ Shared01.fact670 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact961 : ¬(Finite (sp22)) :=
  propLogic65 _ _ _ Shared01.fact639 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact962 : ¬(Countable (sp22)) :=
  propLogic65 _ _ _ Shared01.fact634 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact963 : FirstCountableTopology (sp22) :=
  propLogic66 _ _ _ Shared03.fact1151 Shared01.fact642 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact964 : ¬(SecondCountableTopology (sp22)) :=
  propLogic65 _ _ _ Shared01.fact652 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact965 : BaireSpace (sp22) :=
  propLogic66 _ _ _ Shared03.fact1266 Shared01.fact618 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact966 : T0Space (sp22) :=
  propLogic66 _ _ _ Shared03.fact1166 Shared01.fact658 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact967 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact902 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact968 : ¬(T1Space (sp9)) :=
  propLogic16 _ _ _ Shared02.fact904 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact895 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact970 : ¬(T2Space (sp9)) :=
  propLogic16 _ _ _ Shared02.fact906 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact971 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ _ Shared02.fact866 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact869 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ _ Shared01.fact1113 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact974 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic19 _ _ _ Shared02.fact886 Shared01.fact1124 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact975 : ¬(CompactSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact883 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact976 : LocallyCompactSpace (sp9) :=
  propLogic19 _ _ _ Shared02.fact896 Shared01.fact1129 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact977 : ¬(PrespectralSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact884 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact897 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact979 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic16 _ _ _ Shared02.fact908 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact980 : ¬(Finite (sp9)) :=
  propLogic16 _ _ _ Shared02.fact888 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact981 : ¬(Countable (sp9)) :=
  propLogic16 _ _ _ Shared02.fact887 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact982 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic65 _ _ _ Shared00.fact1311 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact983 : ¬(T1Space (sp55)) :=
  propLogic14 _ _ _ Shared03.fact1292 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact984 : ¬(T1Space (sp37)) :=
  propLogic65 _ _ _ fact983 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic14 _ _ _ Shared03.fact1291 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact986 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic65 _ _ _ fact985 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact987 : ¬(T2Space (sp55)) :=
  propLogic14 _ _ _ Shared03.fact1293 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact988 : ¬(T2Space (sp37)) :=
  propLogic65 _ _ _ fact987 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact989 : TopologyByExample.DSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact239 Shared00.fact1305 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact990 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact248 Shared00.fact1314 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact991 : TopologyByExample.SoberSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact245 Shared00.fact1310 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic65 _ _ _ Shared00.fact1294 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact993 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact243 Shared00.fact1308 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic65 _ _ _ Shared00.fact1295 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic65 _ _ _ Shared00.fact1297 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact996 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact236 Shared00.fact1303 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact997 : ¬(CompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact998 : LocallyCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact235 Shared00.fact1307 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact999 : ¬(PrespectralSpace (sp37)) :=
  propLogic65 _ _ _ Shared00.fact1301 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1000 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact229 Shared00.fact1298 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic14 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1003 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic65 _ _ _ fact1002 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1004 : ¬(Finite (sp37)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1005 : ¬(Countable (sp37)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1006 : FirstCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared03.fact240 Shared00.fact1306 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1007 : ¬(SecondCountableTopology (sp37)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1008 : BaireSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact224 Shared00.fact1296 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1009 : T0Space (sp37) :=
  propLogic66 _ _ _ Shared03.fact246 Shared00.fact1312 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1010 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic16 _ _ _ Shared02.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1011 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic65 _ _ _ fact1010 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1012 : ¬(T1Space (sp57)) :=
  propLogic14 _ _ _ Shared03.fact345 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1013 : ¬(T1Space (sp43)) :=
  propLogic65 _ _ _ fact1012 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1014 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1015 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic65 _ _ _ fact1014 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1016 : ¬(T2Space (sp57)) :=
  propLogic14 _ _ _ Shared03.fact346 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1017 : ¬(T2Space (sp43)) :=
  propLogic65 _ _ _ fact1016 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1018 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1019 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic65 _ _ _ fact1018 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic65 _ _ _ fact1020 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1023 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic65 _ _ _ fact1022 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic16 _ _ _ Shared02.fact865 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1025 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic65 _ _ _ fact1024 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1026 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact1278 Shared03.fact339 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1027 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact243 fact1026 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1028 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic16 _ _ _ Shared02.fact868 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1029 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic65 _ _ _ fact1028 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1030 : TopologyByExample.CSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact1131 Shared03.fact327 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1031 : TopologyByExample.CSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact225 fact1030 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic19 _ _ _ Shared02.fact885 Shared03.fact333 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1033 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact236 fact1032 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1034 : ¬(CompactSpace (sp43)) :=
  propLogic67 _ _ _ Shared03.fact231 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1035 : LocallyCompactSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact1132 Shared03.fact332 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1036 : LocallyCompactSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact235 fact1035 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1037 : ¬(PrespectralSpace (sp57)) :=
  propLogic16 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1038 : ¬(PrespectralSpace (sp43)) :=
  propLogic65 _ _ _ fact1037 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1039 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact1269 Shared03.fact329 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1040 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact229 fact1039 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1041 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic67 _ _ _ Shared03.fact241 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1042 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact348 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic65 _ _ _ fact1042 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1044 : ¬(Finite (sp43)) :=
  propLogic67 _ _ _ Shared03.fact230 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1045 : ¬(Countable (sp43)) :=
  propLogic67 _ _ _ Shared03.fact237 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1046 : FirstCountableTopology (sp57) :=
  propLogic19 _ _ _ Shared03.fact1151 Shared03.fact337 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1047 : FirstCountableTopology (sp43) :=
  propLogic66 _ _ _ Shared03.fact240 fact1046 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1048 : ¬(SecondCountableTopology (sp43)) :=
  propLogic67 _ _ _ Shared03.fact244 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1049 : BaireSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact1266 Shared03.fact326 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1050 : BaireSpace (sp43) :=
  propLogic66 _ _ _ Shared03.fact224 fact1049 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1051 : T0Space (sp57) :=
  propLogic19 _ _ _ Shared03.fact1166 Shared03.fact341 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1052 : T0Space (sp43) :=
  propLogic66 _ _ _ Shared03.fact246 fact1051 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp57)))
private theorem fact1053 : TopologyByExample.DSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact239 Shared03.fact1133 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1054 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact248 Shared03.fact1135 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1055 : TopologyByExample.SoberSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact245 Shared03.fact1134 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1056 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic16 _ _ _ Shared02.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1057 : ¬(T1Space (sp52)) :=
  propLogic14 _ _ _ Shared03.fact671 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1058 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact659 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1059 : ¬(T2Space (sp52)) :=
  propLogic14 _ _ _ Shared03.fact673 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1060 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact649 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1061 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1062 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact665 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1063 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic16 _ _ _ Shared02.fact865 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1064 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact651 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1065 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic16 _ _ _ Shared02.fact868 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1066 : TopologyByExample.CSpace (sp52) :=
  propLogic19 _ _ _ Shared03.fact1131 Shared03.fact631 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1067 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic19 _ _ _ Shared02.fact885 Shared03.fact644 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1068 : CompactSpace (sp52) :=
  propLogic19 _ _ _ Shared03.fact1143 Shared03.fact637 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1069 : LocallyCompactSpace (sp52) :=
  propLogic19 _ _ _ Shared03.fact1132 Shared03.fact643 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1070 : ¬(PrespectralSpace (sp52)) :=
  propLogic16 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1071 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic19 _ _ _ Shared03.fact1269 Shared00.fact161 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1072 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic16 _ _ _ Shared01.fact1171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1073 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic14 _ _ _ Shared03.fact681 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1074 : ¬(Finite (sp52)) :=
  propLogic14 _ _ _ Shared03.fact652 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1075 : ¬(Countable (sp52)) :=
  propLogic14 _ _ _ Shared03.fact647 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1076 : FirstCountableTopology (sp52) :=
  propLogic19 _ _ _ Shared03.fact1151 Shared03.fact654 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1077 : ¬(SecondCountableTopology (sp52)) :=
  propLogic14 _ _ _ Shared03.fact663 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1078 : BaireSpace (sp52) :=
  propLogic19 _ _ _ Shared03.fact1266 Shared03.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1079 : T0Space (sp52) :=
  propLogic19 _ _ _ Shared03.fact1166 Shared03.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1080 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1021 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1081 : ¬(T1Space (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1023 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1082 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1016 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1083 : ¬(T2Space (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1024 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1084 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1005 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1006 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1010 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1087 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic68 _ _ _ Shared03.fact1013 fact848 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1088 : ¬(CompactSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1011 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1089 : LocallyCompactSpace (sp0) :=
  propLogic68 _ _ _ Shared03.fact1017 fact851 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1090 : ¬(PrespectralSpace (sp0)) :=
  propLogic20 _ _ _ fact853 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1091 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1018 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1092 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1025 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1093 : ¬(Finite (sp0)) :=
  propLogic13 _ _ _ Shared03.fact1014 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1094 : ¬(Countable (sp32)) :=
  propLogic14 _ _ _ fact536 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1095 : ¬(Countable (sp0)) :=
  propLogic20 _ _ _ fact1094 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp32)))
private theorem fact1096 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1180 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1097 : ¬(T1Space (sp7)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1099 : ¬(T2Space (sp7)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1100 : TopologyByExample.DSpace (sp7) :=
  propLogic19 _ _ _ Shared03.fact985 Shared02.fact1171 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1101 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic19 _ _ _ Shared02.fact294 Shared02.fact1184 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1102 : TopologyByExample.SoberSpace (sp7) :=
  propLogic19 _ _ _ Shared02.fact287 Shared02.fact1178 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1158 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1104 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic19 _ _ _ Shared03.fact986 Shared02.fact1175 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1160 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1162 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1107 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic19 _ _ _ Shared03.fact112 Shared02.fact1169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1108 : ¬(CompactSpace (sp7)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1109 : LocallyCompactSpace (sp7) :=
  propLogic19 _ _ _ Shared03.fact111 Shared02.fact1174 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1110 : ¬(PrespectralSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1167 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic14 _ _ _ Shared02.fact1163 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1114 : ¬(Finite (sp7)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1115 : ¬(Countable (sp29)) :=
  propLogic65 _ _ _ fact536 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1116 : ¬(Countable (sp7)) :=
  propLogic14 _ _ _ fact1115 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1117 : FirstCountableTopology (sp7) :=
  propLogic19 _ _ _ Shared03.fact974 Shared02.fact1172 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1118 : SecondCountableTopology (sp29) :=
  propLogic66 _ _ _ Shared03.fact512 Shared03.fact1257 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1119 : SecondCountableTopology (sp7) :=
  propLogic19 _ _ _ Shared03.fact989 fact1118 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1120 : BaireSpace (sp7) :=
  propLogic19 _ _ _ Shared03.fact1007 Shared02.fact1161 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1121 : T0Space (sp7) :=
  propLogic19 _ _ _ Shared03.fact174 Shared02.fact1181 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp29)))
private theorem fact1122 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic14 _ _ _ fact887 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1123 : ¬(T1Space (sp10)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1125 : ¬(T2Space (sp10)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1126 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1251 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1127 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1264 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1128 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1260 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ _ fact898 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1130 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic19 _ _ _ Shared03.fact986 Shared03.fact1255 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1131 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic14 _ _ _ fact901 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1132 : TopologyByExample.CSpace (sp10) :=
  propLogic19 _ _ _ Shared03.fact984 fact903 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1133 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic19 _ _ _ Shared03.fact112 fact848 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1134 : ¬(CompactSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1135 : LocallyCompactSpace (sp10) :=
  propLogic19 _ _ _ Shared03.fact111 fact851 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1136 : ¬(PrespectralSpace (sp10)) :=
  propLogic14 _ _ _ fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic14 _ _ _ Shared03.fact1249 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1140 : ¬(Finite (sp10)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1141 : ¬(Countable (sp10)) :=
  propLogic14 _ _ _ fact1094 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1142 : FirstCountableTopology (sp10) :=
  propLogic19 _ _ _ Shared03.fact974 Shared03.fact1253 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1143 : SecondCountableTopology (sp10) :=
  propLogic19 _ _ _ Shared03.fact989 Shared03.fact1258 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1144 : BaireSpace (sp10) :=
  propLogic19 _ _ _ Shared03.fact1007 Shared03.fact1247 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1145 : T0Space (sp10) :=
  propLogic19 _ _ _ Shared03.fact174 Shared03.fact1262 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp32)))
private theorem fact1146 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic14 _ _ _ Shared02.fact1179 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1147 : ¬(T1Space (sp36)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1149 : ¬(T2Space (sp36)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1150 : TopologyByExample.DSpace (sp36) :=
  propLogic19 _ _ _ Shared03.fact985 Shared03.fact1156 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1151 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic19 _ _ _ Shared02.fact294 Shared02.fact1183 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1152 : TopologyByExample.SoberSpace (sp36) :=
  propLogic19 _ _ _ Shared02.fact287 Shared02.fact1177 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ _ Shared02.fact1157 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1154 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic19 _ _ _ Shared03.fact986 Shared03.fact1157 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ _ Shared02.fact1159 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1156 : TopologyByExample.CSpace (sp36) :=
  propLogic19 _ _ _ Shared03.fact984 Shared03.fact1155 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1157 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic19 _ _ _ Shared03.fact112 Shared02.fact1168 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1158 : ¬(CompactSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1159 : LocallyCompactSpace (sp36) :=
  propLogic19 _ _ _ Shared03.fact111 Shared02.fact1173 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1160 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ _ Shared02.fact1166 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact1139 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1164 : ¬(Finite (sp36)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1165 : ¬(Countable (sp36)) :=
  propLogic14 _ _ _ fact536 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1166 : FirstCountableTopology (sp36) :=
  propLogic19 _ _ _ Shared03.fact974 Shared03.fact1152 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1167 : SecondCountableTopology (sp36) :=
  propLogic19 _ _ _ Shared03.fact989 Shared03.fact1257 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1168 : BaireSpace (sp36) :=
  propLogic19 _ _ _ Shared03.fact1007 Shared03.fact1137 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1169 : T0Space (sp36) :=
  propLogic19 _ _ _ Shared03.fact174 Shared03.fact1167 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp63)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic65 _ _ _ fact887 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1171 : ¬(T1Space (sp6)) :=
  propLogic65 _ _ _ fact889 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic65 _ _ _ fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1173 : ¬(T2Space (sp6)) :=
  propLogic65 _ _ _ fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic65 _ _ _ fact898 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1175 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic65 _ _ _ fact901 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1176 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic67 _ _ _ Shared03.fact687 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1177 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic66 _ _ _ Shared03.fact702 fact848 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1178 : LocallyCompactSpace (sp6) :=
  propLogic66 _ _ _ Shared03.fact692 fact851 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1179 : ¬(PrespectralSpace (sp6)) :=
  propLogic65 _ _ _ fact853 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic14 _ _ _ Shared01.fact809 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic65 _ _ _ fact1180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic65 _ _ _ fact911 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1183 : ¬(Finite (sp32)) :=
  propLogic16 _ _ _ Shared03.fact336 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1184 : ¬(Finite (sp6)) :=
  propLogic65 _ _ _ fact1183 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1185 : ¬(Countable (sp6)) :=
  propLogic65 _ _ _ fact1094 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp32)))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic65 _ _ _ Shared01.fact809 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1187 : ¬(Finite (sp29)) :=
  propLogic65 _ _ _ fact544 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp63)))
private theorem fact1188 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic20 _ _ _ Shared02.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1189 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic13 _ _ _ fact1188 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1190 : ¬(T1Space (sp62)) :=
  propLogic13 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1191 : ¬(T1Space (sp5)) :=
  propLogic13 _ _ _ fact1190 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1192 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1193 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic13 _ _ _ fact1192 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1194 : ¬(T2Space (sp62)) :=
  propLogic13 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1195 : ¬(T2Space (sp5)) :=
  propLogic13 _ _ _ fact1194 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1196 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic20 _ _ _ Shared02.fact865 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1197 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic13 _ _ _ fact1196 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1198 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic20 _ _ _ Shared02.fact868 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1199 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic13 _ _ _ fact1198 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1200 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic20 _ _ _ Shared01.fact1113 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1201 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic68 _ _ _ Shared03.fact112 Shared02.fact885 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1202 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic68 _ _ _ fact1201 Shared01.fact1124 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1203 : ¬(CompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1204 : ¬(CompactSpace (sp5)) :=
  propLogic13 _ _ _ fact1203 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1205 : LocallyCompactSpace (sp62) :=
  propLogic68 _ _ _ Shared03.fact111 Shared03.fact1132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1206 : LocallyCompactSpace (sp5) :=
  propLogic68 _ _ _ fact1205 Shared01.fact1129 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1207 : ¬(PrespectralSpace (sp62)) :=
  propLogic20 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1208 : ¬(PrespectralSpace (sp5)) :=
  propLogic13 _ _ _ fact1207 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1210 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic13 _ _ _ fact1209 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1211 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic13 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic13 _ _ _ fact1211 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1213 : ¬(Finite (sp62)) :=
  propLogic13 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1214 : ¬(Finite (sp5)) :=
  propLogic13 _ _ _ fact1213 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1215 : ¬(Countable (sp62)) :=
  propLogic20 _ _ _ Shared02.fact864 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1216 : ¬(Countable (sp5)) :=
  propLogic13 _ _ _ fact1215 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1217 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact1311 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1218 : ¬(T1Space (sp28)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1220 : ¬(T2Space (sp28)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1221 : TopologyByExample.DSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact985 Shared00.fact1305 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1222 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic19 _ _ _ Shared02.fact294 Shared00.fact1314 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1223 : TopologyByExample.SoberSpace (sp28) :=
  propLogic19 _ _ _ Shared02.fact287 Shared00.fact1310 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic14 _ _ _ Shared00.fact1294 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1225 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact986 Shared00.fact1308 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1226 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact1295 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1227 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact1297 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1228 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact112 Shared00.fact1303 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1229 : ¬(CompactSpace (sp28)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1230 : LocallyCompactSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact111 Shared00.fact1307 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1231 : ¬(PrespectralSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact1301 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1232 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact92 Shared00.fact1298 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1235 : ¬(Finite (sp28)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1236 : ¬(Countable (sp55)) :=
  propLogic16 _ _ _ Shared02.fact864 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1237 : ¬(Countable (sp28)) :=
  propLogic14 _ _ _ fact1236 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1238 : FirstCountableTopology (sp28) :=
  propLogic19 _ _ _ Shared03.fact974 Shared00.fact1306 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1239 : SecondCountableTopology (sp55) :=
  propLogic19 _ _ _ Shared03.fact1150 Shared03.fact512 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1240 : SecondCountableTopology (sp28) :=
  propLogic19 _ _ _ Shared03.fact989 fact1239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1241 : BaireSpace (sp28) :=
  propLogic19 _ _ _ Shared03.fact1007 Shared00.fact1296 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1242 : T0Space (sp28) :=
  propLogic19 _ _ _ Shared03.fact174 Shared00.fact1312 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp55)))
private theorem fact1243 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic14 _ _ _ fact1010 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1244 : ¬(T1Space (sp31)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1245 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1246 : ¬(T2Space (sp31)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1247 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic14 _ _ _ fact1018 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1248 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic14 _ _ _ fact1020 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1249 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic14 _ _ _ fact1022 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic14 _ _ _ fact1024 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1251 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact986 fact1026 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic14 _ _ _ fact1028 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1253 : TopologyByExample.CSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact984 fact1030 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1254 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact112 fact1032 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1255 : ¬(CompactSpace (sp31)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1256 : LocallyCompactSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact111 fact1035 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1257 : ¬(PrespectralSpace (sp31)) :=
  propLogic14 _ _ _ fact1037 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact92 fact1039 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1261 : ¬(Finite (sp31)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1262 : ¬(Countable (sp57)) :=
  propLogic16 _ _ _ Shared02.fact864 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(Countable (sp31)) :=
  propLogic14 _ _ _ fact1262 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1264 : FirstCountableTopology (sp31) :=
  propLogic19 _ _ _ Shared03.fact974 fact1046 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1265 : SecondCountableTopology (sp57) :=
  propLogic19 _ _ _ Shared03.fact1150 Shared03.fact340 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : SecondCountableTopology (sp31) :=
  propLogic19 _ _ _ Shared03.fact989 fact1265 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1267 : BaireSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact1007 fact1049 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1268 : T0Space (sp31) :=
  propLogic19 _ _ _ Shared03.fact174 fact1051 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp57)))
private theorem fact1269 : TopologyByExample.DSpace (sp62) :=
  propLogic68 _ _ _ Shared03.fact985 Shared03.fact1133 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1270 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic68 _ _ _ Shared02.fact294 Shared03.fact1135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1271 : TopologyByExample.SoberSpace (sp62) :=
  propLogic68 _ _ _ Shared02.fact287 Shared03.fact1134 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1272 : TopologyByExample.CSpace (sp62) :=
  propLogic68 _ _ _ Shared03.fact984 Shared03.fact1131 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1273 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1135 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1274 : ¬(T1Space (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1137 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1275 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1128 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1276 : ¬(T2Space (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1138 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1111 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1113 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic66 _ _ _ Shared02.fact885 Shared01.fact1124 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1281 : LocallyCompactSpace (sp26) :=
  propLogic66 _ _ _ Shared03.fact1132 Shared01.fact1129 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1282 : ¬(PrespectralSpace (sp26)) :=
  propLogic67 _ _ _ Shared02.fact867 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic67 _ _ _ Shared01.fact1171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1285 : ¬(Finite (sp26)) :=
  propLogic65 _ _ _ Shared01.fact1126 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1286 : ¬(Countable (sp26)) :=
  propLogic67 _ _ _ Shared02.fact864 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1287 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic16 _ _ _ Shared01.fact1171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1288 : ¬(Finite (sp55)) :=
  propLogic14 _ _ _ Shared03.fact1290 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1289 : CompactSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact1143 Shared03.fact330 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1290 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic16 _ _ _ Shared01.fact1171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1291 : ¬(Finite (sp57)) :=
  propLogic14 _ _ _ Shared03.fact336 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1292 : ¬(Finite TopologyByExample.UnitIntervalScottSpace) :=
  propLogic10 _ _ Shared02.fact864 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
private theorem fact1293 : TopologyByExample.TDSpace (sp51) :=
  propLogic4 _ _ fact326 («conditional_rule.closed-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1294 : Nonempty (CofiniteTopology ℕ) := by
  have h2619 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2619
  have h2618 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2619
    exact (inferInstance))
  exact h2618
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1295 : Nonempty (sp69) := by
  have h2620 : Nonempty (CofiniteTopology ℕ) := condition1294
  let : Nonempty (CofiniteTopology ℕ) := h2620
  have h2617 : Nonempty (sp69) := inferInstance
  exact h2617
private theorem fact1296 : ¬(T1Space (sp51)) :=
  have _h2621 : Nonempty (sp69) := condition1295
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1297 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2624 : Nonempty (sp69) := condition1295
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1298 : ¬(T2Space (sp51)) :=
  have _h2627 : Nonempty (sp69) := condition1295
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1299 : TopologyByExample.DSpace (sp51) :=
  propLogic4 _ _ fact330 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1300 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic2 _ _ fact331 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1301 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic2 _ _ fact332 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1302 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic1 _ _ fact333 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1303 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic23 _ _ _ fact334 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1304 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic2 _ _ fact335 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1305 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic2 _ _ fact336 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1306 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic2 _ _ fact339 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1307 : ¬(CompactSpace (sp51)) :=
  propLogic2 _ _ fact341 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1308 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic2 _ _ fact343 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1309 : ¬(PrespectralSpace (sp51)) :=
  propLogic2 _ _ fact345 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1310 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic2 _ _ fact346 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1311 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic2 _ _ fact348 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1312 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2656 : Nonempty (sp69) := condition1295
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1313 : ¬(Finite (sp51)) :=
  propLogic2 _ _ fact350 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1314 : Countable (sp51) :=
  propLogic4 _ _ fact351 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1315 : FirstCountableTopology (sp51) :=
  propLogic4 _ _ fact353 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1316 : SecondCountableTopology (sp51) :=
  propLogic4 _ _ fact355 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1317 : BaireSpace (sp51) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1318 : T0Space (sp51) :=
  propLogic4 _ _ fact357 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1319 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic2 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1320 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2674 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1321 : Nonempty (sp16) := by
  have h2675 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  let : Nonempty TopologyByExample.NatTopScottSpace := h2675
  have h2673 : Nonempty (sp16) := inferInstance
  exact h2673
private theorem fact1322 : ¬(T1Space (sp3)) :=
  have _h2676 : Nonempty (sp16) := condition1321
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1323 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2679 : Nonempty (sp16) := condition1321
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1324 : ¬(T2Space (sp3)) :=
  have _h2682 : Nonempty (sp16) := condition1321
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1325 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic2 _ _ fact368 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1326 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic2 _ _ fact370 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic2 _ _ fact372 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1328 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic1 _ _ fact373 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic23 _ _ _ fact375 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic2 _ _ fact377 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic2 _ _ fact379 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1332 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic4 _ _ fact382 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1333 : ¬(CompactSpace (sp3)) :=
  propLogic2 _ _ fact384 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1334 : LocallyCompactSpace (sp3) :=
  propLogic4 _ _ fact387 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1335 : PrespectralSpace (sp3) :=
  propLogic4 _ _ fact390 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1336 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic2 _ _ fact392 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1337 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic2 _ _ fact394 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1338 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2711 : Nonempty (sp16) := condition1321
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1339 : ¬(Finite (sp3)) :=
  propLogic2 _ _ fact396 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1340 : Countable (sp3) :=
  propLogic4 _ _ fact398 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1341 : FirstCountableTopology (sp3) :=
  propLogic4 _ _ fact400 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1342 : SecondCountableTopology (sp3) :=
  propLogic4 _ _ fact402 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1343 : BaireSpace (sp3) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1344 : T0Space (sp3) :=
  propLogic4 _ _ fact406 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1345 : TopologyByExample.TDSpace (sp23) :=
  propLogic4 _ _ fact407 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1346 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2729 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2729
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1347 : Nonempty (sp46) := by
  have h2730 : Nonempty TopologyByExample.KhalimskyLine := condition1346
  let : Nonempty TopologyByExample.KhalimskyLine := h2730
  have h2728 : Nonempty (sp46) := inferInstance
  exact h2728
private theorem fact1348 : ¬(T1Space (sp23)) :=
  have _h2731 : Nonempty (sp46) := condition1347
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1349 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2734 : Nonempty (sp46) := condition1347
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1350 : ¬(T2Space (sp23)) :=
  have _h2737 : Nonempty (sp46) := condition1347
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1351 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic2 _ _ fact367 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1352 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic2 _ _ fact369 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1353 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic2 _ _ fact371 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1354 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic1 _ _ fact411 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1355 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic23 _ _ _ fact374 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1356 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic2 _ _ fact376 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1357 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic2 _ _ fact378 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1358 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic4 _ _ fact381 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1359 : ¬(CompactSpace (sp23)) :=
  propLogic2 _ _ fact383 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1360 : LocallyCompactSpace (sp23) :=
  propLogic4 _ _ fact386 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1361 : PrespectralSpace (sp23) :=
  propLogic4 _ _ fact389 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1362 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic2 _ _ fact391 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1363 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic2 _ _ fact393 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1364 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2766 : Nonempty (sp46) := condition1347
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1365 : ¬(Finite (sp23)) :=
  propLogic2 _ _ fact413 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1366 : Countable (sp23) :=
  propLogic4 _ _ fact397 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1367 : FirstCountableTopology (sp23) :=
  propLogic4 _ _ fact399 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1368 : SecondCountableTopology (sp23) :=
  propLogic4 _ _ fact401 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1369 : BaireSpace (sp23) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1370 : T0Space (sp23) :=
  propLogic4 _ _ fact405 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1371 : ¬(TopologyByExample.TDSpace (sp64)) :=
  have _h2782 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2783 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic14 _ _ _ Shared03.fact73 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic14 _ _ _ fact1371 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1373 : ¬(T1Space (sp41)) :=
  propLogic16 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1374 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic16 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1375 : ¬(T2Space (sp41)) :=
  propLogic16 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1376 : TopologyByExample.DSpace (sp64) :=
  propLogic17 _ _ _ Shared03.fact1312 Shared03.fact744 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : TopologyByExample.DSpace (sp41) :=
  propLogic19 _ _ _ Shared03.fact985 fact1376 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1378 : TopologyByExample.SoberSpace (sp64) :=
  propLogic17 _ _ _ Shared03.fact1317 Shared02.fact334 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic5 _ _ fact1378 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact1380 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic19 _ _ _ Shared02.fact294 fact1379 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1381 : TopologyByExample.SoberSpace (sp41) :=
  propLogic19 _ _ _ Shared02.fact287 fact1378 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1382 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2806 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2807 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic14 _ _ _ Shared03.fact74 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1383 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic14 _ _ _ fact1382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1384 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2812 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2813 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic45 _ _ _ _ _ Shared03.fact1316 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1385 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic14 _ _ _ fact1384 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2818 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2819 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic16 _ _ _ Shared03.fact1302 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1387 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic14 _ _ _ fact1386 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1388 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2824 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2825 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic16 _ _ _ Shared03.fact1301 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1389 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic14 _ _ _ fact1388 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1390 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic17 _ _ _ Shared03.fact1309 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1391 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic19 _ _ _ Shared03.fact112 fact1390 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1392 : ¬(CompactSpace (sp41)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1393 : LocallyCompactSpace (sp64) :=
  propLogic17 _ _ _ Shared03.fact1308 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1394 : LocallyCompactSpace (sp41) :=
  propLogic19 _ _ _ Shared03.fact111 fact1393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1395 : PrespectralSpace (sp64) :=
  propLogic17 _ _ _ Shared03.fact1307 Shared03.fact738 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : PrespectralSpace (sp41) :=
  propLogic19 _ _ _ Shared03.fact968 fact1395 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1397 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h2844 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2845 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic15 _ _ _ _ _ Shared03.fact1305 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic14 _ _ _ fact1397 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1399 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1400 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic16 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1401 : ¬(Finite (sp41)) :=
  propLogic16 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1402 : Countable (sp64) :=
  propLogic17 _ _ _ Shared03.fact1311 Shared03.fact123 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1403 : Countable (sp41) :=
  propLogic19 _ _ _ Shared03.fact124 fact1402 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1404 : FirstCountableTopology (sp64) :=
  propLogic17 _ _ _ Shared03.fact1313 Shared03.fact753 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1405 : FirstCountableTopology (sp41) :=
  propLogic19 _ _ _ Shared03.fact974 fact1404 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1406 : SecondCountableTopology (sp64) :=
  propLogic17 _ _ _ Shared03.fact1310 Shared03.fact752 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1407 : SecondCountableTopology (sp41) :=
  propLogic19 _ _ _ Shared03.fact989 fact1406 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1408 : BaireSpace (sp64) :=
  have _h2868 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h2869 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic55 _ _ _ _ _ _ _ Shared03.fact1304 Shared03.fact108 Shared02.fact335 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1409 : BaireSpace (sp41) :=
  propLogic19 _ _ _ Shared03.fact1007 fact1408 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1410 : T0Space (sp64) :=
  propLogic17 _ _ _ Shared03.fact1318 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1411 : T0Space (sp41) :=
  propLogic19 _ _ _ Shared03.fact174 fact1410 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp64)))
private theorem fact1412 : TopologyByExample.TDSpace (sp65) :=
  propLogic68 _ _ _ Shared02.fact290 Shared03.fact1300 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1413 : ¬(T1Space (sp65)) :=
  propLogic13 _ _ _ Shared03.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact980 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1415 : ¬(T2Space (sp65)) :=
  propLogic13 _ _ _ Shared03.fact1001 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1416 : TopologyByExample.DSpace (sp65) :=
  propLogic68 _ _ _ Shared03.fact985 Shared03.fact1312 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1417 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic68 _ _ _ Shared02.fact294 Shared03.fact1321 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1418 : TopologyByExample.SoberSpace (sp65) :=
  propLogic68 _ _ _ Shared02.fact287 Shared03.fact1317 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic20 _ _ _ Shared03.fact1299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact1316 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact1302 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact1301 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic68 _ _ _ Shared03.fact112 Shared03.fact1309 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1424 : ¬(CompactSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1425 : LocallyCompactSpace (sp65) :=
  propLogic68 _ _ _ Shared03.fact111 Shared03.fact1308 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1426 : PrespectralSpace (sp65) :=
  propLogic68 _ _ _ Shared03.fact968 Shared03.fact1307 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  propLogic20 _ _ _ Shared03.fact1305 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic13 _ _ _ Shared03.fact979 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1430 : ¬(Finite (sp65)) :=
  propLogic13 _ _ _ Shared03.fact972 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1431 : Countable (sp65) :=
  propLogic68 _ _ _ Shared03.fact124 Shared03.fact1311 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1432 : FirstCountableTopology (sp65) :=
  propLogic68 _ _ _ Shared03.fact974 Shared03.fact1313 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1433 : SecondCountableTopology (sp65) :=
  propLogic68 _ _ _ Shared03.fact989 Shared03.fact1310 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1434 : BaireSpace (sp65) :=
  propLogic68 _ _ _ Shared03.fact1007 Shared03.fact1304 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1435 : T0Space (sp65) :=
  propLogic68 _ _ _ Shared03.fact174 Shared03.fact1318 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic2 _ _ fact414 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1437 : Nonempty (sp42) := by
  have h2928 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  let : Nonempty TopologyByExample.NatTopScottSpace := h2928
  have h2927 : Nonempty (sp42) := inferInstance
  exact h2927
private theorem fact1438 : ¬(T1Space (sp19)) :=
  have _h2929 : Nonempty (sp42) := condition1437
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2932 : Nonempty (sp42) := condition1437
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1440 : ¬(T2Space (sp19)) :=
  have _h2935 : Nonempty (sp42) := condition1437
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1441 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic2 _ _ fact418 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1442 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic2 _ _ fact419 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1443 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic2 _ _ fact420 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic1 _ _ fact421 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic23 _ _ _ fact422 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic2 _ _ fact423 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic2 _ _ fact424 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1448 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic4 _ _ fact425 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1449 : CompactSpace (sp19) :=
  propLogic4 _ _ fact426 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1450 : LocallyCompactSpace (sp19) :=
  propLogic4 _ _ fact427 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1451 : PrespectralSpace (sp19) :=
  propLogic4 _ _ fact428 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic2 _ _ fact429 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic2 _ _ fact430 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2964 : Nonempty (sp42) := condition1437
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1455 : ¬(Finite (sp19)) :=
  propLogic2 _ _ fact432 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1456 : Countable (sp19) :=
  propLogic4 _ _ fact433 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1457 : FirstCountableTopology (sp19) :=
  propLogic4 _ _ fact434 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1458 : SecondCountableTopology (sp19) :=
  propLogic4 _ _ fact435 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1459 : BaireSpace (sp19) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1460 : T0Space (sp19) :=
  propLogic4 _ _ fact437 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1461 : TopologyByExample.TDSpace (sp49) :=
  propLogic4 _ _ Shared00.fact917 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1462 : Nonempty (sp66) := by
  have h2982 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  let : Nonempty TopologyByExample.TwoLimitSequence := h2982
  have h2983 : Nonempty TopologyByExample.NatUpperSpace := condition301
  let : Nonempty TopologyByExample.NatUpperSpace := h2983
  have h2981 : Nonempty (sp66) := inferInstance
  exact h2981
private theorem fact1463 : ¬(T1Space (sp49)) :=
  have _h2984 : Nonempty (sp66) := condition1462
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1464 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2987 : Nonempty (sp66) := condition1462
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1465 : ¬(T2Space (sp49)) :=
  have _h2990 : Nonempty (sp66) := condition1462
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1466 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic2 _ _ Shared01.fact1001 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1467 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic2 _ _ Shared00.fact922 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1468 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic2 _ _ Shared00.fact915 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1469 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic1 _ _ fact302 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1470 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic23 _ _ _ Shared01.fact1013 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1471 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic2 _ _ fact305 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1472 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic2 _ _ fact307 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1473 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic4 _ _ fact380 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1474 : CompactSpace (sp49) :=
  propLogic4 _ _ Shared00.fact909 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1475 : LocallyCompactSpace (sp49) :=
  propLogic4 _ _ fact385 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1476 : PrespectralSpace (sp49) :=
  propLogic4 _ _ fact388 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1477 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic2 _ _ Shared01.fact990 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1478 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic2 _ _ fact314 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3019 : Nonempty (sp66) := condition1462
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1480 : ¬(Finite (sp49)) :=
  propLogic2 _ _ fact317 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1481 : Countable (sp49) :=
  propLogic4 _ _ Shared01.fact999 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1482 : FirstCountableTopology (sp49) :=
  propLogic4 _ _ fact320 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1483 : SecondCountableTopology (sp49) :=
  propLogic4 _ _ fact322 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1484 : BaireSpace (sp49) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1485 : T0Space (sp49) :=
  propLogic4 _ _ Shared01.fact1022 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1486 : ¬(T1Space (sp64)) :=
  have _h3034 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h3035 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic14 _ _ _ Shared03.fact766 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3038 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h3039 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic58 _ _ _ Shared02.fact342 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1488 : ¬(T2Space (sp64)) :=
  have _h3042 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h3043 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic14 _ _ _ Shared02.fact345 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1489 : CompactSpace (sp64) :=
  propLogic17 _ _ _ Shared03.fact1306 Shared03.fact735 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h3048 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h3049 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic16 _ _ _ Shared03.fact1315 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3052 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h3053 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic14 _ _ _ Shared02.fact347 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : ¬(Finite (sp64)) :=
  have _h3056 : Nonempty TopologyByExample.TwoLimitSequence := condition300
  have _h3057 : Nonempty TopologyByExample.NatTopScottSpace := condition1320
  propLogic14 _ _ _ Shared03.fact136 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1493 : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.scottTopologySpace
private theorem fact1494 : T0Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.t0Space
private theorem fact1495 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.wellFilteredSpace
private theorem fact1496 : ¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_soberSpace
private theorem fact1497 : ¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic135 _ _ _ _ fact1494 fact1495 fact1496 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1498 : ¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1497 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1499 : ¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic12 _ _ _ fact1493 fact1498 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1500 : ¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1499 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1501 : ¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_coherentSpace
private theorem fact1502 : ¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1501 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1503 : ¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1496 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1504 : TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo :=
  propLogic18 _ _ _ fact1494 fact1495 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1505 : ¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic101 _ _ _ _ fact1494 fact1495 fact1496 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1506 : ¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1505 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1507 : ¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1506 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1508 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic101 _ _ _ _ fact1494 fact1495 fact1496 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1509 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_compactSpace
private theorem fact1510 : ¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic0 _ _ fact1505 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1511 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1509 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1512 : ¬(TotallySeparatedSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1503 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1513 : ¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic34 _ _ _ fact1494 fact1512 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1514 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1509 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1515 : ¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.not_countable
private theorem fact1516 : ¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) :=
  propLogic10 _ _ fact1497 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1517 : BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.baireSpace
private theorem fact1518 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1499 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1519 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic38 _ _ fact1518 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1520 : ¬(T1Space (sp24)) :=
  propLogic10 _ _ fact1519 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp24)))
private theorem fact1521 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1501 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1522 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic38 _ _ fact1521 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic10 _ _ fact1522 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp24)))
private theorem fact1524 : TopologyByExample.PathPreconnectedSpace (sp24) :=
  propLogic3 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1525 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := by
  have h3110 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := inferInstance
  exact h3110
private theorem fact1526 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  have _h3111 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := condition1525
  propLogic9 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1527 : ¬(TopologyByExample.ArcConnectedSpace (sp24)) :=
  propLogic21 _ _ fact1526 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1528 : ¬(T2Space (sp24)) :=
  propLogic12 _ _ _ fact1524 fact1527 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp24)))
private theorem fact1529 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic39 _ _ fact1504 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1530 : TopologyByExample.DSpace (sp24) :=
  propLogic39 _ _ fact1529 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1531 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic39 _ _ fact1495 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1532 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic39 _ _ fact1531 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1496 («conditional_rule.open-extension-sober» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1534 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic38 _ _ fact1533 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1535 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1498 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic21 _ _ fact1535 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1537 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic39 _ _ fact1493 («conditional_rule.open-extension-scott» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1538 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic88 _ _ _ fact1537 fact1529 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1539 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1507 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1540 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic38 _ _ fact1539 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1541 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1506 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1542 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic38 _ _ fact1541 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1543 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1508 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1544 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic38 _ _ fact1543 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1545 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1546 : CompactSpace (sp24) :=
  propLogic39 _ _ fact1545 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1547 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1505 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1548 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic38 _ _ fact1547 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1549 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1510 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1550 : ¬(PrespectralSpace (sp24)) :=
  propLogic38 _ _ fact1549 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1551 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1511 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1552 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic38 _ _ fact1551 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1553 : LocallyPathConnectedSpace (sp24) :=
  propLogic3 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1554 : LocallyConnectedSpace (sp24) :=
  propLogic6 _ _ fact1553 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp24)))
private theorem fact1555 : CountablyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic3 _ («conditional_rule.open-extension-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1556 : CountablyCompactSpace (sp24) :=
  propLogic39 _ _ fact1555 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1557 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1497 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1558 : ¬(FirstCountableTopology (sp24)) :=
  propLogic38 _ _ fact1557 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1559 : ¬(PerfectlyNormalSpace (sp24)) :=
  propLogic33 _ _ _ fact1556 fact1558 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp24)))
private theorem fact1560 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic33 _ _ _ fact1554 fact1559 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp24)))
private theorem fact1561 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1514 («conditional_rule.open-extension-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1562 : ¬(Finite (sp24)) :=
  propLogic38 _ _ fact1561 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1563 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1515 («conditional_rule.open-extension-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1564 : ¬(Countable (sp24)) :=
  propLogic38 _ _ fact1563 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1565 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) :=
  propLogic38 _ _ fact1516 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1566 : ¬(SecondCountableTopology (sp24)) :=
  propLogic38 _ _ fact1565 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1567 : BaireSpace (sp24) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1568 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) :=
  propLogic39 _ _ fact1494 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1569 : T0Space (sp24) :=
  propLogic39 _ _ fact1568 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))
private theorem fact1570 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact880 («conditional_rule.sum-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1571 : ¬(T1Space (sp45)) :=
  propLogic16 _ _ _ Shared01.fact881 («conditional_rule.sum-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1572 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact883 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1573 : ¬(T2Space (sp45)) :=
  propLogic16 _ _ _ Shared01.fact885 («conditional_rule.sum-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1574 : TopologyByExample.DSpace (sp45) :=
  propLogic19 _ _ _ Shared01.fact876 fact1504 («conditional_rule.sum-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1575 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic19 _ _ _ Shared01.fact875 fact1495 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1576 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic14 _ _ _ fact1496 («conditional_rule.sum-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic16 _ _ _ Shared01.fact863 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1578 : TopologyByExample.ScottTopologySpace (sp45) :=
  propLogic19 _ _ _ Shared01.fact879 fact1493 («conditional_rule.sum-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1579 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact867 («conditional_rule.sum-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1580 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact866 («conditional_rule.sum-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1581 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact864 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1582 : ¬(CompactSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact871 («conditional_rule.sum-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1583 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact865 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1584 : ¬(PrespectralSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact872 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1585 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic14 _ _ _ fact1501 («conditional_rule.sum-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1586 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact884 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact887 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1588 : ¬(Finite (sp45)) :=
  propLogic16 _ _ _ Shared01.fact877 («conditional_rule.sum-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1589 : ¬(Countable (sp45)) :=
  propLogic16 _ _ _ Shared01.fact862 («conditional_rule.sum-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1590 : ¬(FirstCountableTopology (sp45)) :=
  propLogic14 _ _ _ fact1497 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1591 : ¬(SecondCountableTopology (sp45)) :=
  propLogic14 _ _ _ fact1516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1592 : ¬(BaireSpace (sp45)) :=
  propLogic16 _ _ _ Shared01.fact868 («conditional_rule.sum-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
private theorem fact1593 : T0Space (sp45) :=
  propLogic19 _ _ _ Shared01.fact856 fact1494 («conditional_rule.sum-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)) (Y := (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))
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
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1020, fact257, fact258, fact259, Shared01.fact1002, Shared01.fact1024, Shared01.fact1018, Shared01.fact983, Shared01.fact1014, Shared01.fact988, Shared01.fact989, Shared01.fact998, Shared01.fact993, Shared01.fact1006, Shared01.fact997, Shared01.fact991, Shared01.fact1008, fact260, Shared01.fact1004, Shared01.fact1000, Shared01.fact1005, Shared01.fact1015, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false Shared01.fact1020) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false Shared01.fact1002) (dec_false Shared01.fact1024) (dec_false Shared01.fact1018) (dec_false Shared01.fact983) (dec_false Shared01.fact1014) (dec_false Shared01.fact988) (dec_false Shared01.fact989) (dec_false Shared01.fact998) (dec_false Shared01.fact993) (dec_false Shared01.fact1006) (dec_false Shared01.fact997) (dec_false Shared01.fact991) (dec_false Shared01.fact1008) (dec_false fact260) (dec_false Shared01.fact1004) (dec_true Shared01.fact1000) (dec_false Shared01.fact1005) (dec_false Shared01.fact1015) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1023, realises131⟩
-- 11001000000000000001000: sum(rationals, product(two-limit-sequence, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (524307 : Nat).testBit i.val) :=
  Core.mk_realises 524307 (dec_true fact262) (dec_true fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524307 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact285, realises135⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨Shared00.fact517, fact288, fact289, fact290, Shared00.fact488, Shared00.fact524, Shared00.fact514, Shared00.fact458, Shared00.fact508, Shared00.fact464, Shared00.fact466, Shared00.fact479, Shared00.fact472, Shared00.fact495, Shared00.fact477, Shared00.fact471, Shared00.fact499, fact291, Shared00.fact491, Shared00.fact485, Shared00.fact493, Shared00.fact510, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false Shared00.fact517) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false Shared00.fact488) (dec_false Shared00.fact524) (dec_false Shared00.fact514) (dec_false Shared00.fact458) (dec_false Shared00.fact508) (dec_false Shared00.fact464) (dec_false Shared00.fact466) (dec_false Shared00.fact479) (dec_true Shared00.fact472) (dec_false Shared00.fact495) (dec_false Shared00.fact477) (dec_false Shared00.fact471) (dec_false Shared00.fact499) (dec_false fact291) (dec_false Shared00.fact491) (dec_true Shared00.fact485) (dec_false Shared00.fact493) (dec_false Shared00.fact510) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared00.fact522, realises144⟩
-- 10000000000000000001110: sum(rationals, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness421 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact303, fact304, fact306, fact308, fact309, fact310, fact311, fact312, fact313, fact315, fact316, fact318, fact319, fact321, fact323, fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises421 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  Core.mk_realises 3670017 (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact303) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact315) (dec_false fact316) (dec_false fact318) (dec_true fact319) (dec_true fact321) (dec_true fact323) (dec_false fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow421 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670017 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact325, realises421⟩
-- 11001000000000000001110: sum(cofinite-naturals, product(two-limit-sequence, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness424 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact339, fact341, fact343, fact345, fact346, fact348, fact349, fact350, fact351, fact353, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises424 : Core.studyRow ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))) = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  Core.mk_realises 3670035 (dec_true fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_true fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact339) (dec_false fact341) (dec_false fact343) (dec_false fact345) (dec_false fact346) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact351) (dec_true fact353) (dec_true fact355) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow424 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670035 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))), inferInstance, fact357, realises424⟩
-- 11001110000000000001110: product(two-limit-sequence, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness427 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (ℚ)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)))) := ⟨Shared00.fact950, Shared00.fact953, Shared00.fact945, Shared00.fact955, Shared00.fact943, Shared00.fact956, Shared00.fact948, fact358, fact359, fact360, fact361, fact338, fact340, fact342, fact344, Shared00.fact938, fact347, Shared00.fact959, fact362, Shared00.fact939, fact352, fact354, Shared00.fact937⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises427 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (ℚ)) = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  Core.mk_realises 3670131 (dec_true Shared00.fact950) (dec_true Shared00.fact953) (dec_false Shared00.fact945) (dec_false Shared00.fact955) (dec_true Shared00.fact943) (dec_true Shared00.fact956) (dec_true Shared00.fact948) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact344) (dec_false Shared00.fact938) (dec_false fact347) (dec_false Shared00.fact959) (dec_false fact362) (dec_true Shared00.fact939) (dec_true fact352) (dec_true fact354) (dec_false Shared00.fact937)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow427 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670131 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (ℚ)), inferInstance, Shared00.fact952, realises427⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact363, fact364, fact365, fact366, fact368, fact370, fact372, fact373, fact375, fact377, fact379, fact382, fact384, fact387, fact390, fact392, fact394, fact395, fact396, fact398, fact400, fact402, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact368) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact375) (dec_false fact377) (dec_false fact379) (dec_true fact382) (dec_false fact384) (dec_true fact387) (dec_true fact390) (dec_false fact392) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact398) (dec_true fact400) (dec_true fact402) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact406, realises434⟩
-- 10000000000101100001110: sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness435 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact407, fact408, fact409, fact410, fact367, fact369, fact371, fact411, fact374, fact376, fact378, fact381, fact383, fact386, fact389, fact391, fact393, fact412, fact413, fact397, fact399, fact401, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises435 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  Core.mk_realises 3696641 (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact367) (dec_false fact369) (dec_false fact371) (dec_false fact411) (dec_false fact374) (dec_false fact376) (dec_false fact378) (dec_true fact381) (dec_false fact383) (dec_true fact386) (dec_true fact389) (dec_false fact391) (dec_false fact393) (dec_false fact412) (dec_false fact413) (dec_true fact397) (dec_true fact399) (dec_true fact401) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow435 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact405, realises435⟩
-- 00000000000111100001110: sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness444 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises444 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  Core.mk_realises 3700736 (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_true fact433) (dec_true fact434) (dec_true fact435) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow444 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact437, realises444⟩
-- 10000000000111100001110: product(two-limit-sequence, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness445 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact917, Shared00.fact919, Shared00.fact912, Shared00.fact921, Shared01.fact1001, Shared00.fact922, Shared00.fact915, fact302, Shared01.fact1013, fact305, fact307, fact380, Shared00.fact909, fact385, fact388, Shared01.fact990, fact314, Shared00.fact925, fact317, Shared01.fact999, fact320, fact322, Shared00.fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises445 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  Core.mk_realises 3700737 (dec_true Shared00.fact917) (dec_false Shared00.fact919) (dec_false Shared00.fact912) (dec_false Shared00.fact921) (dec_false Shared01.fact1001) (dec_false Shared00.fact922) (dec_false Shared00.fact915) (dec_false fact302) (dec_false Shared01.fact1013) (dec_false fact305) (dec_false fact307) (dec_true fact380) (dec_true Shared00.fact909) (dec_true fact385) (dec_true fact388) (dec_false Shared01.fact990) (dec_false fact314) (dec_false Shared00.fact925) (dec_false fact317) (dec_true Shared01.fact999) (dec_true fact320) (dec_true fact322) (dec_false Shared00.fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow445 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700737 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1022, realises445⟩
-- 00000000100101000000001: sum(sum(discrete-reals, nat-two-tops-alexandrov), sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness534 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact447, fact449, fact451, fact453, fact455, fact456, fact458, fact460, fact462, fact463, fact464, fact465, fact466, fact468, fact469, fact472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises534 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  Core.mk_realises 4204800 (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact447) (dec_true fact449) (dec_false fact451) (dec_false fact453) (dec_true fact455) (dec_false fact456) (dec_true fact458) (dec_false fact460) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact468) (dec_false fact469) (dec_true fact472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow534 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204800 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact474, realises534⟩
-- 00001110100101000000001: sum(discrete-reals, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness535 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact475, fact480, fact483, fact486, fact489, fact493, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises535 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  Core.mk_realises 4204912 (dec_false fact475) (dec_false fact480) (dec_false fact483) (dec_false fact486) (dec_true fact489) (dec_true fact493) (dec_true fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow535 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204912 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact514, realises535⟩
-- 00000000100111000000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness547 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact528, fact529, fact530, fact531, fact533, fact534, fact535, fact538, fact539, fact541, fact542⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises547 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  Core.mk_realises 4208896 (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_true fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact538) (dec_false fact539) (dec_false fact541) (dec_true fact542)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow547 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact543, realises547⟩
-- 00001110100111000000001: sum(two-omega-one-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness548 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact438, fact479, fact482, fact485, fact488, fact492, fact494, fact446, fact448, fact450, fact452, fact454, fact527, fact457, fact459, fact461, fact532, fact507, fact545, fact537, fact467, fact540, fact471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises548 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  Core.mk_realises 4209008 (dec_false fact438) (dec_false fact479) (dec_false fact482) (dec_false fact485) (dec_true fact488) (dec_true fact492) (dec_true fact494) (dec_false fact446) (dec_true fact448) (dec_false fact450) (dec_false fact452) (dec_true fact454) (dec_true fact527) (dec_true fact457) (dec_false fact459) (dec_false fact461) (dec_false fact532) (dec_false fact507) (dec_false fact545) (dec_false fact537) (dec_false fact467) (dec_false fact540) (dec_true fact471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow548 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact473, realises548⟩
-- 00000000100101100000001: sum(nat-two-tops-alexandrov, sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness560 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises560 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  Core.mk_realises 4221184 (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_true fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_true fact569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow560 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact570, realises560⟩
-- 00001110100101100000001: sum(two-omega-one-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness561 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact68, fact571, fact572, fact573, fact574, fact575, fact576, fact77, fact79, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact577, fact578, fact100, fact102, fact104, fact568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises561 : Core.studyRow ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  Core.mk_realises 4221296 (dec_false fact68) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_true fact575) (dec_true fact576) (dec_false fact77) (dec_true fact79) (dec_false fact82) (dec_false fact84) (dec_true fact86) (dec_false fact88) (dec_true fact90) (dec_true fact92) (dec_false fact94) (dec_false fact96) (dec_false fact577) (dec_false fact578) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_true fact568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow561 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, fact107, realises561⟩
-- 00000000100111100000001: sum(poset-two-zeros, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness573 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact580, fact581, fact582, fact583, fact585, fact587, fact589, fact591, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact606, fact607, fact608, fact609, fact611, fact613, fact615, fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises573 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  Core.mk_realises 4225280 (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_true fact593) (dec_false fact595) (dec_false fact597) (dec_true fact599) (dec_true fact601) (dec_true fact603) (dec_true fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_true fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow573 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact619, realises573⟩
-- 00001110100111100000001: sum(poset-two-zeros, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness574 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact9, fact628, fact13, fact19, fact629, fact22, fact630, fact25, fact631, fact632, fact633, fact634, fact32, fact35, fact635⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises574 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  Core.mk_realises 4225392 (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_true fact625) (dec_true fact626) (dec_false fact627) (dec_true fact9) (dec_false fact628) (dec_false fact13) (dec_true fact19) (dec_true fact629) (dec_true fact22) (dec_true fact630) (dec_false fact25) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact32) (dec_false fact35) (dec_true fact635)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow574 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact39, realises574⟩
-- 00000000100101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness617 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises617 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  Core.mk_realises 4237568 (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_false fact648) (dec_true fact649) (dec_false fact650) (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow617 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237568 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact660, realises617⟩
-- 00001110100101010000001: sum(discrete-reals, sum(unit-interval-scott, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness618 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact662, fact665, fact669, fact672, fact674, fact676, fact678, fact680, fact682, fact684, fact686, fact688, fact689, fact691, fact693, fact695, fact696, fact700, fact701, fact702, fact704, fact705, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises618 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  Core.mk_realises 4237680 (dec_false fact662) (dec_false fact665) (dec_false fact669) (dec_false fact672) (dec_true fact674) (dec_true fact676) (dec_true fact678) (dec_false fact680) (dec_true fact682) (dec_false fact684) (dec_false fact686) (dec_true fact688) (dec_false fact689) (dec_true fact691) (dec_false fact693) (dec_true fact695) (dec_false fact696) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact704) (dec_false fact705) (dec_true fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow618 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237680 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact709, realises618⟩
-- 00000000100111010000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness630 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact710, fact712, fact714, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact731, fact733, fact734, fact735, fact736, fact737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises630 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  Core.mk_realises 4241664 (dec_false fact710) (dec_false fact712) (dec_false fact714) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_true fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_true fact725) (dec_true fact726) (dec_false fact727) (dec_true fact728) (dec_false fact729) (dec_false fact731) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow630 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact738, realises630⟩
-- 00001110100111010000001: sum(unit-interval-scott, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness631 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact661, fact664, fact668, fact671, fact673, fact675, fact677, fact679, fact681, fact683, fact685, fact687, fact739, fact690, fact692, fact694, fact740, fact699, fact741, fact742, fact703, fact743, fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises631 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  Core.mk_realises 4241776 (dec_false fact661) (dec_false fact664) (dec_false fact668) (dec_false fact671) (dec_true fact673) (dec_true fact675) (dec_true fact677) (dec_false fact679) (dec_true fact681) (dec_false fact683) (dec_false fact685) (dec_true fact687) (dec_true fact739) (dec_true fact690) (dec_false fact692) (dec_true fact694) (dec_false fact740) (dec_false fact699) (dec_false fact741) (dec_false fact742) (dec_false fact703) (dec_false fact743) (dec_true fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow631 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact708, realises631⟩
-- 00000000100101110000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness642 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises642 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  Core.mk_realises 4253952 (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow642 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253952 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact767, realises642⟩
-- 00001110100101110000001: sum(discrete-reals, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness643 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises643 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  Core.mk_realises 4254064 (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775) (dec_true fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow643 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4254064 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact791, realises643⟩
-- 00000000100111110000001: sum(either-or, sum(nat-two-tops-alexandrov, two-omega-one-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness654 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) := ⟨fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises654 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  Core.mk_realises 4258048 (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow654 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258048 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))), inferInstance, fact815, realises654⟩
-- 00001110100111110000001: sum(either-or, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness655 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises655 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  Core.mk_realises 4258160 (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_true fact827) (dec_true fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow655 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4258160 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact839, realises655⟩
-- 00000000100111111000001: sum(nat-two-tops-alexandrov, two-omega-one-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness665 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) := ⟨fact579, fact711, fact713, fact715, fact584, fact586, fact588, fact590, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact651, fact840, fact730, fact732, fact610, fact612, fact614, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises665 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  Core.mk_realises 4323584 (dec_false fact579) (dec_false fact711) (dec_false fact713) (dec_false fact715) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_true fact592) (dec_false fact594) (dec_false fact596) (dec_true fact598) (dec_true fact600) (dec_true fact602) (dec_true fact604) (dec_true fact651) (dec_true fact840) (dec_false fact730) (dec_false fact732) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_true fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow665 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)), inferInstance, fact618, realises665⟩
-- 00001110100111111000001: two-omega-one-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness666 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace)) ∧ (BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace) := ⟨fact67, fact663, fact667, fact670, fact487, fact491, fact490, fact76, fact8, fact81, fact12, fact18, fact130, fact17, fact16, fact167, fact15, fact698, fact666, fact141, fact31, fact34, fact470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises666 : Core.studyRow (TopologyByExample.TwoOmegaOneTopScottSpace) = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  Core.mk_realises 4323696 (dec_false fact67) (dec_false fact663) (dec_false fact667) (dec_false fact670) (dec_true fact487) (dec_true fact491) (dec_true fact490) (dec_false fact76) (dec_true fact8) (dec_false fact81) (dec_false fact12) (dec_true fact18) (dec_true fact130) (dec_true fact17) (dec_true fact16) (dec_true fact167) (dec_true fact15) (dec_false fact698) (dec_false fact666) (dec_false fact141) (dec_false fact31) (dec_false fact34) (dec_true fact470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow666 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323696 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoOmegaOneTopScottSpace), inferInstance, fact38, realises666⟩
-- 00000000100101000000101: sum(sum(discrete-reals, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness763 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact841, fact842, fact843, fact844, Shared01.fact1088, Shared01.fact1105, Shared01.fact1100, fact845, Shared01.fact1096, fact846, fact847, fact849, fact850, fact852, fact854, Shared01.fact1086, fact855, fact856, fact857, fact858, Shared01.fact1093, Shared01.fact1098, Shared01.fact1084⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises763 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  Core.mk_realises 5253376 (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false Shared01.fact1088) (dec_false Shared01.fact1105) (dec_false Shared01.fact1100) (dec_false fact845) (dec_true Shared01.fact1096) (dec_false fact846) (dec_false fact847) (dec_true fact849) (dec_false fact850) (dec_true fact852) (dec_false fact854) (dec_false Shared01.fact1086) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true Shared01.fact1093) (dec_false Shared01.fact1098) (dec_true Shared01.fact1084)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow763 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253376 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared01.fact1103, realises763⟩
-- 00001110100101000000101: sum(discrete-reals, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness764 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact859, fact861, fact863, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact880, fact881, fact882, fact883, fact884, fact885⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises764 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  Core.mk_realises 5253488 (dec_false fact859) (dec_false fact861) (dec_false fact863) (dec_false fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_true fact885)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow764 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact886, realises764⟩
-- 00000000101101000000101: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness766 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact888, fact890, fact892, fact894, fact895, fact896, fact897, fact899, fact900, fact902, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises766 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  Core.mk_realises 5254400 (dec_false fact888) (dec_false fact890) (dec_false fact892) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact899) (dec_true fact900) (dec_false fact902) (dec_true fact904) (dec_true fact905) (dec_false fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow766 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254400 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact918, realises766⟩
-- 00001110101101000000101: sum(discrete-reals, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness767 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises767 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  Core.mk_realises 5254512 (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_true fact924) (dec_true fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_true fact929) (dec_true fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow767 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5254512 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact942, realises767⟩
-- 00000000001111000000101: sum(unit-interval-scott, product(closed-ray-omega-one, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness777 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises777 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  Core.mk_realises 5258240 (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_true fact954) (dec_true fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow777 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5258240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact966, realises777⟩
-- 00000000100101010000101: sum(sum(discrete-reals, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness832 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact967, fact968, fact969, fact970, Shared02.fact1145, Shared02.fact1156, Shared02.fact1152, fact971, Shared02.fact1149, fact972, fact973, fact974, fact975, fact976, fact977, Shared02.fact1143, fact978, fact979, fact980, fact981, Shared02.fact1147, Shared02.fact1150, Shared02.fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises832 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  Core.mk_realises 5286144 (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false Shared02.fact1145) (dec_false Shared02.fact1156) (dec_false Shared02.fact1152) (dec_false fact971) (dec_true Shared02.fact1149) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_true Shared02.fact1143) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true Shared02.fact1147) (dec_false Shared02.fact1150) (dec_true Shared02.fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow832 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286144 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared02.fact1154, realises832⟩
-- 00001110100101010000101: sum(discrete-reals, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness833 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact982, fact984, fact986, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises833 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  Core.mk_realises 5286256 (dec_false fact982) (dec_false fact984) (dec_false fact986) (dec_false fact988) (dec_true fact989) (dec_true fact990) (dec_true fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_true fact1008)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow833 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286256 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1009, realises833⟩
-- 00000000101101010000101: sum(discrete-reals, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness835 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1011, fact1013, fact1015, fact1017, fact1019, fact1021, fact1023, fact1025, fact1027, fact1029, fact1031, fact1033, fact1034, fact1036, fact1038, fact1040, fact1041, fact1043, fact1044, fact1045, fact1047, fact1048, fact1050⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises835 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  Core.mk_realises 5287168 (dec_false fact1011) (dec_false fact1013) (dec_false fact1015) (dec_false fact1017) (dec_false fact1019) (dec_false fact1021) (dec_false fact1023) (dec_false fact1025) (dec_true fact1027) (dec_false fact1029) (dec_true fact1031) (dec_true fact1033) (dec_false fact1034) (dec_true fact1036) (dec_false fact1038) (dec_true fact1040) (dec_false fact1041) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1047) (dec_false fact1048) (dec_true fact1050)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow835 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287168 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1052, realises835⟩
-- 00001110101101010000101: sum(discrete-reals, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness836 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared02.fact902, Shared02.fact904, Shared02.fact895, Shared02.fact906, fact1053, fact1054, fact1055, Shared02.fact866, Shared02.fact900, Shared02.fact869, Shared02.fact879, Shared02.fact886, Shared02.fact883, Shared02.fact896, Shared02.fact884, Shared02.fact882, Shared02.fact897, Shared02.fact908, Shared02.fact888, Shared02.fact887, Shared02.fact890, Shared02.fact901, Shared02.fact878⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises836 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  Core.mk_realises 5287280 (dec_false Shared02.fact902) (dec_false Shared02.fact904) (dec_false Shared02.fact895) (dec_false Shared02.fact906) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false Shared02.fact866) (dec_true Shared02.fact900) (dec_false Shared02.fact869) (dec_true Shared02.fact879) (dec_true Shared02.fact886) (dec_false Shared02.fact883) (dec_true Shared02.fact896) (dec_false Shared02.fact884) (dec_true Shared02.fact882) (dec_false Shared02.fact897) (dec_false Shared02.fact908) (dec_false Shared02.fact888) (dec_false Shared02.fact887) (dec_true Shared02.fact890) (dec_false Shared02.fact901) (dec_true Shared02.fact878)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow836 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5287280 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared02.fact903, realises836⟩
-- 00000000001111010000101: sum(unit-interval-scott, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness846 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises846 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  Core.mk_realises 5291008 (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_true fact1067) (dec_true fact1068) (dec_true fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076) (dec_false fact1077) (dec_true fact1078)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow846 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5291008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1079, realises846⟩
-- 00000000100101000000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness910 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1080, fact1081, fact1082, fact1083, Shared03.fact1252, Shared03.fact1265, Shared03.fact1261, fact1084, Shared03.fact1256, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, Shared03.fact1250, fact1091, fact1092, fact1093, fact1095, Shared03.fact1254, Shared03.fact1259, Shared03.fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises910 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  Core.mk_realises 7350528 (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false Shared03.fact1252) (dec_false Shared03.fact1265) (dec_false Shared03.fact1261) (dec_false fact1084) (dec_true Shared03.fact1256) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false Shared03.fact1250) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1095) (dec_true Shared03.fact1254) (dec_true Shared03.fact1259) (dec_true Shared03.fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow910 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350528 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared03.fact1263, realises910⟩
-- 00001110100101000000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness911 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1116, fact1117, fact1119, fact1120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises911 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  Core.mk_realises 7350640 (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_true fact1101) (dec_true fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1116) (dec_true fact1117) (dec_true fact1119) (dec_true fact1120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow911 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1121, realises911⟩
-- 00000000101101000000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness913 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises913 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  Core.mk_realises 7351552 (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_false fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_true fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow913 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351552 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, fact1145, realises913⟩
-- 00001110101101000000111: sum(khalimsky-line, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness914 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises914 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  Core.mk_realises 7351664 (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1151) (dec_true fact1152) (dec_false fact1153) (dec_true fact1154) (dec_false fact1155) (dec_true fact1156) (dec_true fact1157) (dec_false fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow914 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7351664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, fact1169, realises914⟩
-- 00000000100111000000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness922 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) := ⟨fact1170, fact1171, fact1172, fact1173, Shared01.fact1145, Shared01.fact1152, Shared01.fact1150, fact1174, Shared01.fact1147, fact1175, fact1176, fact1177, Shared01.fact1144, fact1178, fact1179, Shared01.fact1142, fact1181, fact1182, fact1184, fact1185, Shared01.fact1146, Shared01.fact1149, Shared01.fact1141⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises922 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  Core.mk_realises 7354624 (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false Shared01.fact1145) (dec_false Shared01.fact1152) (dec_false Shared01.fact1150) (dec_false fact1174) (dec_true Shared01.fact1147) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_true Shared01.fact1144) (dec_true fact1178) (dec_false fact1179) (dec_false Shared01.fact1142) (dec_false fact1181) (dec_false fact1182) (dec_false fact1184) (dec_false fact1185) (dec_true Shared01.fact1146) (dec_true Shared01.fact1149) (dec_true Shared01.fact1141)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow922 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354624 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))), inferInstance, Shared01.fact1151, realises922⟩
-- 00001110100111000000111: sum(two-chains-top-scott, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness923 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨Shared02.fact1180, fact860, fact862, fact864, Shared02.fact1171, Shared02.fact1184, Shared02.fact1178, Shared02.fact1158, Shared02.fact1175, Shared02.fact1160, Shared02.fact1162, Shared02.fact1169, Shared02.fact1165, Shared02.fact1174, Shared02.fact1167, Shared02.fact1163, fact1186, fact879, fact1187, fact1115, Shared02.fact1172, fact1118, Shared02.fact1161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises923 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  Core.mk_realises 7354736 (dec_false Shared02.fact1180) (dec_false fact860) (dec_false fact862) (dec_false fact864) (dec_true Shared02.fact1171) (dec_true Shared02.fact1184) (dec_true Shared02.fact1178) (dec_false Shared02.fact1158) (dec_true Shared02.fact1175) (dec_false Shared02.fact1160) (dec_false Shared02.fact1162) (dec_true Shared02.fact1169) (dec_true Shared02.fact1165) (dec_true Shared02.fact1174) (dec_false Shared02.fact1167) (dec_false Shared02.fact1163) (dec_false fact1186) (dec_false fact879) (dec_false fact1187) (dec_false fact1115) (dec_true Shared02.fact1172) (dec_true fact1118) (dec_true Shared02.fact1161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow923 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared02.fact1181, realises923⟩
-- 00000000101111000000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, unit-interval-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness925 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) := ⟨fact887, fact889, fact891, fact893, Shared03.fact1251, Shared03.fact1264, Shared03.fact1260, fact898, Shared03.fact1255, fact901, fact903, fact848, Shared02.fact1026, fact851, fact853, Shared03.fact1249, fact1180, fact911, fact1183, fact1094, Shared03.fact1253, Shared03.fact1258, Shared03.fact1247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises925 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  Core.mk_realises 7355648 (dec_false fact887) (dec_false fact889) (dec_false fact891) (dec_false fact893) (dec_false Shared03.fact1251) (dec_false Shared03.fact1264) (dec_false Shared03.fact1260) (dec_false fact898) (dec_true Shared03.fact1255) (dec_false fact901) (dec_true fact903) (dec_true fact848) (dec_true Shared02.fact1026) (dec_true fact851) (dec_false fact853) (dec_false Shared03.fact1249) (dec_false fact1180) (dec_false fact911) (dec_false fact1183) (dec_false fact1094) (dec_true Shared03.fact1253) (dec_true Shared03.fact1258) (dec_true Shared03.fact1247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow925 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355648 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))), inferInstance, Shared03.fact1262, realises925⟩
-- 00001110101111000000111: product(poset-two-zeros, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness926 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) := ⟨Shared02.fact1179, fact478, fact481, fact484, Shared03.fact1156, Shared02.fact1183, Shared02.fact1177, Shared02.fact1157, Shared03.fact1157, Shared02.fact1159, Shared03.fact1155, Shared02.fact1168, Shared03.fact1144, Shared02.fact1173, Shared02.fact1166, Shared03.fact1139, Shared01.fact809, fact506, fact544, fact536, Shared03.fact1152, Shared03.fact1257, Shared03.fact1137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises926 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  Core.mk_realises 7355760 (dec_false Shared02.fact1179) (dec_false fact478) (dec_false fact481) (dec_false fact484) (dec_true Shared03.fact1156) (dec_true Shared02.fact1183) (dec_true Shared02.fact1177) (dec_false Shared02.fact1157) (dec_true Shared03.fact1157) (dec_false Shared02.fact1159) (dec_true Shared03.fact1155) (dec_true Shared02.fact1168) (dec_true Shared03.fact1144) (dec_true Shared02.fact1173) (dec_false Shared02.fact1166) (dec_false Shared03.fact1139) (dec_false Shared01.fact809) (dec_false fact506) (dec_false fact544) (dec_false fact536) (dec_true Shared03.fact1152) (dec_true Shared03.fact1257) (dec_true Shared03.fact1137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow926 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7355760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared03.fact1167, realises926⟩
-- 00000000100101010000111: sum(sum(khalimsky-line, unit-interval-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness973 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1189, fact1191, fact1193, fact1195, Shared00.fact1238, Shared00.fact1258, Shared00.fact1254, fact1197, Shared00.fact1245, fact1199, fact1200, fact1202, fact1204, fact1206, fact1208, Shared00.fact1235, fact1210, fact1212, fact1214, fact1216, Shared00.fact1242, Shared00.fact1249, Shared00.fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises973 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  Core.mk_realises 7383296 (dec_false fact1189) (dec_false fact1191) (dec_false fact1193) (dec_false fact1195) (dec_false Shared00.fact1238) (dec_false Shared00.fact1258) (dec_false Shared00.fact1254) (dec_false fact1197) (dec_true Shared00.fact1245) (dec_false fact1199) (dec_false fact1200) (dec_true fact1202) (dec_false fact1204) (dec_true fact1206) (dec_false fact1208) (dec_true Shared00.fact1235) (dec_false fact1210) (dec_false fact1212) (dec_false fact1214) (dec_false fact1216) (dec_true Shared00.fact1242) (dec_true Shared00.fact1249) (dec_true Shared00.fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow973 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383296 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared00.fact1256, realises973⟩
-- 00001110100101010000111: sum(khalimsky-line, sum(unit-interval-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness974 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1237, fact1238, fact1240, fact1241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises974 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  Core.mk_realises 7383408 (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_true fact1222) (dec_true fact1223) (dec_false fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_false fact1229) (dec_true fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1237) (dec_true fact1238) (dec_true fact1240) (dec_true fact1241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow974 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7383408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1242, realises974⟩
-- 00000000101101010000111: sum(khalimsky-line, sum(unit-interval-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness976 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1263, fact1264, fact1266, fact1267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises976 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  Core.mk_realises 7384320 (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1263) (dec_true fact1264) (dec_true fact1266) (dec_true fact1267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow976 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1268, realises976⟩
-- 00001110101101010000111: sum(khalimsky-line, unit-interval-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness977 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) := ⟨fact1188, fact1190, fact1192, fact1194, fact1269, fact1270, fact1271, fact1196, Shared00.fact1094, fact1198, fact1272, fact1201, fact1203, fact1205, fact1207, Shared00.fact1084, fact1209, fact1211, fact1213, fact1215, Shared00.fact1088, Shared00.fact1096, Shared00.fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises977 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  Core.mk_realises 7384432 (dec_false fact1188) (dec_false fact1190) (dec_false fact1192) (dec_false fact1194) (dec_true fact1269) (dec_true fact1270) (dec_true fact1271) (dec_false fact1196) (dec_true Shared00.fact1094) (dec_false fact1198) (dec_true fact1272) (dec_true fact1201) (dec_false fact1203) (dec_true fact1205) (dec_false fact1207) (dec_true Shared00.fact1084) (dec_false fact1209) (dec_false fact1211) (dec_false fact1213) (dec_false fact1215) (dec_true Shared00.fact1088) (dec_true Shared00.fact1096) (dec_true Shared00.fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow977 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7384432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)), inferInstance, Shared00.fact1098, realises977⟩
-- 00000000100111010000111: sum(unit-interval-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness985 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1273, fact1274, fact1275, fact1276, Shared03.fact1275, Shared03.fact1288, Shared03.fact1284, fact1277, Shared03.fact1280, fact1278, fact1279, fact1280, Shared03.fact1273, fact1281, fact1282, Shared03.fact1271, fact1283, fact1284, fact1285, fact1286, Shared03.fact1277, Shared03.fact1282, Shared03.fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises985 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  Core.mk_realises 7387392 (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false Shared03.fact1275) (dec_false Shared03.fact1288) (dec_false Shared03.fact1284) (dec_false fact1277) (dec_true Shared03.fact1280) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true Shared03.fact1273) (dec_true fact1281) (dec_false fact1282) (dec_true Shared03.fact1271) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true Shared03.fact1277) (dec_true Shared03.fact1282) (dec_true Shared03.fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow985 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, Shared03.fact1286, realises985⟩
-- 00001110100111010000111: sum(unit-interval-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness986 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared00.fact1311, fact983, fact985, fact987, Shared00.fact1305, Shared00.fact1314, Shared00.fact1310, Shared00.fact1294, Shared00.fact1308, Shared00.fact1295, Shared00.fact1297, Shared00.fact1303, Shared00.fact1299, Shared00.fact1307, Shared00.fact1301, Shared00.fact1298, fact1287, fact1002, fact1288, fact1236, Shared00.fact1306, fact1239, Shared00.fact1296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises986 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  Core.mk_realises 7387504 (dec_false Shared00.fact1311) (dec_false fact983) (dec_false fact985) (dec_false fact987) (dec_true Shared00.fact1305) (dec_true Shared00.fact1314) (dec_true Shared00.fact1310) (dec_false Shared00.fact1294) (dec_true Shared00.fact1308) (dec_false Shared00.fact1295) (dec_false Shared00.fact1297) (dec_true Shared00.fact1303) (dec_true Shared00.fact1299) (dec_true Shared00.fact1307) (dec_false Shared00.fact1301) (dec_true Shared00.fact1298) (dec_false fact1287) (dec_false fact1002) (dec_false fact1288) (dec_false fact1236) (dec_true Shared00.fact1306) (dec_true fact1239) (dec_true Shared00.fact1296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow986 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact1312, realises986⟩
-- 00000000101111010000111: sum(unit-interval-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness988 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1010, fact1012, fact1014, fact1016, fact1018, fact1020, fact1022, fact1024, fact1026, fact1028, fact1030, fact1032, fact1289, fact1035, fact1037, fact1039, fact1290, fact1042, fact1291, fact1262, fact1046, fact1265, fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises988 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  Core.mk_realises 7388416 (dec_false fact1010) (dec_false fact1012) (dec_false fact1014) (dec_false fact1016) (dec_false fact1018) (dec_false fact1020) (dec_false fact1022) (dec_false fact1024) (dec_true fact1026) (dec_false fact1028) (dec_true fact1030) (dec_true fact1032) (dec_true fact1289) (dec_true fact1035) (dec_false fact1037) (dec_true fact1039) (dec_false fact1290) (dec_false fact1042) (dec_false fact1291) (dec_false fact1262) (dec_true fact1046) (dec_true fact1265) (dec_true fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow988 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1051, realises988⟩
-- 00001110101111010000111: unit-interval-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness989 : (¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T1Space TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(T2Space TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (CompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Finite TopologyByExample.UnitIntervalScottSpace)) ∧ (¬(Countable TopologyByExample.UnitIntervalScottSpace)) ∧ (FirstCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (SecondCountableTopology TopologyByExample.UnitIntervalScottSpace) ∧ (BaireSpace TopologyByExample.UnitIntervalScottSpace) := ⟨Shared02.fact891, Shared02.fact892, Shared02.fact894, Shared02.fact905, Shared03.fact1133, Shared03.fact1135, Shared03.fact1134, Shared02.fact865, Shared03.fact1278, Shared02.fact868, Shared03.fact1131, Shared02.fact885, Shared03.fact1143, Shared03.fact1132, Shared02.fact867, Shared03.fact1269, Shared01.fact1171, Shared02.fact907, fact1292, Shared02.fact864, Shared03.fact1151, Shared03.fact1150, Shared03.fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises989 : Core.studyRow (TopologyByExample.UnitIntervalScottSpace) = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  Core.mk_realises 7388528 (dec_false Shared02.fact891) (dec_false Shared02.fact892) (dec_false Shared02.fact894) (dec_false Shared02.fact905) (dec_true Shared03.fact1133) (dec_true Shared03.fact1135) (dec_true Shared03.fact1134) (dec_false Shared02.fact865) (dec_true Shared03.fact1278) (dec_false Shared02.fact868) (dec_true Shared03.fact1131) (dec_true Shared02.fact885) (dec_true Shared03.fact1143) (dec_true Shared03.fact1132) (dec_false Shared02.fact867) (dec_true Shared03.fact1269) (dec_false Shared01.fact1171) (dec_false Shared02.fact907) (dec_false fact1292) (dec_false Shared02.fact864) (dec_true Shared03.fact1151) (dec_true Shared03.fact1150) (dec_true Shared03.fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow989 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7388528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.UnitIntervalScottSpace), inferInstance, Shared03.fact1166, realises989⟩
-- 10001000000000000001111: closed-extension(sum(cofinite-naturals, product(two-limit-sequence, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1018 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ))))) := ⟨fact1293, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1018 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))) = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  Core.mk_realises 7864337 (dec_true fact1293) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_true fact1314) (dec_true fact1315) (dec_true fact1316) (dec_true fact1317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1018 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864337 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ ((TopologyByExample.TwoLimitSequence) × (ℚ)))), inferInstance, fact1318, realises1018⟩
-- 00000000000101100001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1028 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1319, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1028 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  Core.mk_realises 7890944 (dec_false fact1319) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_true fact1343)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1028 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1344, realises1028⟩
-- 10000000000101100001111: closed-extension(sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1029 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1345, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1029 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  Core.mk_realises 7890945 (dec_true fact1345) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_true fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_true fact1367) (dec_true fact1368) (dec_true fact1369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1029 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1370, realises1029⟩
-- 00001110000101100001111: sum(khalimsky-line, product(two-limit-sequence, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1032 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1372, fact1373, fact1374, fact1375, fact1377, fact1380, fact1381, fact1383, fact1385, fact1387, fact1389, fact1391, fact1392, fact1394, fact1396, fact1398, fact1399, fact1400, fact1401, fact1403, fact1405, fact1407, fact1409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1032 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  Core.mk_realises 7891056 (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1377) (dec_true fact1380) (dec_true fact1381) (dec_false fact1383) (dec_false fact1385) (dec_false fact1387) (dec_false fact1389) (dec_true fact1391) (dec_false fact1392) (dec_true fact1394) (dec_true fact1396) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1403) (dec_true fact1405) (dec_true fact1407) (dec_true fact1409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1032 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1411, realises1032⟩
-- 10001110000101100001111: sum(khalimsky-line, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1033 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1033 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  Core.mk_realises 7891057 (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1033 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1435, realises1033⟩
-- 00000000000111100001111: closed-extension(sum(nat-top-scott, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1043 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1436, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1043 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  Core.mk_realises 7895040 (dec_false fact1436) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1043 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895040 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1460, realises1043⟩
-- 10000000000111100001111: closed-extension(product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1044 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1461, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1044 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  Core.mk_realises 7895041 (dec_true fact1461) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1044 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895041 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1485, realises1044⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1371, fact1486, fact1487, fact1488, fact1376, fact1379, fact1378, fact1382, fact1384, fact1386, fact1388, fact1390, fact1489, fact1393, fact1395, fact1397, fact1490, fact1491, fact1492, fact1402, fact1404, fact1406, fact1408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false fact1371) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1376) (dec_true fact1379) (dec_true fact1378) (dec_false fact1382) (dec_false fact1384) (dec_false fact1386) (dec_false fact1388) (dec_true fact1390) (dec_true fact1489) (dec_true fact1393) (dec_true fact1395) (dec_false fact1397) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1402) (dec_true fact1404) (dec_true fact1406) (dec_true fact1408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1410, realises1047⟩
-- 00001100100000000000001: uncountable-johnstone-dcpo
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1118 : (¬(TopologyByExample.TDSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T1Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(T2Space TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.DSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(AlexandrovDiscrete TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) ∧ (¬(TopologyByExample.BSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(PrespectralSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Finite TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(Countable TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (¬(SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) ∧ (BaireSpace TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) := ⟨fact1499, fact1500, fact1502, fact1503, fact1504, fact1495, fact1496, fact1498, fact1493, fact1507, fact1506, fact1508, fact1509, fact1505, fact1510, fact1501, fact1511, fact1513, fact1514, fact1515, fact1497, fact1516, fact1517⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1118 : Core.studyRow (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo) = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  Core.mk_realises 4194608 (dec_false fact1499) (dec_false fact1500) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_true fact1495) (dec_false fact1496) (dec_false fact1498) (dec_true fact1493) (dec_false fact1507) (dec_false fact1506) (dec_false fact1508) (dec_false fact1509) (dec_false fact1505) (dec_false fact1510) (dec_false fact1501) (dec_false fact1511) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1497) (dec_false fact1516) (dec_true fact1517)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo), inferInstance, fact1494, realises1118⟩
-- 00001100100010000000001: closed-extension(open-extension(uncountable-johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1119 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1519, fact1520, fact1523, fact1528, fact1530, fact1532, fact1534, fact1536, fact1538, fact1540, fact1542, fact1544, fact1546, fact1548, fact1550, fact1522, fact1552, fact1560, fact1562, fact1564, fact1558, fact1566, fact1567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1119 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  Core.mk_realises 4198704 (dec_false fact1519) (dec_false fact1520) (dec_false fact1523) (dec_false fact1528) (dec_true fact1530) (dec_true fact1532) (dec_false fact1534) (dec_false fact1536) (dec_true fact1538) (dec_false fact1540) (dec_false fact1542) (dec_false fact1544) (dec_true fact1546) (dec_false fact1548) (dec_false fact1550) (dec_false fact1522) (dec_false fact1552) (dec_false fact1560) (dec_false fact1562) (dec_false fact1564) (dec_false fact1558) (dec_false fact1566) (dec_true fact1567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1119 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))), inferInstance, fact1569, realises1119⟩
-- 00001100100000000000000: sum(smyth-powerdomain-rationals, uncountable-johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1137 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T1Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(T2Space ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(CompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Finite ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(Countable ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) ∧ (¬(BaireSpace ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)))) := ⟨fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1137 : Core.studyRow ((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)) = (fun i ↦ (304 : Nat).testBit i.val) :=
  Core.mk_realises 304 (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SmythPowerdomain ℚ) ⊕ (TopologyByExample.OpenProblemFrontierSpaces.UncountableJohnstoneDcpo)), inferInstance, fact1593, realises1137⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
